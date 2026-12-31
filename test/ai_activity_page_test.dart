import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_activity_page.dart';
import 'package:liik_mobile/pages/ai_activity_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('review panel shows nested and unfamiliar fields',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: AiDataPanel(title: 'Proposed', data: {
            'appointments': [
              {'date': '2027-01-06', 'duration_minutes': 20}
            ],
            'sms_notification': false,
            'custom_note': 'Keep this visible',
          }),
        ),
      ),
    ));
    expect(find.text('Date'), findsOneWidget);
    expect(find.text('2027-01-06'), findsOneWidget);
    expect(find.text('Duration (minutes)'), findsOneWidget);
    expect(find.text('No'), findsOneWidget);
    expect(find.text('Custom note'), findsOneWidget);
    expect(find.text('Keep this visible'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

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
        await tester.tap(find.text('New customer'));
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
        expect(find.text(approve ? 'Applied' : 'Rejected'), findsOneWidget);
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

  testWidgets('notification opens the referenced change detail',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    const id = '00000000-0000-4000-8000-000000000000';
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
        home: AiActivityPage(initialChangeId: id),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Change details'), findsOneWidget);
      expect(find.textContaining('Jamie Example'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async {
              if (request.url.path == '/api/ai-activity/$id') {
                return http.Response(
                    jsonEncode({
                      'data': {
                        'id': id,
                        'operation': 'customer.create',
                        'status': 'pending',
                        'before': {},
                        'after': {'name': 'Jamie Example'},
                        'review_digest': 'digest',
                        'expires_at': '2099-01-01T12:00:00Z'
                      }
                    }),
                    200);
              }
              if (request.url.path == '/api/ai-activity') {
                return http.Response(
                    jsonEncode({
                      'data': {'changes': [], 'connections': []}
                    }),
                    200);
              }
              return http.Response('{}', 404);
            }));
  });

  testWidgets('batch notification opens grouped review', (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    const id = '00000000-0000-4000-8000-000000000000';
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
        home: AiActivityPage(initialBatchId: id),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Review changes'), findsOneWidget);
      expect(find.text('Batch Customer'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async {
              if (request.url.path == '/api/ai-activity/batches/$id') {
                return http.Response(
                    jsonEncode({
                      'data': {
                        'id': id,
                        'changes': [
                          {
                            'id': 'one',
                            'operation': 'customer.create',
                            'status': 'pending',
                            'before': {},
                            'after': {'name': 'Batch Customer'},
                            'review_digest': 'digest',
                            'expires_at': '2099-01-01T12:00:00Z'
                          }
                        ]
                      }
                    }),
                    200);
              }
              if (request.url.path == '/api/ai-activity')
                return http.Response(
                    jsonEncode({
                      'data': {'changes': [], 'connections': []}
                    }),
                    200);
              return http.Response('{}', 404);
            }));
  });
}
