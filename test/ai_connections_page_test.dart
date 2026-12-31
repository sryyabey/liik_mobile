import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_connections_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('owner reviews and removes permission, then disconnects',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    tester.view.physicalSize = const Size(900, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var permissions = ['profile', 'seo'];
    var status = 'active';
    var writes = 0;
    Map<String, dynamic> item() => {
          'id': 'connection',
          'name': 'My assistant',
          'authentication_type': 'oauth',
          'status': status,
          'permissions': permissions,
          'permission_version': 'v1',
          'can_edit_permissions': true,
          'management_enabled': true,
          'expires_at': '2099-01-01T12:00:00Z',
          'last_used_at': null,
          'pending_count': 2
        };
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
          home: AiConnectionsPage()));
      await tester.pumpAndSettle();
      expect(find.text('My assistant'), findsOneWidget);
      expect(find.text('https://liik.net/mcp/liik'), findsOneWidget);
      await tester.tap(find.text('My assistant'));
      await tester.pumpAndSettle();
      expect(find.text('Pending proposals: 2'), findsOneWidget);
      await tester.tap(find.text('Profile changes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(writes, 0);
      expect(find.text('Remove permissions?'), findsOneWidget);
      await tester.tap(find.text('Remove').last);
      await tester.pumpAndSettle();
      expect(writes, 1);
      expect(find.text('Profile changes'), findsNothing);
      await tester.ensureVisible(find.text('Disconnect'));
      await tester.tap(find.text('Disconnect'));
      await tester.pumpAndSettle();
      expect(find.text('Disconnect assistant?'), findsOneWidget);
      await tester.tap(find.text('Disconnect').last);
      await tester.pumpAndSettle();
      expect(writes, 2);
      expect(find.text('Disconnected'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('My assistant'), findsNothing);
      expect(find.text('No active connections.'), findsOneWidget);
      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();
      expect(find.text('My assistant'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async {
              if (request.method == 'GET' &&
                  request.url.path == '/api/ai-connections') {
                return http.Response(
                    jsonEncode({
                      'data': {
                        'enabled': true,
                        'oauth_enabled': true,
                        'endpoint': 'https://liik.net/mcp/liik',
                        'platforms': {},
                        'connections':
                            request.url.queryParameters['status'] == 'archive'
                                ? (status == 'revoked' ? [item()] : [])
                                : (status == 'active' ? [item()] : []),
                        'current_page': 1,
                        'last_page': 1
                      }
                    }),
                    200);
              }
              if (request.method == 'GET' &&
                  request.url.path == '/api/ai-connections/connection')
                return http.Response(jsonEncode({'data': item()}), 200);
              if (request.method == 'PUT' &&
                  request.url.path.endsWith('/permissions')) {
                expect(jsonDecode(request.body), {
                  'confirmed': true,
                  'permissions': ['seo'],
                  'version': 'v1'
                });
                writes++;
                permissions = ['seo'];
                return http.Response(jsonEncode({'data': item()}), 200);
              }
              if (request.method == 'POST' &&
                  request.url.path.endsWith('/revoke')) {
                expect(jsonDecode(request.body), {'confirmed': true});
                writes++;
                status = 'revoked';
                return http.Response(jsonEncode({'data': item()}), 200);
              }
              return http.Response('{}', 404);
            }));
  });

  testWidgets('Gemini guide explains web setup and availability',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    tester.view.physicalSize = const Size(900, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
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
          home: AiConnectionsPage()));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Gemini'));
      await tester.tap(find.text('Gemini'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Settings → Connected Apps'), findsOneWidget);
      expect(find.textContaining('aged 18+ in the US'), findsOneWidget);
      expect(find.textContaining('not yet been verified end to end'),
          findsOneWidget);
      expect(find.text('Google setup guide'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async => http.Response(
            jsonEncode({
              'data': {
                'enabled': true,
                'oauth_enabled': true,
                'endpoint': 'https://liik.net/mcp/liik',
                'platforms': {},
                'connections': [],
                'current_page': 1,
                'last_page': 1
              }
            }),
            200)));
  });

  testWidgets('shows empty and disabled connection state', (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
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
          home: AiConnectionsPage()));
      await tester.pumpAndSettle();
      expect(find.text('AI connections are currently unavailable.'),
          findsOneWidget);
      expect(find.text('Account connection is currently unavailable.'),
          findsOneWidget);
      expect(find.text('Copy URL'), findsNothing);
    },
        () => MockClient((request) async => http.Response(
            jsonEncode({
              'data': {
                'enabled': false,
                'oauth_enabled': false,
                'endpoint': null,
                'platforms': {},
                'connections': [],
                'current_page': 1,
                'last_page': 1
              }
            }),
            200)));
  });

  testWidgets('connection overview supports Arabic and large text',
      (tester) async {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await http.runWithClient(() async {
      await tester.pumpWidget(MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: liikLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate
          ],
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.8)),
              child: child!),
          home: const AiConnectionsPage()));
      await tester.pumpAndSettle();
      expect(find.text('اتصالات الذكاء الاصطناعي'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((request) async => http.Response(
            jsonEncode({
              'data': {
                'enabled': true,
                'oauth_enabled': true,
                'endpoint': 'https://liik.net/mcp/liik',
                'platforms': {},
                'connections': [
                  {
                    'id': 'id',
                    'name': 'Assistant',
                    'authentication_type': 'oauth',
                    'status': 'active',
                    'last_used_at': null
                  }
                ],
                'current_page': 1,
                'last_page': 1
              }
            }),
            200)));
  });
}
