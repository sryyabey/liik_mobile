import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/billing/billing_service.dart';
import 'package:liik_mobile/billing/premium_page.dart';
import 'package:liik_mobile/dashboard_page.dart';
import 'package:liik_mobile/main_tabs_page.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_profile_page.dart';
import 'package:liik_mobile/pages/analytics.dart';
import 'package:liik_mobile/pages/announcements_page.dart';
import 'package:liik_mobile/pages/appearance_page.dart';
import 'package:liik_mobile/pages/appointments.dart';
import 'package:liik_mobile/pages/appointments_section.dart';
import 'package:liik_mobile/pages/blog_page.dart';
import 'package:liik_mobile/pages/calendar.dart';
import 'package:liik_mobile/pages/customer_csv_page.dart';
import 'package:liik_mobile/pages/customers.dart';
import 'package:liik_mobile/pages/my_links.dart';
import 'package:liik_mobile/pages/orders.dart';
import 'package:liik_mobile/pages/profile.dart';
import 'package:liik_mobile/pages/sms_templates.dart';
import 'package:liik_mobile/pages/support.dart';
import 'package:liik_mobile/pages/themes.dart';
import 'package:liik_mobile/pages/working_preferences.dart';
import 'package:liik_mobile/widgets/main_nav.dart';
import 'package:liik_mobile/widgets/studio_navigation.dart';
import 'package:liik_mobile/widgets/studio_page.dart';
import 'package:liik_mobile/widgets/studio_scaffold.dart';
import 'appointments_page_test.dart' show appointmentResponse;
import 'dashboard_page_test.dart' show dashboardFixture;
import 'my_links_page_test.dart' show linkFixtures;
import 'support_page_test.dart' show supportFixture;
import 'analytics_page_test.dart' as analytics show fixture;
import 'themes_page_test.dart'
    show ThemeTestWebView, ThemeTestDelegate, ThemeTestController;
import 'helpers/billing_api.dart';

http.Response json(dynamic data) =>
    http.Response(jsonEncode({'data': data}), 200,
        headers: {'content-type': 'application/json; charset=utf-8'});

http.Response screenResponse(http.Request request) {
  final path = request.url.path;
  if (path == '/api/dashboard') return json(dashboardFixture());
  if (path == '/api/user/profile')
    return json({
      'id': 1,
      'name': 'Alex',
      'username': 'alex',
      'timezone': 'UTC',
      'seo': {},
      'links': linkFixtures
    });
  if (path == '/api/working-preferences')
    return json({
      'preferences': [],
      'holidays': [],
      'first_appointment_session_count': 1
    });
  if (path == '/api/analytics') return json(analytics.fixture(7));
  if (path.contains('ai-profile') && path.endsWith('/meta'))
    return json({
      'professions': ['Consultant'],
      'themes': [],
      'existing_links': {}
    });
  if (path.endsWith('/tickets')) return json([supportFixture()]);
  if (path.startsWith('/api/blog') ||
      path.contains('announcements') ||
      path.contains('sms-templates') ||
      path.contains('orders') ||
      path.endsWith('/themes')) return json([]);
  return appointmentResponse(request);
}

