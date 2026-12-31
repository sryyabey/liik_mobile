import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_batch_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reviews and confirms only selected proposals', (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    tester.view.physicalSize = const Size(900, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var status = 'pending';
    var submissions = 0;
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
        home: AiBatchPage(id: 'batch'),
      ));
      await tester.pumpAndSettle();
      expect(find.text('First Customer'), findsOneWidget);
      expect(find.text('Second Customer'), findsOneWidget);
      await tester.tap(find.text('Select this change').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Approve selected (1)'));
      await tester.tap(find.text('Approve selected (1)'));
      await tester.pumpAndSettle();
      expect(submissions, 0);
      expect(find.text('1 selected:'), findsOneWidget);
      await tester.tap(find.text('Approve').last);
      await tester.pumpAndSettle();
      expect(submissions, 1);
      expect(find.text('Applied'), findsOneWidget);
      expect(find.text('Awaiting review'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async {
              if (request.method == 'GET' &&
                  request.url.path == '/api/ai-activity/batches/batch') {
                return http.Response(
                    jsonEncode({
                      'data': {
                        'changes': [
                          {
                            'id': 'one',
                            'operation': 'customer.create',
                            'status': status,
                            'before': {},
                            'after': {'name': 'First Customer'},
                            'review_digest': 'digest-one',
                            'expires_at': '2099-01-01T12:00:00Z'
                          },
                          {
                            'id': 'two',
                            'operation': 'customer.create',
                            'status': 'pending',
                            'before': {},
                            'after': {'name': 'Second Customer'},
                            'review_digest': 'digest-two',
                            'expires_at': '2099-01-01T12:00:00Z'
                          },
                        ]
                      }
                    }),
                    200);
              }
              if (request.method == 'POST' &&
                  request.url.path ==
                      '/api/ai-activity/batches/batch/approve') {
                expect(jsonDecode(request.body), {
                  'confirmed': true,
                  'changes': [
                    {'id': 'one', 'review_digest': 'digest-one'}
                  ]
                });
                submissions++;
                status = 'applied';
                return http.Response(
                    jsonEncode({
                      'data': {
                        'results': [
                          {'id': 'one', 'status': 'applied'}
                        ]
                      }
                    }),
                    200);
              }
              return http.Response('{}', 404);
            }));
  });
}
