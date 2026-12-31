import 'widgets/studio_scaffold.dart';
import 'widgets/dashboard_motion.dart';
import 'billing/premium_page.dart';
import 'widgets/studio_page.dart';
import 'pages/analytics.dart';
import 'user_timezone.dart';
import 'dart:convert';
import 'dart:async';
import 'package:intl/intl.dart';
import 'main.dart' show LiikAppState;
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:path_provider/path_provider.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'config.dart';
import 'login_page.dart';
import 'auth.dart';
import 'pages/appearance_page.dart';
import 'pages/customers.dart';
import 'pages/profile.dart';
import 'pages/support.dart';
import 'pages/working_preferences.dart';
import 'pages/appointments_section.dart';
import 'pages/ai_activity_page.dart';
import 'pages/ai_connections_page.dart';
import 'pages/announcements_page.dart';
import 'pages/blog_page.dart';
import 'widgets/main_nav.dart';
import 'package:in_app_review/in_app_review.dart';
import 'services/mobile_push_service.dart';

class DashboardPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onTabSelected;

  const DashboardPage({
    super.key,
    this.showBottomNav = true,
    this.onTabSelected,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _entry = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 650));
  bool _entryStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _entry.value = 1;
  }

  double get _motion =>
      MediaQuery.disableAnimationsOf(context) ? 1 : _entry.value;

  Widget _enter(int order, Widget child) {
    final start = order * .09;
    final value = Curves.easeOutCubic
        .transform(((_motion - start) / .62).clamp(0.0, 1.0));
    return Opacity(
        opacity: value,
        child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)), child: child));
  }

  static const int _maxDashboardTopLinks = 8;
  static const int _maxDashboardAppointments = 6;
  bool _loading = true;
  String? _error;
  bool _hasDashboardLoaded = false;
  bool _noInternet = false;
  String _totalClicks = '0';
  int? _uniqueViews;
  String? _bioPageLink;
  Map<String, dynamic>? _dailyClicks;
  List<_DashboardTopLink> _topLinks = const [];
  int _todayAppointmentCount = 0;
  List<_DashboardAppointment> _todayAppointments = const [];
  int _unreadAnnouncementCount = 0;
  int _pendingAiChanges = 0;
  Timer? _aiRefreshTimer;
  bool _aiCountLoading = false;
  bool _isForeground = true;
  bool _showRatingCard = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    authSession.addListener(_onAuthSessionChanged);
    MobilePushService.instance.aiChanges.addListener(_fetchPendingAiChanges);
    _aiRefreshTimer = Timer.periodic(
        const Duration(seconds: 30), (_) => _fetchPendingAiChanges());
    UserTimeZone.changes.addListener(_onTimezoneChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _fetchDashboard();
      _fetchPendingAiChanges();
      await _checkRatingPrompt();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isForeground = state == AppLifecycleState.resumed;
    if (_isForeground) _fetchPendingAiChanges();
  }

  void _onAuthSessionChanged() {
    if (!mounted) return;
    setState(() => _pendingAiChanges = 0);
    if (authSessionReady) _fetchPendingAiChanges();
  }

  Future<void> _fetchPendingAiChanges() async {
    if (_aiCountLoading || !_isForeground || !authSessionReady) return;
    final session = authSession.value;
    _aiCountLoading = true;
    try {
      final response =
          await authGet(Uri.parse('$apiBaseUrl/api/ai-activity/pending-count'));
      if (response.statusCode != 200 ||
          !mounted ||
          session != authSession.value ||
          !authSessionReady) {
        return;
      }
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final data = body['data'];
      final count = data is Map ? data['count'] : null;
      if (count is int && count >= 0) setState(() => _pendingAiChanges = count);
    } catch (_) {
      // Preserve the last known count while the network is unavailable.
    } finally {
      _aiCountLoading = false;
      if (mounted && session != authSession.value && authSessionReady) {
        _fetchPendingAiChanges();
      }
    }
  }

  void _onTimezoneChanged() {
    if (mounted && !_loading && UserTimeZone.name != null)
      _fetchDashboard(force: true);
  }

  @override
  void dispose() {
    _aiRefreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    authSession.removeListener(_onAuthSessionChanged);
    MobilePushService.instance.aiChanges.removeListener(_fetchPendingAiChanges);
    _entry.dispose();
    UserTimeZone.changes.removeListener(_onTimezoneChanged);
    super.dispose();
  }

  Future<void> _checkRatingPrompt() async {
    final prefs = await SharedPreferences.getInstance();

    final firstOpen = prefs.getString('first_open_date');
    if (firstOpen == null) {
      await prefs.setString(
          'first_open_date', DateTime.now().toIso8601String());
      return;
    }

    final firstDate = DateTime.tryParse(firstOpen);
    if (firstDate == null) return;

    if (DateTime.now().difference(firstDate).inDays < 3) return;

    if (prefs.getBool('rating_declined') == true) return;

    final lastAsked = prefs.getString('rating_last_asked');
    if (lastAsked != null) {
      final lastDate = DateTime.tryParse(lastAsked);
      if (lastDate != null && DateTime.now().difference(lastDate).inDays < 30) {
        return;
      }
    }

    if (mounted) setState(() => _showRatingCard = true);
  }

  Future<void> _declineReview() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('rating_declined', true);
    setState(() => _showRatingCard = false);
  }

  void _openRatingModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _RatingModal(
        onSubmit: (stars, comment) async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(
              'rating_last_asked', DateTime.now().toIso8601String());
          if (mounted) setState(() => _showRatingCard = false);

          // 4+ yıldızda native store rating'i aç
          if (stars >= 4) {
            final inAppReview = InAppReview.instance;
            if (await inAppReview.isAvailable()) {
              await inAppReview.requestReview();
            } else {
              await inAppReview.openStoreListing(appStoreId: appleAppStoreId);
            }
          }
        },
        onDecline: _declineReview,
      ),
    );
  }

  Future<String?> _getToken() async {
    return getAccessToken();
  }

  Future<void> _fetchDashboard({bool force = false}) async {
    final loc = AppLocalizations.of(context);
    if (_hasDashboardLoaded && !force) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _noInternet = false;
    });

    String? nextError;
    bool nextNoInternet = false;
    Map<String, dynamic>? nextParsedData;

    final token = await _getToken();
    if (token == null || token.isEmpty) {
      nextError = loc.dashboardSessionMissing;
    } else {
      try {
        final response = await authGet(
          Uri.parse('$apiBaseUrl/api/dashboard'),
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        );

        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body);
          final data = decoded['data'] ?? decoded;
          if (data is Map && data['timezone'] is String)
            await UserTimeZone.set(data['timezone']);
          if (data is Map<String, dynamic>) {
            nextParsedData = data;
          } else if (data is Map) {
            nextParsedData = Map<String, dynamic>.from(data);
          } else {
            nextError = loc.dashboardLoadFailed('Invalid payload');
          }
        } else {
          String message =
              loc.dashboardLoadFailedWithStatus(response.statusCode.toString());
          try {
            final decoded = jsonDecode(response.body);
            message = decoded['message']?.toString() ?? message;
          } catch (_) {}
          nextError = message;
        }
      } catch (e) {
        nextNoInternet = e is SocketException ||
            e.toString().contains('SocketException') ||
            e.toString().contains('Failed host lookup');
        nextError = nextNoInternet
            ? loc.dashboardNoInternet
            : loc.dashboardLoadFailed(e.toString());
      }
    }

    if (!mounted) return;
    setState(() {
      if (nextParsedData != null) {
        _applyDashboardData(nextParsedData);
        _hasDashboardLoaded = true;
      }
      _error = nextError;
      _noInternet = nextNoInternet;
      _loading = false;
    });
    if (nextParsedData != null && !_entryStarted) {
      _entryStarted = true;
      if (MediaQuery.disableAnimationsOf(context)) {
        _entry.value = 1;
      } else {
        _entry.forward();
      }
    }
  }

  void _applyDashboardData(Map<String, dynamic> data) {
    _totalClicks = data['total_clicks']?.toString() ?? '0';
    _uniqueViews = int.tryParse(data['unique_views']?.toString() ?? '');
    final shortBioPage = data['short_bio_page']?.toString().trim();
    final bioPage = data['bio_page']?.toString().trim();
    _bioPageLink = shortBioPage != null && shortBioPage.isNotEmpty
        ? shortBioPage
        : bioPage;
    _unreadAnnouncementCount =
        (data['unread_announcements_count'] as int? ?? 0);
    _dailyClicks = data['daily_clicks'] is Map<String, dynamic>
        ? data['daily_clicks'] as Map<String, dynamic>
        : (data['daily_clicks'] is Map
            ? Map<String, dynamic>.from(data['daily_clicks'] as Map)
            : null);

    final rawTopLinks = data['top_links'] as List?;
    final parsedTopLinks = <_DashboardTopLink>[];
    if (rawTopLinks != null) {
      for (final item in rawTopLinks) {
        if (item is! Map) continue;
        final map = Map<String, dynamic>.from(item);
        final rawClicks = map['clicks'];
        final clicks = rawClicks is num
            ? rawClicks.toDouble()
            : double.tryParse(rawClicks?.toString() ?? '') ?? 0;
        final title = map['title']?.toString().trim() ?? '';
        parsedTopLinks.add(
          _DashboardTopLink(
            title: title.isNotEmpty ? title : '-',
            clicks: clicks,
          ),
        );
      }
    }
    _topLinks =
        parsedTopLinks.take(_maxDashboardTopLinks).toList(growable: false);

    final apptInfo = data['appointment_info'] as Map?;
    final todayCountRaw =
        apptInfo?['todayAppointments'] ?? apptInfo?['today_appointments'] ?? 0;
    _todayAppointmentCount = int.tryParse(todayCountRaw.toString()) ?? 0;
    final parsedAppointments = <_DashboardAppointment>[];
    final apptList = apptInfo?['appointments'] as List?;
    if (apptList != null) {
      for (final item in apptList) {
        if (item is! Map) continue;
        final map = Map<String, dynamic>.from(item);
        final customer = map['customer'] is Map
            ? Map<String, dynamic>.from(map['customer'] as Map)
            : null;
        final status = map['appointment_status'] is Map
            ? Map<String, dynamic>.from(map['appointment_status'] as Map)
            : null;
        final customerName = customer?['name']?.toString().trim();
        parsedAppointments.add(
          _DashboardAppointment(
            customerId: map['customer_id']?.toString() ?? '',
            customerName:
                (customerName?.isNotEmpty == true) ? customerName! : null,
            phone: customer?['phone']?.toString() ?? '',
            date: map['date']?.toString(),
            time: map['time']?.toString(),
            statusName: status?['name']?.toString() ??
                status?['alias']?.toString() ??
                '',
          ),
        );
      }
    }
    _todayAppointments = parsedAppointments
        .take(_maxDashboardAppointments)
        .toList(growable: false);
  }

  void _navigateToPage(Widget page, String routeName) {
    // Keep the dashboard in place when opening a detail page.
    if (widget.onTabSelected != null) {
      if (page is DashboardPage) {
        widget.onTabSelected!(0);
        return;
      }
      if (page is AppointmentsSection && !page.autoShowQuick) {
        widget.onTabSelected!(1);
        return;
      }
      if (page is CustomersPage) {
        widget.onTabSelected!(2);
        return;
      }
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => page,
        settings: RouteSettings(name: routeName),
      ),
    );
  }

  void _showSnack(String message, {bool success = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

  Future<void> _downloadQr(BuildContext sourceContext, String link) async {
    final loc = AppLocalizations.of(context);
    final origin = _shareOrigin(sourceContext);
    try {
      final painter = QrPainter(
        data: link,
        version: QrVersions.auto,
        gapless: true,
      );
      final imageData =
          await painter.toImageData(600, format: ui.ImageByteFormat.png);
      final bytes = imageData?.buffer.asUint8List();
      if (bytes == null) throw loc.dashboardImageFailed;

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/liik_qr.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: loc.dashboardShareBio,
        sharePositionOrigin: origin,
      );
    } catch (e) {
      _showSnack(loc.dashboardQrDownloadFailed(e.toString()));
    }
  }

  Future<void> _openBioLink(String link) async {
    final loc = AppLocalizations.of(context);
    final trimmed = link.trim();
    if (trimmed.isEmpty) return;
    Uri? uri = Uri.tryParse(trimmed);
    if (uri == null) {
      _showSnack(loc.dashboardLinkOpenFailed);
      return;
    }
    if (!uri.hasScheme) {
      uri = Uri.tryParse('https://$trimmed');
    }
    if (uri == null) {
      _showSnack(loc.dashboardLinkOpenFailed);
      return;
    }
    try {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        _showSnack(loc.dashboardLinkOpenFailed);
      }
    } catch (_) {
      _showSnack(loc.dashboardLinkOpenFailed);
    }
  }

  Rect _shareOrigin(BuildContext sourceContext) {
    final box = sourceContext.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      return box.localToGlobal(Offset.zero) & box.size;
    }
    final overlayBox = Overlay.of(context).context.findRenderObject();
    if (overlayBox is RenderBox && overlayBox.hasSize) {
      return overlayBox.localToGlobal(Offset.zero) & overlayBox.size;
    }
    return const Rect.fromLTWH(0, 0, 1, 1);
  }

  Future<void> _shareBioSystem(BuildContext sourceContext, String link) async {
    final loc = AppLocalizations.of(context);
    try {
      final origin = _shareOrigin(sourceContext);
      await Share.share(
        link,
        subject: loc.dashboardShareBio,
        sharePositionOrigin: origin,
      );
    } catch (e) {
      _showSnack(loc.dashboardShareFailed(e.toString()));
    }
  }

  void _showQrModal(String link) {
    final loc = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                loc.dashboardQrTitle,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              QrImageView(
                data: link,
                version: QrVersions.auto,
                size: 220,
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                link,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.blue),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final navigator = Navigator.of(ctx);
                        await _shareBioSystem(ctx, link);
                        if (navigator.canPop()) {
                          navigator.pop();
                        }
                      },
                      icon: const Icon(Icons.share),
                      label: Text(loc.dashboardShare),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final navigator = Navigator.of(ctx);
                        await _downloadQr(ctx, link);
                        if (navigator.canPop()) {
                          navigator.pop();
                        }
                      },
                      icon: const Icon(Icons.download),
                      label: Text(loc.dashboardDownload),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _openTabOrPush(int tabIndex, Widget page) {
    if (widget.onTabSelected != null) {
      widget.onTabSelected!(tabIndex);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Widget _tabPageForIndex(int index) {
    switch (index) {
      case 0:
        return const DashboardPage();
      case 1:
        return const AppointmentsSection();
      case 2:
      default:
        return const CustomersPage();
    }
  }

  void _navigateFromDrawer({
    int? tabIndex,
    Widget? page,
    String? routeName,
  }) {
    Navigator.pop(context); // close drawer first

    if (tabIndex != null) {
      if (widget.onTabSelected != null) {
        widget.onTabSelected!(tabIndex);
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => _tabPageForIndex(tabIndex),
          settings: routeName != null ? RouteSettings(name: routeName) : null,
        ),
      );
      return;
    }

    if (page == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => page,
        settings: routeName != null ? RouteSettings(name: routeName) : null,
      ),
    );
  }

  static const _ink = StudioPageStyle.ink;
  static const _accent = StudioPageStyle.primary;
  static const _muted = StudioPageStyle.secondary;

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: StudioPageStyle.surface,
        borderRadius: StudioPageStyle.cardCorners,
        border: Border.all(color: StudioPageStyle.border),
        boxShadow: const [
          BoxShadow(
              color: Color(0x26000000), blurRadius: 12, offset: Offset(0, 4)),
        ],
      );

  Widget _heroSection() {
    final loc = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final views = _uniqueViews;
    final number = NumberFormat.decimalPattern(locale);
    final clicks = int.tryParse(_totalClicks);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(DateFormat.MMMMEEEEd(locale).format(DateTime.now()),
          style: const TextStyle(
              color: _muted, fontSize: 12, fontWeight: FontWeight.w600)),
      const SizedBox(height: 7),
      Text(loc.dashboardWelcome,
          style: const TextStyle(
              color: _ink,
              fontFamily: null,
              fontFamilyFallback: StudioPageStyle.serif,
              fontSize: 29,
              height: 1.08,
              fontWeight: FontWeight.w700)),
      const SizedBox(height: 14),
      _enter(0, _buildHeroBioSection(loc)),
      const SizedBox(height: 18),
      Text(loc.analyticsTitle,
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w700, color: _ink)),
      const SizedBox(height: 9),
      LayoutBuilder(builder: (context, constraints) {
        final stack = constraints.maxWidth < 265 ||
            MediaQuery.textScalerOf(context).scale(14) > 21;
        final cards = [
          _enter(
              1,
              _statCard(
                  loc.analyticsVisitors,
                  views == null
                      ? '—'
                      : number.format(
                          (views * Curves.easeOutCubic.transform(_motion))
                              .round()),
                  Icons.visibility_outlined)),
          _enter(
              2,
              _statCard(
                  loc.dashboardTopClicks,
                  clicks == null
                      ? _totalClicks
                      : number.format(
                          (clicks * Curves.easeOutCubic.transform(_motion))
                              .round()),
                  Icons.touch_app_outlined,
                  trend: _recentClickTrend())),
        ];
        return stack
            ? Column(children: [cards[0], const SizedBox(height: 10), cards[1]])
            : IntrinsicHeight(
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                    Expanded(child: cards[0]),
                    const SizedBox(width: 10),
                    Expanded(child: cards[1]),
                  ]));
      }),
    ]);
  }

  List<double> _recentClickTrend() {
    final datasets = _dailyClicks?['datasets'];
    if (datasets is! List || datasets.isEmpty) return const [];
    final first = datasets.first;
    final values = first is Map ? first['data'] : null;
    if (values is! List) return const [];
    return values
        .skip(values.length > 7 ? values.length - 7 : 0)
        .map((value) => double.tryParse(value.toString()) ?? 0)
        .where((value) => value.isFinite && value >= 0)
        .toList();
  }

  Widget _statCard(String label, String value, IconData icon,
      {List<double> trend = const []}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 18, color: _accent),
        const SizedBox(height: 7),
        Text(label,
            style: const TextStyle(
                color: _muted, fontSize: 12, fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                color: StudioPageStyle.deep,
                fontFamily: null,
                fontFamilyFallback: StudioPageStyle.serif,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1.1)),
        if (trend.isNotEmpty) ...[
          const SizedBox(height: 8),
          StudioSparkline(values: trend, revealProgress: _motion),
        ],
      ]),
    );
  }

  Widget _buildHeroBioSection(AppLocalizations loc) {
    final link = _bioPageLink;
    if (link == null || link.isEmpty) {
      return Container(
        decoration: _cardDecoration(),
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(loc.dashboardBioEmptyTitle,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(loc.dashboardBioEmptyHint,
              style: const TextStyle(color: _muted)),
          _bioAction(Icons.add_rounded, loc.profileTitle,
              () => _navigateToPage(const ProfilePage(), 'profile')),
        ]),
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: StudioPageStyle.cardCorners,
        border: Border.all(color: const Color(0xFF34476D)),
        gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF203666), StudioPageStyle.surface]),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const CircleAvatar(
              backgroundColor: StudioPageStyle.mint,
              foregroundColor: StudioPageStyle.deep,
              child: Icon(Icons.link_rounded)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(loc.profileTitle,
                    style: const TextStyle(
                        color: _ink,
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(link.replaceFirst(RegExp(r'^https?://'), ''),
                    textDirection: ui.TextDirection.ltr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: StudioPageStyle.deep, fontSize: 12)),
              ])),
          IconButton(
              tooltip: loc.dashboardCopyLink,
              icon: const Icon(Icons.copy_outlined, size: 18),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: link));
                if (mounted) _showSnack(loc.dashboardLinkCopied, success: true);
              }),
          IconButton(
              tooltip: loc.dashboardQr,
              onPressed: () => _showQrModal(link),
              icon: const Icon(Icons.qr_code_rounded, size: 18)),
        ]),
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 8, children: [
          Builder(
              builder: (source) => FilledButton.icon(
                  onPressed: () => _shareBioSystem(source, link),
                  icon: const Icon(Icons.ios_share_rounded, size: 17),
                  label: Text(loc.dashboardShare))),
          OutlinedButton.icon(
              onPressed: () => _openBioLink(link),
              icon: const Icon(Icons.open_in_new_rounded, size: 17),
              label: Text(loc.themesViewPreview),
              style: OutlinedButton.styleFrom(foregroundColor: _ink)),
        ]),
      ]),
    );
  }

  Widget _bioAction(IconData icon, String label, VoidCallback onPressed) =>
      TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
        label: Text(label),
        style: TextButton.styleFrom(
          foregroundColor: _accent,
          backgroundColor: StudioPageStyle.mint,
          minimumSize: const Size(44, 44),
        ),
      );

  Widget _buildDailyClicks(Map<String, dynamic>? dailyClicks) {
    final loc = AppLocalizations.of(context);
    final labels =
        (dailyClicks?['labels'] as List?)?.map((e) => e.toString()).toList() ??
            [];
    final datasets = dailyClicks?['datasets'] as List?;
    final firstDataset = datasets != null && datasets.isNotEmpty
        ? datasets.first as Map<String, dynamic>?
        : null;
    final values =
        (firstDataset?['data'] as List?)?.map((e) => e ?? 0).toList() ?? [];

    if (labels.isEmpty || values.isEmpty) {
      return Text(loc.dashboardNoClicks);
    }

    final limitedLabels = labels.take(6).toList();
    final limitedValues = List<double>.generate(
      limitedLabels.length,
      (index) {
        final raw = index < values.length ? values[index] : 0;
        if (raw is num) return raw.toDouble();
        return double.tryParse(raw.toString()) ?? 0;
      },
    );
    final maxValue = limitedValues.isEmpty
        ? 1.0
        : limitedValues
            .reduce((a, b) => a > b ? a : b)
            .clamp(1.0, double.infinity);

    return Column(
      children: List.generate(limitedLabels.length, (index) {
        final label = limitedLabels[index];
        final value = limitedValues[index];
        final ratio = (value / maxValue).clamp(0.0, 1.0);
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: StudioPageStyle.ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      fontSize: 13,
                      color: StudioPageStyle.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  minHeight: 8,
                  value: ratio,
                  backgroundColor: StudioPageStyle.border,
                  valueColor: const AlwaysStoppedAnimation<Color>(_accent),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTopLinks(List<_DashboardTopLink> topLinks) {
    final loc = AppLocalizations.of(context);
    if (topLinks.isEmpty) {
      return Text(loc.dashboardNoLinkClicks);
    }
    final maxClicks = topLinks.isEmpty
        ? 1.0
        : topLinks
            .map((e) => e.clicks)
            .reduce((a, b) => a > b ? a : b)
            .clamp(1.0, double.infinity);

    return Column(
      children: List.generate(topLinks.length, (index) {
        final link = topLinks[index];
        final value = link.clicks;
        final ratio = (value / maxClicks).clamp(0.0, 1.0);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: StudioPageStyle.soft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: StudioPageStyle.border),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.link, size: 16, color: _accent),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      link.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: StudioPageStyle.ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: StudioPageStyle.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  minHeight: 7,
                  value: ratio,
                  backgroundColor: StudioPageStyle.border,
                  valueColor: const AlwaysStoppedAnimation<Color>(_accent),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _fmtDate(String? date) {
    if (date == null || date.isEmpty) return '-';
    try {
      final d = DateTime.parse(date);
      return DateFormat.yMMMd(Localizations.localeOf(context).toString())
          .format(d);
    } catch (_) {
      return date;
    }
  }

  String _fmtTime(String? time) {
    if (time == null) return '-';
    final parts = time.split(':');
    if (parts.length >= 2) {
      return '${parts[0].padLeft(2, '0')}:${parts[1].padLeft(2, '0')}';
    }
    return time;
  }

  Widget _buildTodayAppointments(BuildContext context,
      {required int todayCount,
      required List<_DashboardAppointment> appointments}) {
    final loc = AppLocalizations.of(context);
    if (appointments.isEmpty) {
      return Column(children: [
        Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
                color: StudioPageStyle.successSoft, shape: BoxShape.circle),
            child: const Icon(Icons.event_available_outlined,
                color: StudioPageStyle.success, size: 30)),
        const SizedBox(height: 14),
        Text(
            todayCount == 0
                ? loc.dashboardNoAppointments
                : loc.dashboardNoAppointmentsData,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: _ink, fontSize: 15, fontWeight: FontWeight.w700)),
        const SizedBox(height: 7),
        Text(loc.dashboardScheduleEmptyHint,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _muted, fontSize: 13, height: 1.5)),
        const SizedBox(height: 14),
        TextButton.icon(
            onPressed: _openQuickAppointment,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: Text(loc.quickAppointment)),
      ]);
    }
    return Column(children: [
      for (final appt in appointments)
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: StudioPageStyle.soft,
              borderRadius: BorderRadius.circular(16)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: 66,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                decoration: BoxDecoration(
                    color: StudioPageStyle.background,
                    borderRadius: BorderRadius.circular(12)),
                child: Text(_fmtTime(appt.time),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: _accent,
                        fontSize: 13,
                        fontWeight: FontWeight.w800))),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(
                      appt.customerName ??
                          loc.dashboardCustomerFallback(appt.customerId),
                      style: const TextStyle(
                          color: _ink,
                          fontSize: 14,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(_fmtDate(appt.date),
                      style: const TextStyle(color: _muted, fontSize: 12)),
                  if (appt.phone.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(appt.phone,
                            style:
                                const TextStyle(color: _muted, fontSize: 12))),
                  if (appt.statusName.isNotEmpty)
                    Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: StudioPageStyle.successSoft,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(appt.statusName,
                            style: const TextStyle(
                                color: StudioPageStyle.success,
                                fontSize: 11,
                                fontWeight: FontWeight.w600))),
                ])),
          ]),
        ),
      Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
              onPressed: () => _openTabOrPush(1, const AppointmentsSection()),
              icon: const Icon(Icons.arrow_forward_rounded, size: 17),
              label: Text(loc.dashboardViewAppointments))),
    ]);
  }

  Widget _buildSectionCard(
          {required IconData icon,
          required String title,
          required Widget child}) =>
      Container(
        padding: const EdgeInsets.all(18),
        decoration: _cardDecoration(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, color: _accent, size: 20),
            const SizedBox(width: 10),
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        color: _ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)))
          ]),
          const SizedBox(height: 18),
          child,
        ]),
      );

  Widget _buildRatingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StudioPageStyle.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: StudioPageStyle.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: StudioPageStyle.warningSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('⭐', style: TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).dashboardReviewTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: StudioPageStyle.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  AppLocalizations.of(context).dashboardReviewHint,
                  style: const TextStyle(
                      fontSize: 12, color: StudioPageStyle.secondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              ElevatedButton(
                onPressed: _openRatingModal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                  foregroundColor: StudioPageStyle.onPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(AppLocalizations.of(context).dashboardReviewAction,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700)),
              ),
              TextButton(
                onPressed: _declineReview,
                style: TextButton.styleFrom(
                  foregroundColor: StudioPageStyle.secondary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(AppLocalizations.of(context).appointmentsClose,
                    style: const TextStyle(fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementBanner() {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AnnouncementsPage()),
        );
        // Geri dönünce sayacı sıfırla (okudular)
        if (mounted) setState(() => _unreadAnnouncementCount = 0);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_accent, StudioPageStyle.success],
            begin: AlignmentDirectional.centerStart,
            end: AlignmentDirectional.centerEnd,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.campaign_outlined,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                AppLocalizations.of(context)
                    .dashboardAnnouncements(_unreadAnnouncementCount),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(AppLocalizations.of(context).commonView,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final loc = AppLocalizations.of(context);
    final actions =
        <({IconData icon, String label, Color color, VoidCallback onTap})>[
      (
        icon: Icons.palette_outlined,
        label: loc.appearanceTitle,
        color: _accent,
        onTap: () => _navigateToPage(const AppearancePage(), 'appearance')
      ),
      (
        icon: Icons.schedule_rounded,
        label: loc.dashboardWorkingHours,
        color: StudioPageStyle.success,
        onTap: () => _navigateToPage(
            const WorkingPreferencesPage(), 'working_preferences')
      ),
      (
        icon: Icons.person_outline_rounded,
        label: loc.profileTitle,
        color: StudioPageStyle.warning,
        onTap: () => _navigateToPage(const ProfilePage(), 'profile')
      ),
      (
        icon: Icons.fact_check_outlined,
        label: loc.dashboardReviewAiChanges,
        color: _accent,
        onTap: () => _openBioLink('$apiBaseUrl/studio/management')
      ),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(loc.dashboardQuickActions,
          style: const TextStyle(
              color: _ink, fontSize: 18, fontWeight: FontWeight.w700)),
      const SizedBox(height: 13),
      LayoutBuilder(builder: (_, constraints) {
        final single = MediaQuery.textScalerOf(context).scale(14) > 21;
        final width =
            single ? constraints.maxWidth : (constraints.maxWidth - 12) / 2;
        return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: actions
                .map((action) => SizedBox(
                    width: width,
                    child: DashboardPress(
                        child: Material(
                      color: StudioPageStyle.surface,
                      shape: RoundedRectangleBorder(
                          borderRadius: StudioPageStyle.cardCorners,
                          side:
                              const BorderSide(color: StudioPageStyle.border)),
                      child: InkWell(
                          borderRadius: StudioPageStyle.cardCorners,
                          onTap: action.onTap,
                          child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(children: [
                                Icon(action.icon,
                                    color: action.color, size: 21),
                                const SizedBox(width: 10),
                                Expanded(
                                    child: Text(action.label,
                                        style: const TextStyle(
                                            color: _ink,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600))),
                              ]))),
                    ))))
                .toList());
      }),
    ]);
  }

  Future<void> _openQuickAppointment() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const AppointmentsSection(autoShowQuick: true),
    ));
    if (mounted) await _fetchDashboard(force: true);
  }

  Widget _buildDashboardBody() {
    final loc = AppLocalizations.of(context);
    return AnimatedBuilder(
        animation: _entry,
        builder: (context, _) => RefreshIndicator(
              color: _accent,
              onRefresh: () => _fetchDashboard(force: true),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 28),
                children: [
                  Stack(children: [
                    const Positioned.fill(child: DashboardDataFlow()),
                    _heroSection(),
                  ]),
                  const SizedBox(height: 22),
                  _enter(
                      3,
                      _buildSectionCard(
                          icon: Icons.event_available_outlined,
                          title: loc.dashboardTodayAppointments,
                          child: _buildTodayAppointments(context,
                              todayCount: _todayAppointmentCount,
                              appointments: _todayAppointments))),
                  const SizedBox(height: 18),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    FilledButton.icon(
                      onPressed: () =>
                          _navigateToPage(const AppearancePage(), 'appearance'),
                      icon: const Icon(Icons.link_rounded, size: 18),
                      label: Text(loc.myLinks),
                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        minimumSize: const Size(0, 44),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _openQuickAppointment,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(loc.quickAppointment),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _accent,
                        minimumSize: const Size(0, 44),
                        side: const BorderSide(color: StudioPageStyle.border),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 22),
                  _buildQuickActions(),
                  const SizedBox(height: 16),
                  if (_unreadAnnouncementCount > 0) ...[
                    _buildAnnouncementBanner(),
                    const SizedBox(height: 20)
                  ],
                  const SizedBox(height: 22),
                  _buildSectionCard(
                      icon: Icons.bar_chart_rounded,
                      title: loc.dashboardDailyClicks,
                      child: _buildDailyClicks(_dailyClicks)),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                      icon: Icons.link_rounded,
                      title: loc.dashboardTopLinks,
                      child: Column(children: [
                        _buildTopLinks(_topLinks),
                        if (_topLinks.isNotEmpty)
                          Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: TextButton.icon(
                                  onPressed: () => _navigateToPage(
                                      const AppearancePage(), 'appearance'),
                                  icon: const Icon(Icons.arrow_forward_rounded,
                                      size: 17),
                                  label: Text(loc.myLinks))),
                      ])),
                  const SizedBox(height: 22),
                  const BlogHighlightsStrip(),
                  if (_showRatingCard) ...[
                    const SizedBox(height: 20),
                    _buildRatingCard()
                  ],
                ],
              ),
            ));
  }

  Widget _drawerItem(IconData icon, String label, VoidCallback onTap) =>
      ListTile(
        leading: Icon(icon, color: _muted, size: 21),
        title: Text(label,
            style: const TextStyle(
                color: _ink, fontSize: 14, fontWeight: FontWeight.w500)),
        onTap: onTap,
      );

  Future<void> _logout() async {
    final appState = context.findAncestorStateOfType<LiikAppState>();
    await clearTokens();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('authToken');
    try {
      final google = GoogleSignIn(
          scopes: const ['email'], serverClientId: googleWebServerClientId);
      await google.signOut();
      await google.disconnect();
    } catch (_) {}
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
            builder: (_) => LoginPage(
                onLocaleChange: (locale) => appState?.setLocale(locale))),
        (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return StudioScaffold(
      backgroundColor: StudioPageStyle.background,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: StudioPageStyle.background,
        foregroundColor: _ink,
        titleSpacing: 0,
        toolbarHeight: 64,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: StudioPageStyle.border),
        ),
        title: Row(children: [
          const Flexible(child: StudioWordmark()),
        ]),
        actions: [
          IconButton(
              tooltip: switch (Localizations.localeOf(context).languageCode) {
                'pt' => 'Alterações de IA pendentes',
                'id' => 'Perubahan AI yang menunggu',
                'ar' => 'تغييرات الذكاء الاصطناعي المعلقة',
                _ => 'Pending AI changes',
              },
              onPressed: () async {
                await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AiActivityPage()));
                if (mounted) _fetchPendingAiChanges();
              },
              icon: Badge(
                  isLabelVisible: _pendingAiChanges > 0,
                  label: Text(
                      _pendingAiChanges > 99 ? '99+' : '$_pendingAiChanges'),
                  child: const Icon(Icons.fact_check_outlined))),
          IconButton(
              tooltip: loc.announcementsTitle,
              onPressed: () async {
                await Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const AnnouncementsPage()));
                if (mounted) setState(() => _unreadAnnouncementCount = 0);
              },
              icon: Badge(
                  isLabelVisible: _unreadAnnouncementCount > 0,
                  backgroundColor: const Color(0xFFFF6055),
                  child: const Icon(Icons.notifications_none_rounded))),
          IconButton(
              tooltip: loc.profile,
              onPressed: () => _navigateToPage(const ProfilePage(), 'profile'),
              icon: const CircleAvatar(
                radius: 17,
                backgroundColor: StudioPageStyle.mint,
                foregroundColor: StudioPageStyle.deep,
                child: Icon(Icons.person_outline_rounded, size: 19),
              )),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
          backgroundColor: StudioPageStyle.surface,
          child: SafeArea(
              child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  children: [
                Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 22),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const StudioWordmark(),
                          const SizedBox(height: 14),
                          Text(loc.dashboardDrawerSubtitle,
                              style: const TextStyle(
                                  color: _muted, fontSize: 13, height: 1.5)),
                        ])),
                _drawerItem(
                    Icons.home_outlined,
                    loc.dashboardHome,
                    () => _navigateFromDrawer(
                        tabIndex: 0, routeName: 'dashboard')),
                _drawerItem(
                    Icons.event_note_outlined,
                    loc.dashboardAppointments,
                    () => _navigateFromDrawer(
                        tabIndex: 1, routeName: 'appointments')),
                _drawerItem(
                    Icons.groups_outlined,
                    loc.customersTitle,
                    () => _navigateFromDrawer(
                        tabIndex: 2, routeName: 'customers')),
                _drawerItem(
                    Icons.schedule_outlined,
                    loc.dashboardWorkingHours,
                    () => _navigateFromDrawer(
                        page: const WorkingPreferencesPage(),
                        routeName: 'working_preferences')),
                const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Divider(color: StudioPageStyle.border)),
                _drawerItem(Icons.palette_outlined, loc.appearanceTitle, () {
                  Navigator.pop(context);
                  _navigateToPage(const AppearancePage(), 'appearance');
                }),
                _drawerItem(
                    Icons.insights_rounded,
                    loc.analyticsTitle,
                    () => _navigateFromDrawer(
                        page: const AnalyticsPage(), routeName: 'analytics')),
                _drawerItem(
                    Icons.fact_check_outlined,
                    switch (Localizations.localeOf(context).languageCode) {
                      'pt' => 'Atividade de IA',
                      'id' => 'Aktivitas AI',
                      'ar' => 'نشاط الذكاء الاصطناعي',
                      _ => 'AI activity',
                    },
                    () => _navigateFromDrawer(
                        page: const AiActivityPage(),
                        routeName: 'ai_activity')),
                _drawerItem(
                    Icons.hub_outlined,
                    switch (Localizations.localeOf(context).languageCode) {
                      'pt' => 'Conexões de IA',
                      'id' => 'Koneksi AI',
                      'ar' => 'اتصالات الذكاء الاصطناعي',
                      _ => 'AI connections',
                    },
                    () => _navigateFromDrawer(
                        page: const AiConnectionsPage(),
                        routeName: 'ai_connections')),
                const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Divider(color: StudioPageStyle.border)),
                _drawerItem(
                    Icons.person_outline,
                    loc.profile,
                    () => _navigateFromDrawer(
                        page: const ProfilePage(), routeName: 'profile')),
                _drawerItem(
                    Icons.workspace_premium_outlined,
                    loc.premiumTitle,
                    () => _navigateFromDrawer(
                        page: const PremiumPage(), routeName: 'premium')),
                _drawerItem(
                    Icons.menu_book_outlined,
                    loc.blogTitle,
                    () => _navigateFromDrawer(
                        page: const BlogPage(), routeName: 'blog')),
                _drawerItem(
                    Icons.support_agent_outlined,
                    loc.support,
                    () => _navigateFromDrawer(
                        page: const SupportPage(), routeName: 'support')),
                const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Divider(color: StudioPageStyle.border)),
                _drawerItem(Icons.logout_rounded, loc.exit, _logout),
              ]))),
      body: StudioPageBackground(
          child: SafeArea(
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(color: _accent))
                  : _error != null
                      ? Center(
                          child: SingleChildScrollView(
                              padding: const EdgeInsets.all(28),
                              child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                        _noInternet
                                            ? Icons.wifi_off_rounded
                                            : Icons.cloud_off_outlined,
                                        size: 48,
                                        color: _muted),
                                    const SizedBox(height: 16),
                                    Text(_error!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            color: _muted,
                                            fontSize: 14,
                                            height: 1.5)),
                                    const SizedBox(height: 20),
                                    FilledButton.icon(
                                        onPressed: () =>
                                            _fetchDashboard(force: true),
                                        icon: const Icon(Icons.refresh_rounded),
                                        label: Text(loc.dashboardRetry),
                                        style: FilledButton.styleFrom(
                                            backgroundColor: _ink)),
                                  ])))
                      : _buildDashboardBody())),
      bottomNavigationBar: widget.showBottomNav
          ? MainNavBar(currentIndex: 0, onIndexSelected: widget.onTabSelected)
          : null,
    );
  }
}

