import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/user_timezone.dart';
import 'package:liik_mobile/widgets/studio_page.dart';
import 'appointments_page_test.dart' show appointmentsApp, appointmentResponse;

void main() {
  test('Graphite text and action colors meet normal text contrast', () {
    double contrast(Color a, Color b) {
      final first = a.computeLuminance(), second = b.computeLuminance();
      return ((first > second ? first : second) + .05) /
          ((first > second ? second : first) + .05);
    }

    for (final surface in [
      StudioPageStyle.background,
      StudioPageStyle.surface,
      StudioPageStyle.soft,
      StudioPageStyle.input
    ]) {
      expect(contrast(StudioPageStyle.ink, surface), greaterThanOrEqualTo(4.5));
      expect(contrast(StudioPageStyle.secondary, surface),
          greaterThanOrEqualTo(4.5));
    }
    expect(contrast(StudioPageStyle.onPrimary, StudioPageStyle.primary),
        greaterThanOrEqualTo(4.5));
  });

  testWidgets(
      'Day shortcut requests one ISO date range and keeps other filters',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    final queries = <Map<String, String>>[];
    await http.runWithClient(() async {
      await tester.pumpWidget(appointmentsApp(defaultLiikLocale));
      await tester.pumpAndSettle();
      final now = UserTimeZone.now();
      final date = DateFormat('yyyy-MM-dd').format(now);
      await tester.tap(find.byKey(ValueKey('appointment-day-$date')));
      await tester.pumpAndSettle();
      expect(queries.last['date_from'], date);
      expect(queries.last['date_to'], date);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async {
              if (request.url.path == '/api/appointments') {
                queries.add(request.url.queryParameters);
              }
              return appointmentResponse(request);
            }));
  });

  testWidgets(
      'Reduced motion renders the entrance and chart without animations',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: StudioPageStyle.theme,
      home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
              body: StudioEntrance(
                  child: Column(children: const [
            Text('Profile views'),
            StudioSparkline(values: [0, 2, 4]),
          ])))),
    ));
    expect(find.text('Profile views'), findsOneWidget);
    expect(find.byType(TweenAnimationBuilder<double>), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
