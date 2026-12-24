import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:liik_mobile/auth.dart';
import 'package:liik_mobile/billing/billing_service.dart';
import 'package:liik_mobile/billing/premium_page.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> plan({bool premium = false, int customers = 12}) => {
      'plan': premium ? 'premium' : 'free',
      'rights': {
        'customers': premium ? null : 50,
        'daily_appointments': premium ? null : 5,
        'analytics_periods': premium ? [7, 30, 90] : [7],
        'premium_themes': premium
      },
      'usage': {'customers': customers, 'daily_appointments': 3},
      'date': '2026-10-24',
      'timezone': 'Europe/London',
    };
final appleProduct = ProductDetails(
    id: 'test.month',
    title: 'Premium',
    description: 'Premium',
    price: '£4.99',
    rawPrice: 4.99,
    currencyCode: 'GBP');

class FakeStore implements BillingStore {
  final controller = StreamController<List<PurchaseDetails>>.broadcast();
  final completed = <PurchaseDetails>[];
  String? account;
  ProductDetails? boughtProduct;
  List<ProductDetails> listing = [appleProduct];
  int restoreCalls = 0, buyCalls = 0;
  @override
  Stream<List<PurchaseDetails>> get updates => controller.stream;
  @override
  Future<bool> available() async => true;
  @override
  Future<List<ProductDetails>> products(Set<String> ids) async => listing;
  @override
  Future<bool> buy(ProductDetails product, String account) async {
    buyCalls++;
    boughtProduct = product;
    this.account = account;
    return true;
  }

  @override
  Future<void> restore(String account) async {
    restoreCalls++;
    this.account = account;
  }

  @override
  Future<void> complete(PurchaseDetails purchase) async {
    completed.add(purchase);
  }
}

PurchaseDetails purchase(PurchaseStatus status,
        {String id = 'transaction-1', String proof = 'token'}) =>
    PurchaseDetails(
        productID: 'test.month',
        purchaseID: id,
        verificationData: PurchaseVerificationData(
            localVerificationData: '',
            serverVerificationData: proof,
            source: 'store'),
        transactionDate: null,
        status: status)
      ..pendingCompletePurchase = true;
