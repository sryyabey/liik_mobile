import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';
import 'package:intl/intl.dart';
import '../auth.dart';
import '../config.dart';

class BillingApiException implements Exception {
  final String code;
  BillingApiException(this.code);
}

class PlanStatus {
  final Map<String, dynamic> data;
  PlanStatus(this.data) {
    if (!['free', 'premium'].contains(data['plan']) ||
        data['rights'] is! Map ||
        data['usage'] is! Map) {
      throw const FormatException('Invalid plan status');
    }
  }
  bool get premium => data['plan'] == 'premium';
  Map get rights => data['rights'] is Map ? data['rights'] as Map : {};
  Map get usage => data['usage'] is Map ? data['usage'] as Map : {};
  Map get subscription =>
      data['subscription'] is Map ? data['subscription'] as Map : {};
  String get date => data['date']?.toString() ?? '';
  bool allowsPeriod(int days) =>
      (rights['analytics_periods'] as List? ?? [7]).contains(days);
  bool get premiumThemes => rights['premium_themes'] == true;
  bool reached(String key) =>
      rights.containsKey(key) &&
      rights[key] is num &&
      (usage[key] as num? ?? 0) >= rights[key];
}

typedef BillingRequest = Future<Map<String, dynamic>> Function(
    String path, Map<String, dynamic>? body);

Future<Map<String, dynamic>> billingRequest(
    String path, Map<String, dynamic>? body) async {
  final uri = Uri.parse('$apiBaseUrl/api/billing/$path');
  const headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json'
  };
  final http.Response response = body == null
      ? await authGet(uri, headers: headers)
          .timeout(const Duration(seconds: 25))
      : await authPost(uri, headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 25));
  final decoded = jsonDecode(response.body) as Map;
  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw BillingApiException(decoded['code']?.toString() ?? 'BILLING_ERROR');
  }
  return Map<String, dynamic>.from(decoded['data'] as Map);
}

abstract class BillingStore {
  Stream<List<PurchaseDetails>> get updates;
  Future<bool> available();
  Future<List<ProductDetails>> products(Set<String> ids);
  Future<bool> buy(ProductDetails product, String account);
  Future<void> restore(String account);
  Future<void> complete(PurchaseDetails purchase);
}

class NativeBillingStore implements BillingStore {
  InAppPurchase get _iap => InAppPurchase.instance;
  @override
  Stream<List<PurchaseDetails>> get updates => _iap.purchaseStream;
  @override
  Future<bool> available() => _iap.isAvailable();
  @override
  Future<List<ProductDetails>> products(Set<String> ids) async {
    final result = await _iap.queryProductDetails(ids);
    if (result.error != null) throw BillingApiException('STORE_UNAVAILABLE');
    return result.productDetails;
  }

  @override
  Future<bool> buy(
          ProductDetails product, String account) =>
      _iap.buyNonConsumable(
          purchaseParam: product is GooglePlayProductDetails
              ? GooglePlayPurchaseParam(
                  productDetails: product,
                  applicationUserName: account,
                  offerToken: product.offerToken)
              : PurchaseParam(
                  productDetails: product, applicationUserName: account));
  @override
  Future<void> restore(String account) =>
      _iap.restorePurchases(applicationUserName: account);
  @override
  Future<void> complete(PurchaseDetails purchase) =>
      _iap.completePurchase(purchase);
}

