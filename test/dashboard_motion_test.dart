import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/widgets/dashboard_motion.dart';
import 'dart:convert';
import 'dashboard_page_test.dart' show dashboardApp, dashboardFixture;

void main() {
  testWidgets(
      'Traffic stops for reduced motion, hidden tabs and background lifecycle',
      (tester) async {
    Widget app({bool active = true, bool reduced = false}) => MaterialApp(
        home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: TickerMode(
                enabled: active,
                child: const SizedBox(
                    width: 320, height: 120, child: DashboardDataFlow()))));
    await tester.pumpWidget(app());
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(app(active: false));
    await tester.pumpAndSettle();
    expect(tester.binding.transientCallbackCount, 0);
    await tester.pumpWidget(app());
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pumpAndSettle();
    expect(tester.binding.transientCallbackCount, 0);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(app(reduced: true));
    await tester.pumpAndSettle();
    expect(tester.binding.transientCallbackCount, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Counters animate once and keep final values after refresh',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    await http.runWithClient(() async {
      await tester
          .pumpWidget(dashboardApp(defaultLiikLocale, reducedMotion: false));
      await tester.pump();
      await tester.pump();
      expect(find.text('248'), findsNothing);
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('248'), findsOneWidget);
      final refresh =
          tester.widget<RefreshIndicator>(find.byType(RefreshIndicator));
      final pending = refresh.onRefresh();
      await tester.pump();
      await tester.pump();
      await pending;
      await tester.pump();
      expect(find.text('248'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async => http.Response(
            jsonEncode({
              'data':
                  request.url.path == '/api/dashboard' ? dashboardFixture() : []
            }),
            200)));
  });

  testWidgets('Press feedback preserves activation and respects reduced motion',
      (tester) async {
    var taps = 0;
    Widget app(bool reduced) => MaterialApp(
        home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: Scaffold(
                body: DashboardPress(
                    child: InkWell(
                        onTap: () => taps++,
                        child: const SizedBox(width: 100, height: 100))))));
    await tester.pumpWidget(app(false));
    final card = find.byType(DashboardPress);
    final pointer = await tester.startGesture(tester.getCenter(card));
    await tester.pump(const Duration(milliseconds: 130));
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, .98);
    await pointer.up();
    await tester.pumpAndSettle();
    expect(taps, 1);
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
    await tester.pumpWidget(app(true));
    final reducedPointer = await tester.startGesture(tester.getCenter(card));
    await tester.pump();
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
    await reducedPointer.cancel();
    await tester.pumpAndSettle();
  });
}
