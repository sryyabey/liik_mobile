import 'widgets/studio_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Added import for SharedPreferences
import 'auth.dart';
import 'billing/billing_service.dart';
import 'user_timezone.dart';
import 'app_locale.dart';
import 'login_page.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'main_tabs_page.dart';
import 'widgets/studio_page.dart';
import 'services/mobile_push_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final savedLanguage = preferences.getString('preferred_locale');
  setApiLocale(savedLanguage != null && savedLanguage.isNotEmpty
      ? parseLiikLocale(savedLanguage)
      : resolveLiikLocale(WidgetsBinding.instance.platformDispatcher.locale));
  await UserTimeZone.load();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const ProviderScope(child: LiikApp()));
}

class LiikApp extends StatefulWidget {
  const LiikApp({super.key});

  @override
  State<LiikApp> createState() => LiikAppState();
}

class LiikAppState extends State<LiikApp> {
  Locale? _locale = apiLocale;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    MobilePushService.instance.start();
    BillingService.instance.start();
    _initLocale();
    _checkLoginStatus();
  }

  Future<void> _initLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('preferred_locale');
    final locale = saved != null && saved.isNotEmpty
        ? parseLiikLocale(saved)
        : resolveLiikLocale(WidgetsBinding.instance.platformDispatcher.locale);
    if (!mounted) return;
    setApiLocale(locale);
    setState(() => _locale = locale);
    await prefs.setString('preferred_locale', locale.toLanguageTag());
  }

  void _checkLoginStatus() async {
    final token = await getAccessToken();
    if (token != null && token.isNotEmpty) {
      setState(() {
        _isLoggedIn = true;
      });
    }
  }

  void setLocale(Locale locale) async {
    final supported = resolveLiikLocale(locale);
    setApiLocale(supported);
    setState(() => _locale = supported);
    MobilePushService.instance.refreshRegistration();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('preferred_locale', supported.toLanguageTag());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liik',
      navigatorKey: MobilePushService.instance.navigatorKey,
      scaffoldMessengerKey: MobilePushService.instance.messengerKey,
      builder: (context, child) => StudioNavigationHost(child: child!),
      debugShowCheckedModeBanner: false,
      theme: StudioPageStyle.theme,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: liikLocales,
      locale: _locale ?? defaultLiikLocale,
      home: _isLoggedIn
          ? const MainTabsPage()
          : SplashScreen(onLocaleChange: setLocale),
    );
  }
}

// Liik welcome flow.
class SplashScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  const SplashScreen({super.key, required this.onLocaleChange});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                OnboardingScreen(onLocaleChange: widget.onLocaleChange),
          ));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: StudioPageStyle.background,
        body: Center(
            child: Padding(
          padding: const EdgeInsets.all(40),
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Image.asset('assets/liik-logo-2.png',
                  semanticLabel: 'Liik — Link, Identity, Interaction, Key')),
        )),
      );
}

const _ink = StudioPageStyle.ink;
const _accent = StudioPageStyle.primary;
const _muted = StudioPageStyle.secondary;

class OnboardingScreen extends StatefulWidget {
  final void Function(Locale) onLocaleChange;
  const OnboardingScreen({super.key, required this.onLocaleChange});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _current = 0;

  void _goToLogin() => Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginPage(onLocaleChange: widget.onLocaleChange),
      ));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final titles = [loc.onboardTitle1, loc.onboardTitle2, loc.onboardTitle3];
    final descriptions = [loc.onboardDesc1, loc.onboardDesc2, loc.onboardDesc3];
    final labels = [loc.onboardBadge1, loc.onboardBadge2, loc.onboardBadge3];
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      backgroundColor: StudioPageStyle.background,
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(children: [
          Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 16, 4),
              child: Row(children: [
                Expanded(
                    child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child:
                                Row(mainAxisSize: MainAxisSize.min, children: [
                              Image.asset('assets/liik-logo-2.png',
                                  width: 100,
                                  height: 54,
                                  fit: BoxFit.contain,
                                  semanticLabel: 'Liik'),
                            ])))),
                Flexible(
                    flex: 2,
                    child: LiikLanguagePicker(
                        onChanged: widget.onLocaleChange,
                        foregroundColor: _accent)),
                TextButton(
                    onPressed: _goToLogin,
                    style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8)),
                    child: Text(loc.onboardSkip,
                        style: const TextStyle(color: _accent, fontSize: 12))),
              ])),
          Expanded(
              child: PageView.builder(
            controller: _controller,
            itemCount: 3,
            onPageChanged: (value) => setState(() => _current = value),
            itemBuilder: (context, index) => LayoutBuilder(
                builder: (context, size) => SingleChildScrollView(
                      padding:
                          const EdgeInsetsDirectional.fromSTEB(28, 16, 28, 20),
                      child: ConstrainedBox(
                          constraints: BoxConstraints(
                              minHeight: (size.maxHeight - 36)
                                  .clamp(0.0, double.infinity)),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(labels[index],
                                    style: const TextStyle(
                                        color: _accent,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.2)),
                                const SizedBox(height: 8),
                                Text(titles[index],
                                    style: const TextStyle(
                                      color: _ink,
                                      fontFamily: null,
                                      fontFamilyFallback: StudioPageStyle.serif,
                                      fontSize: 36,
                                      height: 1.08,
                                      fontWeight: FontWeight.w700,
                                    )),
                                const SizedBox(height: 10),
                                Text(descriptions[index],
                                    style: const TextStyle(
                                        color: _muted,
                                        fontSize: 14,
                                        height: 1.5)),
                                const SizedBox(height: 18),
                                SizedBox(
                                    height: (size.maxHeight * .49)
                                        .clamp(210.0, 320.0),
                                    width: double.infinity,
                                    child: _LiikPreview(index: index)),
                              ])),
                    )),
          )),
          Container(
              decoration: const BoxDecoration(
                color: StudioPageStyle.surface,
                border: Border(top: BorderSide(color: StudioPageStyle.border)),
              ),
              padding: const EdgeInsetsDirectional.fromSTEB(28, 12, 28, 8),
              child: Column(children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                        3,
                        (i) => AnimatedContainer(
                              duration: reduceMotion
                                  ? Duration.zero
                                  : const Duration(milliseconds: 200),
                              height: 6,
                              width: i == _current ? 28 : 7,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                  color: i == _current
                                      ? _accent
                                      : StudioPageStyle.border,
                                  borderRadius: BorderRadius.circular(12)),
                            ))),
                const SizedBox(height: 12),
                SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (_current == 2) {
                          _goToLogin();
                        } else if (reduceMotion) {
                          _controller.jumpToPage(_current + 1);
                        } else {
                          _controller.nextPage(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeInOutCubic);
                        }
                      },
                      style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              vertical: 13, horizontal: 18),
                          shape: const RoundedRectangleBorder(
                              borderRadius: StudioPageStyle.cardCorners)),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                                child: Text(
                                    _current == 2
                                        ? loc.onboardStart
                                        : loc.onboardContinue,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700),
                                    textAlign: TextAlign.center)),
                            const SizedBox(width: 12),
                            const Icon(Icons.arrow_forward_rounded, size: 20),
                          ]),
                    )),
                const SizedBox(height: 2),
                TextButton(
                    onPressed: _goToLogin,
                    child: Text(loc.onboardLogin,
                        style: const TextStyle(color: _muted, fontSize: 13))),
              ])),
        ]),
      ))),
    );
  }
}