Widget screenApp(Widget page,
        {double scale = 1, Locale locale = defaultLiikLocale}) =>
    ProviderScope(
        child: MaterialApp(
            theme: StudioPageStyle.theme,
            locale: locale,
            supportedLocales: liikLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            builder: (context, child) => StudioNavigationHost(
                child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                        textScaler: TextScaler.linear(scale),
                        disableAnimations: true),
                    child: child!)),
            home: page));

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    WebViewPlatform.instance = _NavigationTestWebView();
  });

  final pages = <String, Widget Function()>{
    'Home': () => const DashboardPage(),
    'Appointment section': () => const AppointmentsSection(),
    'Appointment list': () => const AppointmentsPage(),
    'Calendar': () => const CalendarPage(),
    'My contacts': () => const CustomersPage(),
    'CSV import': () => const CustomerCsvPage(),
    'Appearance': () => const AppearancePage(),
    'Links': () => const MyLinksPage(),
    'Themes': () => const ThemesPage(),
    'Profile': () => const ProfilePage(),
    'Working hours': () => const WorkingPreferencesPage(),
    'Analytics': () => const AnalyticsPage(),
    'AI profile': () => const AiProfilePage(),
    'Support': () => const SupportPage(),
    'Announcements': () => const AnnouncementsPage(),
    'Blog': () => const BlogPage(),
    'Blog reader': () => const BlogWebViewPage(
        url: 'https://liik.net/blog/test', title: 'Article'),
    'Orders': () => const OrdersPage(),
    'SMS templates': () => const SmsTemplatesPage(),
    'Premium': () => PremiumPage(
        service: BillingService(
            platform: 'unsupported',
            request: (path, body) async => path == 'products'
                ? {'products': [], 'purchasing_enabled': false}
                : {'plan': 'free', 'rights': {}, 'usage': {}})),
  };
  for (final locale in [defaultLiikLocale, const Locale('ar')]) {
    for (final entry in pages.entries) {
      for (final scale in [1.0, 1.8]) {
        testWidgets(
            '${entry.key} has one persistent navigation bar in $locale at $scale',
            (tester) async {
          tester.view.physicalSize = const Size(320, 568);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await http.runWithClient(() async {
            await tester.pumpWidget(
                screenApp(entry.value(), scale: scale, locale: locale));
            await tester.pumpAndSettle();
            expect(find.byType(NavigationBar), findsOneWidget);
            expect(find.byType(NavigationDestination), findsNWidgets(3));
            expect(
                Directionality.of(tester.element(find.byType(NavigationBar))),
                locale.languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr);
            expect(tester.takeException(), isNull);
            expect(find.widgetWithIcon(IconButton, Icons.home_outlined),
                findsNothing);
            expect(find.widgetWithIcon(IconButton, Icons.home_rounded),
                findsNothing);
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.pumpAndSettle();
          }, () => billingMockClient(screenResponse));
        });
      }
    }
  }

  testWidgets(
      'Bottom navigation returns to the existing tab shell and retains dashboard state',
      (tester) async {
    await http.runWithClient(() async {
      await tester.pumpWidget(screenApp(const MainTabsPage()));
      await tester.pumpAndSettle();
      final original = tester.state(find.byType(DashboardPage));
      final context = tester.element(find.byType(DashboardPage));
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const SupportPage()));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
      final nav = find.byType(MainNavBar);
      final loc = AppLocalizations.of(tester.element(nav));
      await tester.tap(
          find.descendant(of: nav, matching: find.text(loc.appointmentsTitle)));
      await tester.pumpAndSettle();
      expect(find.byType(MainTabsPage), findsOneWidget);
      expect(find.byType(SupportPage), findsNothing);
      expect(find.byType(NavigationBar), findsOneWidget);
      await tester.tap(find.descendant(
          of: find.byType(MainNavBar), matching: find.text(loc.dashboardHome)));
      await tester.pumpAndSettle();
      expect(identical(tester.state(find.byType(DashboardPage)), original),
          isTrue);
    }, () => billingMockClient(screenResponse));
  });

  testWidgets('Announcement detail retains navigation with large text',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await http.runWithClient(() async {
      await tester.pumpWidget(screenApp(const AnnouncementsPage(), scale: 1.8));
      await tester.pumpAndSettle();
      await tester.tap(find.text('A new Liik update'));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => billingMockClient((request) {
              if (request.url.path == '/api/announcements') {
                return json([
                  {
                    'id': 1,
                    'title': 'A new Liik update',
                    'body': '<p>More details.</p>',
                    'type': 'info',
                    'is_read': false,
                    'created_at': '2026-12-24T12:00:00Z'
                  }
                ]);
              }
              return json({});
            }));
  });

  testWidgets('Nested save bar stays above the single navigation bar',
      (tester) async {
    await tester.pumpWidget(screenApp(const StudioScaffold(
      body: StudioScaffold(
          body: Text('Nested page'), bottomNavigationBar: Text('Save changes')),
    )));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(tester.getTopLeft(find.text('Save changes')).dy,
        lessThan(tester.getTopLeft(find.byType(NavigationBar)).dy));
  });

  testWidgets('Protected in-flight operations cannot be bypassed by a tab tap',
      (tester) async {
    await tester.pumpWidget(screenApp(const PopScope(
        canPop: false,
        child: StudioScaffold(body: Text('Import in progress')))));
    final nav = find.byType(MainNavBar);
    final loc = AppLocalizations.of(tester.element(nav));
    await tester
        .tap(find.descendant(of: nav, matching: find.text(loc.dashboardHome)));
    await tester.pumpAndSettle();
    expect(find.text('Import in progress'), findsOneWidget);
    expect(find.byType(MainTabsPage), findsNothing);
  });
}

class _NavigationTestWebView extends ThemeTestWebView {
  @override
  PlatformWebViewController createPlatformWebViewController(
          PlatformWebViewControllerCreationParams params) =>
      _NavigationTestController(params);
  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
          PlatformNavigationDelegateCreationParams params) =>
      _NavigationTestDelegate(params);
}

class _NavigationTestDelegate extends ThemeTestDelegate {
  _NavigationTestDelegate(super.params);
  @override
  Future<void> setOnProgress(ProgressCallback callback) async {}
}

class _NavigationTestController extends ThemeTestController {
  _NavigationTestController(super.params);
  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {
    delegate?.finished?.call(baseUrl ?? 'about:blank');
  }
}
