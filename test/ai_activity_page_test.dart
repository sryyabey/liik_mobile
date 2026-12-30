import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_activity_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final approve in [true, false]) {
    testWidgets(
        'owner reviews and confirms ${approve ? 'approval' : 'rejection'}',
        (tester) async {
      SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var status = 'pending';
      var submissions = 0;
      const digest = 'test-review-digest';
      await http.runWithClient(() async {
        await tester.pumpWidget(const MaterialApp(
          locale: Locale('en', 'US'),
          supportedLocales: liikLocales,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate
          ],
          home: AiActivityPage(),
        ));
        await tester.pumpAndSettle();
        await tester.tap(find.text('customer.create'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Jamie Example'), findsOneWidget);
        final label = approve ? 'Approve' : 'Reject';
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(submissions, 0);
        expect(find.text('$label change?'), findsOneWidget);
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
        expect(submissions, 1);
        expect(find.text(approve ? 'applied' : 'cancelled'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
          () => MockClient((request) async {
                if (request.url.path == '/api/ai-activity') {
                  return http.Response(
                      jsonEncode({
                        'data': {
                          'changes': [
                            {
                              'id': 'change-id',
                              'operation': 'customer.create',
                              'status': status
                            }
                          ],
                          'connections': []
                        }
                      }),
                      200);
                }
                if (request.url.path == '/api/ai-activity/change-id' &&
                    request.method == 'GET') {
                  return http.Response(
                      jsonEncode({
                        'data': {
                          'id': 'change-id',
                          'operation': 'customer.create',
                          'status': status,
                          'before': {},
                          'after': {'name': 'Jamie Example'},
                          'review_digest': digest,
                          'expires_at': '2099-01-01T12:00:00Z'
                        }
                      }),
                      200);
                }
                if (request.url.path ==
                        '/api/ai-activity/change-id/${approve ? 'approve' : 'reject'}' &&
                    request.method == 'POST') {
                  expect(jsonDecode(request.body),
                      {'confirmed': true, 'review_digest': digest});
                  submissions++;
                  status = approve ? 'applied' : 'cancelled';
                  return http.Response(
                      jsonEncode({
                        'data': {'status': status}
                      }),
                      200);
                }
                return http.Response('{}', 404);
              }));
    });
  }
}