/// Only server responses grant rights. Receipts/tokens are never persisted or logged.
class BillingService extends ChangeNotifier with WidgetsBindingObserver {
  BillingService(
      {BillingStore? store,
      BillingRequest? request,
      String? platform,
      Future<bool> Function(String)? introEligibility})
      : introEligibility =
            introEligibility ?? SK2Product.isIntroductoryOfferEligible,
        store = store ?? NativeBillingStore(),
        request = request ?? billingRequest,
        platform = platform ??
            (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
                ? 'apple'
                : !kIsWeb && defaultTargetPlatform == TargetPlatform.android
                    ? 'google'
                    : 'unsupported');
  static final instance = BillingService();
  final Future<bool> Function(String) introEligibility;
  final BillingStore store;
  final BillingRequest request;
  final String platform;
  PlanStatus? status;
  final Map<String, ProductDetails> offers = {};
  String? annualIntroPrice;
  GooglePlayProductDetails? _googleAnnualIntro;
  bool purchasingEnabled = false, loading = false, busy = false;
  String? notice;
  int _generation = 0, _rightsRevision = 0;
  bool _started = false, _authenticated = false;
  String? _account;
  StreamSubscription<List<PurchaseDetails>>? _listener;
  Future<void> _queue = Future.value();
  final Map<String, PurchaseDetails> _retry = {};

  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    authSession.addListener(_sessionChanged);
    if (platform != 'unsupported') {
      _listener = store.updates.listen((purchases) {
        for (final purchase in purchases) {
          final generation = _generation;
          _queue = _queue.then((_) => _process(purchase, generation));
        }
      }, onError: (_) {
        notice = 'error';
        busy = false;
        notifyListeners();
      });
    }
    unawaited(_sessionChanged());
  }

  Future<void> _sessionChanged() async {
    final generation = ++_generation;
    status = null;
    offers.clear();
    annualIntroPrice = null;
    _googleAnnualIntro = null;
    _account = null;
    _retry.clear();
    purchasingEnabled = false;
    busy = false;
    loading = false;
    notice = null;
    _authenticated = false;
    notifyListeners();
    if (!authSessionReady) return;
    final token = await getAccessToken();
    if (generation != _generation || token == null || token.isEmpty) return;
    _authenticated = true;
    await load();
    if (generation != _generation) return;
    if (platform == 'google' && purchasingEnabled && _account != null) {
      try {
        await store.restore(_account!);
      } catch (_) {}
    }
    for (final purchase in List<PurchaseDetails>.from(_retry.values)) {
      _queue = _queue.then((_) => _process(purchase, generation));
    }
  }

  Future<void> load() async {
    final generation = _generation;
    final rightsRevision = _rightsRevision;
    loading = true;
    offers.clear();
    annualIntroPrice = null;
    _googleAnnualIntro = null;
    purchasingEnabled = false;
    notice = null;
    notifyListeners();
    try {
      final data = await request('status', null);
      if (generation != _generation) return;
      if (rightsRevision == _rightsRevision) status = PlanStatus(data);
      final catalog = await request('products', null);
      if (generation != _generation) return;
      purchasingEnabled = catalog['purchasing_enabled'] == true;
      if (!purchasingEnabled || platform == 'unsupported') return;
      final account = await request('account', null);
      if (generation != _generation) return;
      _account = account[platform == 'apple'
              ? 'app_account_token'
              : 'google_obfuscated_account_id']
          ?.toString();
      final rows =
          (catalog['products'] as List? ?? []).whereType<Map>().toList();
      final ids = rows
          .map((p) =>
              p[platform == 'apple' ? 'apple_product_id' : 'google_product_id'])
          .whereType<String>()
          .where((id) => id.isNotEmpty)
          .toSet();
      if (ids.isEmpty || !await store.available()) return;
      final products = await store.products(ids);
      if (generation != _generation) return;
      for (final row in rows) {
        final period = row['period'];
        if (period != 'monthly' && period != 'annual') continue;
        for (final product in products) {
          if (matchesProduct(product, row, platform)) {
            offers[period as String] = product;
            if (platform == 'apple' && period == 'annual') {
              final intro = annualIntroOffer(product);
              if (kDebugMode) {
                debugPrint('[Billing] annual product=${product.id} '
                    'type=${product.runtimeType} regular=${product.price} '
                    'intro=${intro?.price}');
                if (product is AppStoreProduct2Details) {
                  for (final offer
                      in product.sk2Product.subscription?.promotionalOffers ??
                          <SK2SubscriptionOffer>[]) {
                    debugPrint(
                        '[Billing] offer type=${offer.type} mode=${offer.paymentMode} '
                        'period=${offer.period.value} ${offer.period.unit} '
                        'count=${offer.periodCount} price=${offer.price}');
                  }
                }
              }
              if (intro != null) {
                try {
                  final eligible = await introEligibility(product.id);
                  if (kDebugMode) {
                    debugPrint('[Billing] intro eligible=$eligible');
                  }
                  if (generation != _generation) return;
                  if (eligible) {
                    annualIntroPrice = NumberFormat.currency(
                      name: product.currencyCode,
                      symbol: product.currencySymbol,
                    ).format(intro.price);
                  }
                } catch (error) {
                  if (kDebugMode) {
                    debugPrint(
                        '[Billing] intro eligibility failed: ${error.runtimeType}');
                  }
                  // Keep regular pricing when eligibility cannot be confirmed.
                }
              }
            }
            break;
          }
        }
      }
      if (platform == 'google' && offers['annual'] != null) {
        final annualRows = rows.where((row) => row['period'] == 'annual');
        for (final row in annualRows) {
          for (final product
              in products.whereType<GooglePlayProductDetails>()) {
            if (matchesGoogleAnnualIntro(product, row, offers['annual']!)) {
              _googleAnnualIntro = product;
              annualIntroPrice = product.price;
              break;
            }
          }
        }
      }
    } catch (_) {
      if (generation == _generation) {
        offers.clear();
        annualIntroPrice = null;
        _googleAnnualIntro = null;
        purchasingEnabled = false;
        if (rightsRevision == _rightsRevision) status = null;
        notice = 'error';
      }
    } finally {
      if (generation == _generation) {
        loading = false;
        notifyListeners();
      }
    }
  }

  static SK2SubscriptionOffer? annualIntroOffer(ProductDetails product) {
    if (product is! AppStoreProduct2Details) return null;
    for (final offer in product.sk2Product.subscription?.promotionalOffers ??
        <SK2SubscriptionOffer>[]) {
      if (offer.type == SK2SubscriptionOfferType.introductory &&
          offer.paymentMode == SK2SubscriptionOfferPaymentMode.payUpFront &&
          ((offer.period.unit == SK2SubscriptionPeriodUnit.year &&
                  offer.period.value == 1) ||
              (offer.period.unit == SK2SubscriptionPeriodUnit.month &&
                  offer.period.value == 12)) &&
          offer.periodCount == 1 &&
          offer.price > 0 &&
          offer.price < product.rawPrice) {
        return offer;
      }
    }
    return null;
  }

  static bool matchesProduct(ProductDetails product, Map row, String platform) {
    if (product.id !=
        row[platform == 'apple' ? 'apple_product_id' : 'google_product_id']) {
      return false;
    }
    if (platform == 'apple') return true;
    if (product is! GooglePlayProductDetails ||
        product.subscriptionIndex == null) {
      return false;
    }
    final offer = product
        .productDetails.subscriptionOfferDetails![product.subscriptionIndex!];
    // Only normal auto-renewing base plans: no undisclosed trial/intro pricing.
    return offer.basePlanId == row['google_base_plan_id'] &&
        offer.offerId == null &&
        offer.installmentPlanDetails == null &&
        offer.pricingPhases.length == 1 &&
        offer.pricingPhases.single.billingPeriod ==
            (row['period'] == 'annual' ? 'P1Y' : 'P1M') &&
        offer.pricingPhases.single.billingCycleCount == 0 &&
        offer.pricingPhases.single.recurrenceMode ==
            RecurrenceMode.infiniteRecurring;
  }

  /// Play returns only offers eligible for the current Google account.
  /// Require the configured first-year offer and its full renewal schedule.
  static bool matchesGoogleAnnualIntro(
      GooglePlayProductDetails product, Map row, ProductDetails regular) {
    if (row['period'] != 'annual' ||
        product.id != row['google_product_id'] ||
        product.subscriptionIndex == null) {
      return false;
    }
    final offer = product
        .productDetails.subscriptionOfferDetails![product.subscriptionIndex!];
    if (offer.basePlanId != row['google_base_plan_id'] ||
        offer.offerId != 'first-year-1999' ||
        offer.installmentPlanDetails != null ||
        offer.pricingPhases.length != 2) {
      return false;
    }
    final intro = offer.pricingPhases.first;
    final renewal = offer.pricingPhases.last;
    final singleYear =
        (intro.billingPeriod == 'P1Y' || intro.billingPeriod == 'P12M') &&
            ((intro.recurrenceMode == RecurrenceMode.nonRecurring &&
                    intro.billingCycleCount == 0) ||
                (intro.recurrenceMode == RecurrenceMode.finiteRecurring &&
                    intro.billingCycleCount == 1));
    return singleYear &&
        intro.priceAmountMicros > 0 &&
        intro.priceAmountMicros < renewal.priceAmountMicros &&
        intro.priceCurrencyCode == regular.currencyCode &&
        renewal.priceCurrencyCode == regular.currencyCode &&
        renewal.billingPeriod == 'P1Y' &&
        renewal.billingCycleCount == 0 &&
        renewal.recurrenceMode == RecurrenceMode.infiniteRecurring &&
        (renewal.priceAmountMicros / 1000000 - regular.rawPrice).abs() <
            0.000001;
  }

  bool canBuy(String period) =>
      !loading &&
      !busy &&
      status != null &&
      !status!.premium &&
      status!.subscription['is_active'] != true &&
      purchasingEnabled &&
      _account?.isNotEmpty == true &&
      offers.containsKey(period);

  Future<void> buy(String period) async {
    if (!canBuy(period)) return;
    final generation = _generation;
    busy = true;
    notice = 'pending';
    notifyListeners();
    try {
      final product = period == 'annual' && _googleAnnualIntro != null
          ? _googleAnnualIntro!
          : offers[period]!;
      final launched = await store.buy(product, _account!);
      if (generation == _generation && !launched) {
        busy = false;
        notice = 'cancelled';
      }
    } catch (_) {
      if (generation == _generation) {
        busy = false;
        notice = 'error';
      }
    }
    if (generation == _generation) notifyListeners();
  }

  Future<void> restore() async {
    if (busy || !purchasingEnabled || _account == null) return;
    final generation = _generation;
    busy = true;
    notice = 'restoring';
    notifyListeners();
    try {
      await store.restore(_account!);
      await _queue;
      if (generation != _generation) return;
      await refresh(reconcile: true);
      if (notice == 'restoring') notice = 'restoreFinished';
    } catch (_) {
      if (generation == _generation) notice = 'error';
    }
    if (generation == _generation) {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> refresh({bool reconcile = false}) async {
    final generation = _generation;
    final rightsRevision = _rightsRevision;
    try {
      final data = await request(
          reconcile && purchasingEnabled ? 'refresh' : 'status',
          reconcile && purchasingEnabled ? {} : null);
      if (generation == _generation && rightsRevision == _rightsRevision) {
        status = PlanStatus(data);
        notifyListeners();
      }
    } catch (_) {
      // Never keep stale Premium rights after a failed status check.
      if (generation == _generation && rightsRevision == _rightsRevision) {
        status = null;
        notice = 'error';
        notifyListeners();
      }
    }
  }

  Future<PlanStatus?> statusForDate(String date) async {
    final generation = _generation;
    try {
      final data =
          await request('status?date=${Uri.encodeQueryComponent(date)}', null);
      return generation == _generation ? PlanStatus(data) : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _process(PurchaseDetails purchase, int generation) async {
    if (generation != _generation) return;
    if (purchase.status == PurchaseStatus.pending) {
      busy = true;
      notice = 'pending';
      notifyListeners();
      return;
    }
    if (purchase.status == PurchaseStatus.canceled ||
        purchase.status == PurchaseStatus.error) {
      busy = false;
      notice =
          purchase.status == PurchaseStatus.canceled ? 'cancelled' : 'error';
      notifyListeners();
      // Finishing failed Apple transactions clears its queue; no entitlement is granted.
      if (platform == 'apple' && purchase.pendingCompletePurchase) {
        try {
          await store.complete(purchase);
        } catch (_) {}
      }
      return;
    }
    if (purchase.status != PurchaseStatus.purchased &&
        purchase.status != PurchaseStatus.restored) {
      return;
    }
    final reference = platform == 'apple'
        ? purchase.purchaseID
        : purchase.verificationData.serverVerificationData;
    if (reference == null || reference.isEmpty) {
      notice = 'error';
      busy = false;
      notifyListeners();
      return;
    }
    _retry[reference] = purchase;
    if (!_authenticated) return;
    notice = 'verifying';
    busy = true;
    notifyListeners();
    try {
      final data = await request('verify', {
        'store': platform,
        'reference': reference,
        'environment':
            platform == 'apple' ? appleEnvironment(purchase) : 'production'
      });
      if (generation != _generation) return;
      status = PlanStatus(data);
      _rightsRevision++;
      if (purchase.pendingCompletePurchase) await store.complete(purchase);
      if (generation != _generation) return;
      _retry.remove(reference);
      notice = status!.premium ? 'verified' : 'inactive';
    } on BillingApiException catch (error) {
      if (generation == _generation) {
        notice = error.code.contains('OWNED') || error.code.contains('ACCOUNT')
            ? 'accountMismatch'
            : 'verificationFailed';
      }
    } catch (_) {
      if (generation == _generation) notice = 'verificationFailed';
    }
    if (generation == _generation) {
      busy = false;
      notifyListeners();
    }
  }

  static String appleEnvironment(PurchaseDetails purchase) {
    try {
      final parts = purchase.verificationData.serverVerificationData.split('.');
      if (parts.length == 3) {
        final payload = jsonDecode(
            utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));
        if (payload['environment'] == 'Sandbox') return 'sandbox';
        if (payload['environment'] == 'Production') return 'production';
      }
    } catch (_) {}
    // Routing hint only; Apple signatures and environment are checked by the server.
    return const String.fromEnvironment('APPLE_STORE_ENVIRONMENT',
        defaultValue: 'production');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_authenticated) return;
    unawaited(resume());
  }

  Future<void> resume() async {
    await refresh(reconcile: true);
    for (final purchase in List<PurchaseDetails>.from(_retry.values)) {
      final generation = _generation;
      _queue = _queue.then((_) => _process(purchase, generation));
    }
    await _queue;
  }

  @override
  void dispose() {
    _generation++;
    authSession.removeListener(_sessionChanged);
    WidgetsBinding.instance.removeObserver(this);
    _listener?.cancel();
    super.dispose();
  }
}