class _LiikPreview extends StatelessWidget {
  final int index;
  const _LiikPreview({required this.index});

  Widget _tile(IconData icon, String title,
          {String? subtitle, bool selected = false}) =>
      Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: selected ? StudioPageStyle.mint : StudioPageStyle.soft,
            borderRadius: BorderRadius.circular(14),
            border:
                Border.all(color: selected ? _accent : StudioPageStyle.border)),
        child: Row(children: [
          Icon(icon, color: _accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: const TextStyle(
                        color: _ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
                if (subtitle != null)
                  Text(subtitle,
                      style: const TextStyle(color: _muted, fontSize: 11)),
              ])),
          Icon(selected ? Icons.check_circle_rounded : Icons.north_east_rounded,
              color: selected ? _accent : _muted, size: 17),
        ]),
      );

  @override
  Widget build(BuildContext context) => Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
            color: StudioPageStyle.soft,
            borderRadius: StudioPageStyle.cardCorners),
        child: Transform.rotate(
            angle: index.isEven ? -.035 : .035,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 310),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: StudioPageStyle.surface,
                  borderRadius: StudioPageStyle.cardCorners,
                  border: Border.all(color: StudioPageStyle.border),
                  boxShadow: [
                    BoxShadow(
                        color: _ink.withValues(alpha: .07),
                        blurRadius: 25,
                        offset: const Offset(0, 12))
                  ]),
              child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                      width: 240,
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        if (index == 0) ...[
                          Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                  color: StudioPageStyle.mint,
                                  shape: BoxShape.circle),
                              child: const Icon(Icons.person_outline_rounded,
                                  color: _accent, size: 30)),
                          const SizedBox(height: 10),
                          Text(AppLocalizations.of(context).onboardPreviewName,
                              style: const TextStyle(
                                  color: _ink,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text(
                              AppLocalizations.of(context)
                                  .onboardPreviewTagline,
                              style:
                                  const TextStyle(color: _muted, fontSize: 11)),
                          _tile(
                              Icons.public_rounded,
                              AppLocalizations.of(context)
                                  .onboardPreviewExplore),
                          _tile(Icons.calendar_today_rounded,
                              AppLocalizations.of(context).onboardPreviewBook),
                        ] else if (index == 1) ...[
                          Row(children: [
                            const Icon(Icons.calendar_month_rounded,
                                color: _accent),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Text(
                                    AppLocalizations.of(context)
                                        .onboardPreviewCall,
                                    style: const TextStyle(
                                        color: _ink,
                                        fontWeight: FontWeight.w800)))
                          ]),
                          const SizedBox(height: 8),
                          Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                  AppLocalizations.of(context)
                                      .onboardPreviewDuration,
                                  style: const TextStyle(
                                      color: _muted, fontSize: 12))),
                          const SizedBox(height: 16),
                          Row(
                              children: List.generate(
                                  5,
                                  (i) => Expanded(
                                          child: Container(
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 3),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        decoration: BoxDecoration(
                                            color: i == 2
                                                ? _accent
                                                : StudioPageStyle.soft,
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        child: Text('${18 + i}',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: i == 2
                                                    ? Colors.white
                                                    : _ink,
                                                fontWeight: FontWeight.w700)),
                                      )))),
                          _tile(Icons.schedule_rounded, '10:30 – 11:00',
                              selected: true),
                          _tile(Icons.schedule_rounded, '14:00 – 14:30'),
                        ] else ...[
                          Image.asset('assets/liik-logo-2.png',
                              width: 230, height: 115, fit: BoxFit.contain),
                          _tile(Icons.link_rounded,
                              AppLocalizations.of(context).onboardPreviewReady,
                              subtitle: AppLocalizations.of(context)
                                  .onboardPreviewShareHint),
                          _tile(
                              Icons.ios_share_rounded,
                              AppLocalizations.of(context)
                                  .onboardPreviewConnections,
                              selected: true),
                        ],
                      ]))),
            )),
      );
}
