import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../widgets/studio_page.dart';
import '../main_tabs_page.dart';
import 'billing_service.dart';

class PremiumPage extends StatefulWidget {
  const PremiumPage({super.key, this.service});
  final BillingService? service;
  @override
  State<PremiumPage> createState() => _PremiumPageState();
}

class _PremiumPageState extends State<PremiumPage> {
  late final BillingService billing = widget.service ?? BillingService.instance;
  String period = 'annual';
  static const _ink = StudioPageStyle.ink;
  static const _muted = StudioPageStyle.secondary;
  static const _accent = StudioPageStyle.primary;
  static const _premiumGold = Color(0xFF795120);
  static const _premiumSoft = Color(0xFFF7EAD1);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) billing.load();
    });
  }

  Future<void> _open(String url) async {
    try {
      if (await launchUrl(Uri.parse(url),
          mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {}
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).premiumError)));
    }
  }

  Widget _surface(Widget child,
          {EdgeInsets padding = const EdgeInsets.all(20),
          Color background = StudioPageStyle.surface}) =>
      Container(
        padding: padding,
        decoration: BoxDecoration(
          color: background,
          borderRadius: StudioPageStyle.cardCorners,
          border: Border.all(color: StudioPageStyle.border),
        ),
        child: child,
      );

  Widget _heading(String text) => Text(text,
      style: const TextStyle(
          color: _ink,
          fontFamily: 'Georgia',
          fontFamilyFallback: StudioPageStyle.serif,
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -.4));

  Widget _hero(AppLocalizations loc) => _surface(
      Column(children: [
        DecoratedBox(
          decoration: const BoxDecoration(
            color: _premiumSoft,
            borderRadius: StudioPageStyle.cardCorners,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Image.asset('assets/fav.png',
                width: 48, height: 48, semanticLabel: 'Liik'),
          ),
        ),
        const SizedBox(height: 12),
        Text(loc.premiumTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: StudioPageStyle.deep,
                fontFamily: 'Georgia',
                fontFamilyFallback: StudioPageStyle.serif,
                fontSize: 32,
                height: 1.08,
                fontWeight: FontWeight.w700,
                letterSpacing: -1)),
        const SizedBox(height: 12),
        Text(loc.premiumIntro,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _muted, fontSize: 13, height: 1.6)),
      ]),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20));

  Widget _status(AppLocalizations loc, PlanStatus? status, DateTime? expiry) {
    final subscription = status?.subscription ?? {};
    final premium = status?.premium == true;
    final color = premium ? _premiumGold : _accent;
    return _surface(
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: premium ? _premiumSoft : StudioPageStyle.mint,
                  borderRadius: BorderRadius.circular(11)),
              child: Icon(
                  premium
                      ? Icons.verified_outlined
                      : Icons.person_outline_rounded,
                  color: color,
                  size: 20)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                    status == null
                        ? loc.premiumStatusUnknown
                        : premium
                            ? loc.premiumCurrentPremium
                            : loc.premiumCurrentFree,
                    style: const TextStyle(
                        color: _ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
                if (expiry != null)
                  Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                          loc.premiumAccessUntil(DateFormat.yMMMd(
                                  Localizations.localeOf(context)
                                      .toLanguageTag())
                              .format(expiry.toLocal())),
                          style: const TextStyle(
                              color: _muted, fontSize: 12, height: 1.5))),
                if (subscription['state'] == 'cancelled')
                  Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(loc.premiumRenewalOff,
                          style: const TextStyle(
                              color: _muted, fontSize: 12, height: 1.5))),
                if ([
                  'on_hold',
                  'paused',
                  'expired',
                  'revoked',
                  'pending',
                  'grace_period'
                ].contains(subscription['state']))
                  Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(loc.premiumReviewStore,
                          style: const TextStyle(
                              color: _muted, fontSize: 12, height: 1.5))),
              ])),
        ]),
        padding: const EdgeInsets.all(16),
        background: premium
            ? _premiumSoft.withValues(alpha: .35)
            : StudioPageStyle.surface);
  }

  Widget _comparison(AppLocalizations loc) {
    final features = [
      (
        Icons.calendar_today_outlined,
        _accent,
        loc.premiumAppointments,
        loc.premiumDailyFive,
        loc.premiumUnlimited
      ),
      (
        Icons.people_outline_rounded,
        _accent,
        loc.premiumCustomers,
        '50',
        loc.premiumUnlimited
      ),
      (
        Icons.insights_rounded,
        const Color(0xFFC94036),
        loc.premiumAnalytics,
        loc.analyticsDays(7),
        '7 / 30 / 90 ${loc.premiumDays}'
      ),
      (
        Icons.palette_outlined,
        const Color(0xFFA16C00),
        loc.premiumThemes,
        loc.premiumFreeThemes,
        loc.premiumAllThemes
      ),
    ];
    return _surface(
        Column(children: [
          Row(children: [
            Expanded(child: _heading('Free')),
            Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                    color: StudioPageStyle.mint,
                    borderRadius: BorderRadius.circular(8)),
                child: const Text('Premium',
                    style: TextStyle(
                        color: _accent,
                        fontSize: 13,
                        fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 6),
          for (var i = 0; i < features.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: StudioPageStyle.border),
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: features[i].$2.withValues(alpha: .08),
                              borderRadius: BorderRadius.circular(10)),
                          child: Icon(features[i].$1,
                              color: features[i].$2, size: 17)),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text(features[i].$3,
                                style: const TextStyle(
                                    color: _ink,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 5),
                            LayoutBuilder(builder: (context, size) {
                              final free = Text('Free · ${features[i].$4}',
                                  style: const TextStyle(
                                      color: _muted,
                                      fontSize: 12,
                                      height: 1.5));
                              final paid = Text('Premium · ${features[i].$5}',
                                  style: const TextStyle(
                                      color: _accent,
                                      fontSize: 12,
                                      height: 1.5,
                                      fontWeight: FontWeight.w700));
                              if (size.maxWidth < 260 ||
                                  MediaQuery.textScalerOf(context).scale(1) >
                                      1.3) {
                                return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      free,
                                      const SizedBox(height: 4),
                                      paid
                                    ]);
                              }
                              return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(child: free),
                                    const SizedBox(width: 12),
                                    Expanded(child: paid)
                                  ]);
                            }),
                          ])),
                    ])),
          ],
        ]),
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 2));
  }

  Widget _plan(String value, AppLocalizations loc) {
    final selected = period == value;
    final introPrice = value == 'annual' ? billing.annualIntroPrice : null;
    return Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? StudioPageStyle.mint : StudioPageStyle.surface,
          borderRadius: StudioPageStyle.cardCorners,
          child: InkWell(
            key: ValueKey('premium-plan-$value'),
            onTap: billing.busy ? null : () => setState(() => period = value),
            borderRadius: StudioPageStyle.cardCorners,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  borderRadius: StudioPageStyle.cardCorners,
                  border: Border.all(
                      color: selected ? _accent : StudioPageStyle.border,
                      width: selected ? 1.5 : 1)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Text(
                                  value == 'monthly'
                                      ? loc.premiumMonthly
                                      : loc.premiumAnnual,
                                  style: const TextStyle(
                                      color: _ink,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700))),
                          const SizedBox(width: 8),
                          Icon(
                              selected
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: selected ? _accent : _muted,
                              size: 20),
                        ]),
                    const SizedBox(height: 12),
                    Text(
                        introPrice ??
                            billing.offers[value]?.price ??
                            loc.premiumUnavailable,
                        style: TextStyle(
                            color:
                                billing.offers[value] == null ? _muted : _ink,
                            fontFamily: billing.offers[value] == null
                                ? null
                                : 'Georgia',
                            fontFamilyFallback: StudioPageStyle.serif,
                            fontSize: billing.offers[value] == null ? 14 : 27,
                            height: 1.2,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.5)),
                    if (introPrice != null) ...[
                      const SizedBox(height: 6),
                      Text(loc.premiumFirstYear,
                          style: const TextStyle(
                              color: _accent,
                              fontSize: 13,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(
                          loc.premiumAnnualRenewal(
                              billing.offers[value]!.price),
                          style: const TextStyle(color: _muted, fontSize: 12)),
                    ],
                  ]),
            ),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return AnimatedBuilder(
        animation: billing,
        builder: (context, _) {
          final status = billing.status;
          final subscription = status?.subscription ?? {};
          final messages = {
            'error': loc.premiumError,
            'pending': loc.premiumPending,
            'restoring': loc.premiumRestoring,
            'verifying': loc.premiumVerifying,
            'cancelled': loc.premiumCancelled,
            'verified': loc.premiumVerified,
            'inactive': loc.premiumInactive,
            'verificationFailed': loc.premiumVerificationFailed,
            'accountMismatch': loc.premiumAccountMismatch,
            'restoreFinished': loc.premiumRestoreFinished,
          };
          final expiry = DateTime.tryParse(
              (subscription['expires_at'] ?? status?.data['legacy_expires_at'])
                      ?.toString() ??
                  '');
          return Scaffold(
            backgroundColor: StudioPageStyle.background,
            appBar: AppBar(
              title: Text(loc.premiumTitle,
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -.2)),
              backgroundColor: StudioPageStyle.background,
              foregroundColor: _ink,
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: false,
              actions: [
                IconButton(
                  tooltip: loc.dashboardHome,
                  icon: const Icon(Icons.home_outlined, color: _accent),
                  onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                        builder: (_) => const MainTabsPage()),
                    (_) => false,
                  ),
                ),
                IconButton(
                    tooltip: loc.refresh,
                    onPressed:
                        billing.loading || billing.busy ? null : billing.load,
                    icon: const Icon(Icons.refresh_rounded, color: _muted)),
                const SizedBox(width: 4)
              ],
              bottom: const PreferredSize(
                  preferredSize: Size.fromHeight(1),
                  child: Divider(height: 1, color: StudioPageStyle.border)),
            ),
            body: StudioPageBackground(
                child: SafeArea(
                    child: Center(
                        child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  children: [
                    _hero(loc),
                    const SizedBox(height: 12),
                    _status(loc, status, expiry),
                    const SizedBox(height: 20),
                    _comparison(loc),
                    const SizedBox(height: 20),
                    if (billing.loading)
                      const Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: LinearProgressIndicator(
                              color: _accent,
                              backgroundColor: StudioPageStyle.mint)),
                    LayoutBuilder(builder: (context, size) {
                      final monthly = _plan('monthly', loc),
                          annual = _plan('annual', loc);
                      if (size.maxWidth < 330 ||
                          MediaQuery.textScalerOf(context).scale(1) > 1.3) {
                        return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              monthly,
                              const SizedBox(height: 10),
                              annual
                            ]);
                      }
                      return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: monthly),
                            const SizedBox(width: 12),
                            Expanded(child: annual)
                          ]);
                    }),
                    if (!billing.loading && !billing.offers.containsKey(period))
                      Padding(
                          padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
                          child: Text(loc.premiumStoreNotReady,
                              style: const TextStyle(
                                  color: _muted, fontSize: 12, height: 1.5))),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: billing.canBuy(period)
                          ? () => billing.buy(period)
                          : null,
                      style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: StudioPageStyle.soft,
                          disabledForegroundColor: _muted,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 18),
                          shape: RoundedRectangleBorder(
                              borderRadius: StudioPageStyle.cardCorners)),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                                child: Text(loc.premiumSubscribe,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700))),
                            const SizedBox(width: 10),
                            const Icon(Icons.arrow_forward_rounded, size: 19),
                          ]),
                    ),
                    if (messages[billing.notice] != null)
                      Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Semantics(
                              liveRegion: true,
                              child: _surface(
                                  Text(messages[billing.notice]!,
                                      style: const TextStyle(
                                          color: _ink,
                                          fontSize: 13,
                                          height: 1.5)),
                                  padding: const EdgeInsets.all(14)))),
                    if (billing.busy)
                      const Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: LinearProgressIndicator(color: _accent)),
                    const SizedBox(height: 14),
                    Text(loc.premiumRenewalTerms,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: _muted, fontSize: 11, height: 1.7)),
                    const SizedBox(height: 14),
                    _surface(
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextButton(
                                  onPressed: billing.busy ||
                                          !billing.purchasingEnabled ||
                                          billing.loading
                                      ? null
                                      : billing.restore,
                                  style: TextButton.styleFrom(
                                      foregroundColor: _accent),
                                  child: Text(loc.premiumRestore,
                                      textAlign: TextAlign.center)),
                              const Divider(
                                  height: 1, color: StudioPageStyle.border),
                              TextButton(
                                  onPressed: () => _open((subscription[
                                                  'store'] ??
                                              billing.platform) ==
                                          'apple'
                                      ? 'https://apps.apple.com/account/subscriptions'
                                      : 'https://play.google.com/store/account/subscriptions?package=dev.sryya.liik'),
                                  style: TextButton.styleFrom(
                                      foregroundColor: _accent),
                                  child: Text(loc.premiumManage,
                                      textAlign: TextAlign.center)),
                            ]),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4)),
                    const SizedBox(height: 8),
                    Wrap(alignment: WrapAlignment.center, children: [
                      TextButton(
                          onPressed: () => _open(privacyPolicyUrl),
                          child: Text(loc.premiumPrivacy,
                              style: const TextStyle(
                                  color: _muted, fontSize: 11))),
                      TextButton(
                          onPressed: () => _open(billing.platform == 'apple'
                              ? standardAppleEulaUrl
                              : 'https://play.google.com/intl/en_us/about/play-terms/'),
                          child: Text(loc.premiumTerms,
                              style: const TextStyle(
                                  color: _muted, fontSize: 11))),
                    ]),
                  ]),
            )))),
          );
        });
  }
}

Future<void> openPremium(BuildContext context) => Navigator.of(context)
    .push(MaterialPageRoute<void>(builder: (_) => const PremiumPage()));
