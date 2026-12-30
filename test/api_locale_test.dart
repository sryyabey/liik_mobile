import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:liik_mobile/auth.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/login_page.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/blog_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues(
        {'bearer_token': 'access', 'refresh_token': 'refresh'});
    authSessionReady = true;
    setApiLocale(defaultLiikLocale);
  });
  tearDown(() => setApiLocale(defaultLiikLocale));

  test('Every supported market tag reaches all authenticated request methods',
      () async {
    final requests = <http.Request>[];
    await http.runWithClient(() async {
      for (final locale in liikLocales) {
        setApiLocale(locale);
        final uri = Uri.parse('https://liik.net/api/test');
        await authGet(uri);
        await authPost(uri, body: '{}');
        await authPut(uri, body: '{}');
        await authDelete(uri);
        expect(
            requests
                .sublist(requests.length - 4)
                .map((r) => r.headers['Accept-Language']),
            everyElement(locale.toLanguageTag()));
      }
    },
        () => MockClient((request) async {
              requests.add(request);
              expect(request.headers['Authorization'], 'Bearer access');
              return http.Response('{}', 200);
            }));
    expect(requests.length, liikLocales.length * 4);
  });

  test('Explicit per-screen language is respected without duplicate headers',
      () {
    setApiLocale(const Locale('id', 'ID'));
    final headers = withApiLanguage(
        {'accept-language': 'pt-BR', 'Authorization': 'Bearer test'});
    expect(headers['accept-language'], 'pt-BR');
    expect(
        headers.keys
            .where((key) => key.toLowerCase() == 'accept-language')
            .length,
        1);
    expect(headers['Authorization'], 'Bearer test');
  });

  test('Token refresh and retry use the language selected at dispatch time',
      () async {
    setApiLocale(const Locale('pt', 'BR'));
    var calls = 0;
    await http.runWithClient(() async {
      final response = await authGet(Uri.parse('https://liik.net/api/user'));
      expect(response.statusCode, 200);
    },
        () => MockClient((request) async {
              calls++;
              if (calls == 1) {
                expect(request.headers['Accept-Language'], 'pt-BR');
                setApiLocale(const Locale('id', 'ID'));
                return http.Response('{}', 401);
              }
              expect(request.headers['Accept-Language'], 'id-ID');
              if (request.url.path == '/api/refresh') {
                return http.Response(jsonEncode({'token': 'renewed'}), 200);
              }
              expect(request.headers['Authorization'], 'Bearer renewed');
              return http.Response('{}', 200);
            }));
    expect(calls, 3);
  });

  test('Multipart uploads receive the selected language and keep their body',
      () async {
    setApiLocale(const Locale('pt', 'BR'));
    await http.runWithClient(() async {
      await authMultipart((token) async {
        final request = http.MultipartRequest(
            'POST', Uri.parse('https://liik.net/api/user/profile'));
        request.headers['Authorization'] = 'Bearer $token';
        request.fields['name'] = 'Alex';
        return request;
      });
    },
        () => MockClient((request) async {
              expect(request.headers['Accept-Language'], 'pt-BR');
              expect(request.headers['Authorization'], 'Bearer access');
              expect(request.body, contains('Alex'));
              return http.Response('{}', 200);
            }));
  });

  test('Public blog requests receive the current language', () async {
    setApiLocale(const Locale('id', 'ID'));
    var calls = 0;
    await http.runWithClient(() async {
      await BlogApi.categories();
      await BlogApi.posts();
    },
        () => MockClient((request) async {
              calls++;
              expect(request.headers['Accept-Language'], 'id-ID');
              return http.Response('{"data":[],"meta":{}}', 200);
            }));
    expect(calls, 2);
  });

  testWidgets('Unauthenticated email sign-in also sends the selected language',
      (tester) async {
    setApiLocale(const Locale('pt', 'BR'));
    await http.runWithClient(() async {
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('pt', 'BR'),
        supportedLocales: liikLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: LoginPage(onLocaleChange: (_) {}),
      ));
      await tester.pumpAndSettle();
      await tester.enterText(
          find.byType(TextFormField).first, 'alex@example.com');
      await tester.enterText(find.byType(TextFormField).last, 'password');
      final loc = AppLocalizations.of(tester.element(find.byType(LoginPage)));
      await tester.ensureVisible(find.text(loc.loginButton));
      await tester.tap(find.text(loc.loginButton));
      await tester.pumpAndSettle();
      expect(find.text('Localized response'), findsWidgets);
    },
        () => MockClient((request) async {
              expect(request.url.path, '/api/login');
              expect(request.headers['Accept-Language'], 'pt-BR');
              return http.Response('{"message":"Localized response"}', 401);
            }));
  });
}