Future<void> flush() async {
  for (var i = 0; i < 15; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test'});
  });
  Future<Map<String, dynamic>> api(
      String path, Map<String, dynamic>? body) async {
    if (path == 'products') {
      return {
        'purchasing_enabled': true,
        'products': [
          {'period': 'monthly', 'apple_product_id': 'test.month'}
        ]
      };
    }
    if (path == 'account') {
      return {
        'app_account_token': 'account-uuid',
        'google_obfuscated_account_id': 'account-uuid'
      };
    }
    return plan();
  }

  test('Annual intro price requires Apple eligibility and clears on reload',
      () async {
    final product = AppStoreProduct2Details.fromSK2Product(SK2Product(
        id: 'dev.sryya.liik.premium.annual',
        displayName: 'Annual',
        displayPrice: '£39.99',
        description: 'Premium',
        price: 39.99,
        type: SK2ProductType.autoRenewable,
        priceLocale: SK2PriceLocale(currencyCode: 'GBP', currencySymbol: '£'),
        subscription: SK2SubscriptionInfo(
            subscriptionGroupID: 'premium',
            subscriptionPeriod: const SK2SubscriptionPeriod(
                value: 1, unit: SK2SubscriptionPeriodUnit.year),
            promotionalOffers: [
              SK2SubscriptionOffer(
                  price: 24.99,
                  type: SK2SubscriptionOfferType.introductory,
                  period: const SK2SubscriptionPeriod(
                      value: 1, unit: SK2SubscriptionPeriodUnit.year),
                  periodCount: 1,
                  paymentMode: SK2SubscriptionOfferPaymentMode.payUpFront)
            ])));
    final twelveMonthProduct = AppStoreProduct2Details.fromSK2Product(
        SK2Product(
            id: product.id,
            displayName: 'Annual',
            displayPrice: '₺1.999,99',
            description: 'Premium',
            price: 1999.99,
            type: SK2ProductType.autoRenewable,
            priceLocale:
                SK2PriceLocale(currencyCode: 'TRY', currencySymbol: '₺'),
            subscription: SK2SubscriptionInfo(
                subscriptionGroupID: 'premium',
                subscriptionPeriod: const SK2SubscriptionPeriod(
                    value: 1, unit: SK2SubscriptionPeriodUnit.year),
                promotionalOffers: [
                  SK2SubscriptionOffer(
                      price: 1299.99,
                      type: SK2SubscriptionOfferType.introductory,
                      period: const SK2SubscriptionPeriod(
                          value: 12, unit: SK2SubscriptionPeriodUnit.month),
                      periodCount: 1,
                      paymentMode: SK2SubscriptionOfferPaymentMode.payUpFront)
                ])));
    expect(BillingService.annualIntroOffer(twelveMonthProduct)?.price, 1299.99);
    var eligible = true;
    var fail = false;
    final service = BillingService(
        platform: 'apple',
        store: FakeStore()..listing = [product],
        introEligibility: (_) async {
          if (fail) throw Exception('unavailable');
          return eligible;
        },
        request: (path, body) async => path == 'products'
            ? {
                'purchasing_enabled': true,
                'products': [
                  {'period': 'annual', 'apple_product_id': product.id}
                ]
              }
            : await api(path, body));
    await service.load();
    expect(service.annualIntroPrice, '£24.99');
    expect(service.offers['annual']!.price, '£39.99');
    eligible = false;
    await service.load();
    expect(service.annualIntroPrice, isNull);
    fail = true;
    await service.load();
    expect(service.annualIntroPrice, isNull);
    expect(service.offers['annual']!.price, '£39.99');
    service.dispose();
  });
  test('Free quotas and premium rights follow server limits', () {
    expect(PlanStatus(plan(customers: 50)).reached('customers'), true);
    expect(PlanStatus(plan(premium: true, customers: 99)).reached('customers'),
        false);
    expect(PlanStatus(plan()).allowsPeriod(30), false);
    expect(PlanStatus(plan(premium: true)).allowsPeriod(90), true);
    expect(() => PlanStatus({}), throwsFormatException);
  });
  test(
      'Store price and stable account binding are used; duplicate purchase blocked while pending',
      () async {
    final store = FakeStore();
    final service =
        BillingService(store: store, request: api, platform: 'apple');
    service.start();
    await flush();
    expect(service.offers['monthly']!.price, '£4.99');
    expect(service.canBuy('monthly'), true);
    await service.buy('monthly');
    await service.buy('monthly');
    expect(store.account, 'account-uuid');
    expect(store.buyCalls, 1);
    expect(service.notice, 'pending');
    store.controller.add([purchase(PurchaseStatus.canceled)]);
    await flush();
    expect(service.busy, false);
    expect(service.notice, 'cancelled');
    expect(service.status!.premium, false);
    service.dispose();
    await store.controller.close();
  });
  for (final platform in ['apple', 'google']) {
    test(
        '$platform verifies transaction/token before completing or granting Premium',
        () async {
      final verify = Completer<Map<String, dynamic>>();
      final store = FakeStore();
      Map? sent;
      final service = BillingService(
          store: store,
          platform: platform,
          request: (path, body) async {
            if (path == 'verify') {
              sent = body;
              return verify.future;
            }
            return api(path, body);
          });
      service.start();
      await flush();
      store.controller.add([purchase(PurchaseStatus.purchased)]);
      await flush();
      expect(store.completed, isEmpty);
      expect(service.status!.premium, false);
      expect(
          sent!['reference'], platform == 'apple' ? 'transaction-1' : 'token');
      verify.complete(plan(premium: true));
      await flush();
      expect(store.completed, hasLength(1));
      expect(service.status!.premium, true);
      expect(service.notice, 'verified');
      service.dispose();
      await store.controller.close();
    });
  }
  test('Failed verification remains unfinished and retries on resume',
      () async {
    var fail = true;
    final store = FakeStore();
    final service = BillingService(
        store: store,
        platform: 'apple',
        request: (path, body) async {
          if (path == 'verify') {
            if (fail) {
              throw BillingApiException('BILLING_PURCHASE_ACCOUNT_MISMATCH');
            }
            return plan(premium: true);
          }
          return api(path, body);
        });
    service.start();
    await flush();
    store.controller.add([purchase(PurchaseStatus.restored)]);
    await flush();
    expect(service.notice, 'accountMismatch');
    expect(store.completed, isEmpty);
    expect(service.status!.premium, false);
    fail = false;
    await service.resume();
    expect(service.status!.premium, true);
    expect(store.completed, hasLength(1));
    service.dispose();
    await store.controller.close();
  });
  test('Account switch discards an in-flight verification and previous rights',
      () async {
    final verify = Completer<Map<String, dynamic>>();
    final store = FakeStore();
    final service = BillingService(
        store: store,
        platform: 'apple',
        request: (path, body) async =>
            path == 'verify' ? verify.future : api(path, body));
    service.start();
    await flush();
    store.controller.add([purchase(PurchaseStatus.purchased)]);
    await flush();
    authSession.value++;
    await flush();
    verify.complete(plan(premium: true));
    await flush();
    expect(service.status!.premium, false);
    expect(store.completed, isEmpty);
    service.dispose();
    await store.controller.close();
  });
  test(
      'Disabled billing never queries products or starts a purchase; status failure removes stale rights',
      () async {
    var fail = false;
    final store = FakeStore();
    final service = BillingService(
        store: store,
        platform: 'apple',
        request: (path, body) async {
          if (fail) throw Exception('offline');
          if (path == 'products') {
            return {'purchasing_enabled': false, 'products': []};
          }
          return plan(premium: true);
        });
    await service.load();
    expect(service.offers, isEmpty);
    expect(service.canBuy('monthly'), false);
    fail = true;
    await service.refresh();
    expect(service.status, isNull);
    service.dispose();
    await store.controller.close();
  });
  test(
      'Restore invokes native store and reconciles backend without manufacturing rights',
      () async {
    final paths = <String>[];
    final store = FakeStore();
    final service = BillingService(
        store: store,
        platform: 'apple',
        request: (path, body) async {
          paths.add(path);
          return api(path, body);
        });
    service.start();
    await flush();
    await service.restore();
    expect(store.restoreCalls, 1);
    expect(paths, contains('refresh'));
    expect(service.status!.premium, false);
    service.dispose();
    await store.controller.close();
  });
  test('Google products match base plan, period and regular recurring price',
      () {
    SubscriptionOfferDetailsWrapper offer(String base, String period,
            {String? offerId}) =>
        SubscriptionOfferDetailsWrapper(
            basePlanId: base,
            offerId: offerId,
            offerTags: const [],
            offerIdToken: 'offer-$base',
            pricingPhases: [
              PricingPhaseWrapper(
                  billingCycleCount: 0,
                  billingPeriod: period,
                  formattedPrice: 'Rp 49.000',
                  priceAmountMicros: 49000000000,
                  priceCurrencyCode: 'IDR',
                  recurrenceMode: RecurrenceMode.infiniteRecurring)
            ]);
    final products = GooglePlayProductDetails.fromProductDetails(
        ProductDetailsWrapper(
            description: 'Premium',
            name: 'Premium',
            productId: 'premium',
            productType: ProductType.subs,
            title: 'Premium',
            subscriptionOfferDetails: [
          offer('annual', 'P1Y'),
          offer('monthly', 'P1M', offerId: 'trial'),
          offer('monthly', 'P1M')
        ]));
    final row = {
      'period': 'monthly',
      'google_product_id': 'premium',
      'google_base_plan_id': 'monthly'
    };
    expect(
        products
            .map((p) => BillingService.matchesProduct(p, row, 'google'))
            .toList(),
        [false, false, true]);
    expect(products.last.price, 'Rp 49.000');
  });
  for (final introMode in [
    RecurrenceMode.nonRecurring,
    RecurrenceMode.finiteRecurring
  ]) {
    test(
        'Android $introMode loads both plans, buys eligible intro token and resets on reload',
        () async {
      PricingPhaseWrapper phase(
              int micros, String price, String period, RecurrenceMode mode) =>
          PricingPhaseWrapper(
              billingCycleCount: mode == RecurrenceMode.finiteRecurring ? 1 : 0,
              billingPeriod: period,
              formattedPrice: price,
              priceAmountMicros: micros,
              priceCurrencyCode: 'USD',
              recurrenceMode: mode);
      final renewal =
          phase(39990000, '\$39.99', 'P1Y', RecurrenceMode.infiniteRecurring);
      SubscriptionOfferDetailsWrapper offer(
              String base, List<PricingPhaseWrapper> phases, {String? id}) =>
          SubscriptionOfferDetailsWrapper(
              basePlanId: base,
              offerId: id,
              offerTags: const [],
              offerIdToken: id ?? base,
              pricingPhases: phases);
      final products = GooglePlayProductDetails.fromProductDetails(
          ProductDetailsWrapper(
              description: 'Premium',
              name: 'Premium',
              title: 'Premium',
              productId: 'dev.sryya.liik.premium',
              productType: ProductType.subs,
              subscriptionOfferDetails: [
            offer('annual',
                [phase(19990000, '\$19.99', 'P1Y', introMode), renewal],
                id: 'first-year-1999'),
            offer('monthly', [
              phase(4990000, '\$4.99', 'P1M', RecurrenceMode.infiniteRecurring)
            ]),
            offer('annual', [renewal]),
            offer(
                'annual',
                [
                  phase(9990000, '\$9.99', 'P1M', RecurrenceMode.nonRecurring),
                  renewal
                ],
                id: 'first-year-1999'),
          ]));
      final store = FakeStore()..listing = products;
      final service = BillingService(
          store: store,
          platform: 'google',
          request: (path, body) async {
            if (path == 'products') {
              return {
                'purchasing_enabled': true,
                'products': [
                  for (final period in ['monthly', 'annual'])
                    {
                      'period': period,
                      'google_product_id': 'dev.sryya.liik.premium',
                      'google_base_plan_id': period,
                    }
                ]
              };
            }
            return api(path, body);
          });
      await service.load();
      expect(service.offers['monthly']!.price, '\$4.99');
      expect(service.offers['annual']!.price, '\$39.99');
      expect(service.annualIntroPrice, '\$19.99');
      expect(
          BillingService.matchesGoogleAnnualIntro(
              products.last,
              {
                'period': 'annual',
                'google_product_id': 'dev.sryya.liik.premium',
                'google_base_plan_id': 'annual'
              },
              products[2]),
          false);
      await service.buy('annual');
      expect((store.boughtProduct as GooglePlayProductDetails).offerToken,
          'first-year-1999');
      store.listing = products.sublist(1, 3);
      await service.load();
      expect(service.annualIntroPrice, isNull);
      // The first checkout has finished before a later purchase attempt.
      service.busy = false;
      await service.buy('annual');
      expect((store.boughtProduct as GooglePlayProductDetails).offerToken,
          'annual');
      service.dispose();
      await store.controller.close();
    });
  }
  test('Apple JWS environment selects sandbox routing only', () {
    final payload = base64Url
        .encode(utf8.encode('{"environment":"Sandbox"}'))
        .replaceAll('=', '');
    expect(
        BillingService.appleEnvironment(purchase(PurchaseStatus.purchased,
            proof: 'header.$payload.signature')),
        'sandbox');
  });
  for (final locale in [
    const Locale('en', 'GB'),
    const Locale('pt', 'BR'),
    const Locale('id', 'ID')
  ]) {
    testWidgets(
        'Premium screen $locale at narrow width / large text, disabled store',
        (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = FakeStore();
      final service = BillingService(
          store: store,
          platform: 'apple',
          request: (path, body) async => path == 'products'
              ? {'purchasing_enabled': false, 'products': []}
              : plan());
      await tester.pumpWidget(MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.8)),
              child: child!),
          home: PremiumPage(service: service)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final button = find.byType(FilledButton);
      await tester.scrollUntilVisible(button, 300);
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(button).onPressed, isNull);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      service.dispose();
      await store.controller.close();
    });
  }
}