class _DashboardTopLink {
  const _DashboardTopLink({
    required this.title,
    required this.clicks,
  });

  final String title;
  final double clicks;
}

class _DashboardAppointment {
  const _DashboardAppointment({
    required this.customerId,
    required this.customerName,
    required this.phone,
    required this.date,
    required this.time,
    required this.statusName,
  });

  final String customerId;
  final String? customerName;
  final String phone;
  final String? date;
  final String? time;
  final String statusName;
}

// ── Rating Modal ──────────────────────────────────────────────────────────────

class _RatingModal extends StatefulWidget {
  final Future<void> Function(int stars, String comment) onSubmit;
  final VoidCallback onDecline;

  const _RatingModal({required this.onSubmit, required this.onDecline});

  @override
  State<_RatingModal> createState() => _RatingModalState();
}

class _RatingModalState extends State<_RatingModal> {
  int _selectedStars = 0;
  final _commentCtrl = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_selectedStars == 0) return;
    setState(() => _submitting = true);
    await widget.onSubmit(_selectedStars, _commentCtrl.text.trim());
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: StudioPageStyle.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsetsDirectional.fromSTEB(24, 20, 24, 24 + bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: StudioPageStyle.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Emoji + başlık
          const Text('😊', style: TextStyle(fontSize: 44)),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).dashboardFeedbackTitle,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: StudioPageStyle.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            AppLocalizations.of(context).dashboardFeedbackHint,
            textAlign: TextAlign.center,
            style:
                const TextStyle(fontSize: 13, color: StudioPageStyle.secondary),
          ),
          const SizedBox(height: 24),

          // Yıldızlar
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              final filled = i < _selectedStars;
              return GestureDetector(
                onTap: () => setState(() => _selectedStars = i + 1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    filled ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 44,
                    color: filled
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFFD1D5DB),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),

          // Yıldız etiketi
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              _starLabel(_selectedStars),
              key: ValueKey(_selectedStars),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _selectedStars > 0
                    ? const Color(0xFFF59E0B)
                    : StudioPageStyle.secondary,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Yorum alanı
          TextField(
            controller: _commentCtrl,
            maxLines: 3,
            maxLength: 500,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context).dashboardFeedbackComment,
              hintStyle: const TextStyle(color: Color(0xFFD1D5DB)),
              filled: true,
              fillColor: StudioPageStyle.input,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: StudioPageStyle.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: StudioPageStyle.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    const BorderSide(color: Color(0xFF6366F1), width: 1.5),
              ),
              contentPadding: const EdgeInsets.all(14),
              counterStyle: const TextStyle(
                  fontSize: 11, color: StudioPageStyle.secondary),
            ),
          ),
          const SizedBox(height: 20),

          // Butonlar
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: (_selectedStars > 0 && !_submitting) ? _submit : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                foregroundColor: StudioPageStyle.onPrimary,
                disabledBackgroundColor: StudioPageStyle.border,
                disabledForegroundColor: StudioPageStyle.secondary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : Text(AppLocalizations.of(context).dashboardFeedbackSubmit,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              widget.onDecline();
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: StudioPageStyle.secondary,
            ),
            child: Text(AppLocalizations.of(context).commonNotNow,
                style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }

  String _starLabel(int stars) {
    switch (stars) {
      case 1:
        return AppLocalizations.of(context).ratingVeryBad;
      case 2:
        return AppLocalizations.of(context).ratingBad;
      case 3:
        return AppLocalizations.of(context).ratingAverage;
      case 4:
        return AppLocalizations.of(context).ratingGood;
      case 5:
        return AppLocalizations.of(context).ratingExcellent;
      default:
        return AppLocalizations.of(context).ratingSelect;
    }
  }
}
