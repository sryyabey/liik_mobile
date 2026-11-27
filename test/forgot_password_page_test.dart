import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/forgot_password_page.dart';

Widget app(http.Client client,
        {Locale locale = const Locale('en', 'US'), String email = ''}) =>
    MaterialApp(
      locale: locale,
      supportedLocales: liikLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: ForgotPasswordPage(client: client, initialEmail: email),
    );

void main() {
  for (final locale in liikLocales) {
    testWidgets('Validates email and sends localized reset request for $locale',
        (tester) async {
      var requests = 0;
      final client = MockClient((request) async {
        requests++;
        expect(request.url.path, '/api/forgot-password');
        expect(request.method, 'POST');
        final body = jsonDecode(request.body);
        expect(body['email'], 'alex@example.com');
        expect(
            body['locale'],
            switch (locale.languageCode) {
              'pt' => 'pt-BR',
              'id' => 'id',
              _ => 'en'
            });
        expect(request.headers.containsKey('Authorization'), isFalse);
        return http.Response('{}', 200);
      });
      await tester.pumpWidget(app(client, locale: locale));
      final loc =
          AppLocalizations.of(tester.element(find.byType(ForgotPasswordPage)));
      await tester.tap(find.text(loc.forgotPasswordSend));
      await tester.pumpAndSettle();
      expect(find.text(loc.loginEmailValidation), findsOneWidget);
      expect(requests, 0);
      await tester.enterText(
          find.byType(TextFormField), '  alex@example.com  ');
      await tester.tap(find.text(loc.forgotPasswordSend));
      await tester.pumpAndSettle();
      expect(requests, 1);
      expect(find.text(loc.forgotPasswordSent), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Prevents duplicate sends and handles throttling with retry',
      (tester) async {
    final pending = Completer<http.Response>();
    var requests = 0;
    final client = MockClient((request) {
      requests++;
      return pending.future;
    });
    await tester.pumpWidget(app(client, email: 'alex@example.com'));
    final loc =
        AppLocalizations.of(tester.element(find.byType(ForgotPasswordPage)));
    await tester.tap(find.text(loc.forgotPasswordSend));
    await tester.pump();
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull);
    expect(requests, 1);
    pending.complete(http.Response('{}', 429));
    await tester.pumpAndSettle();
    expect(find.text(loc.forgotPasswordThrottled), findsOneWidget);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNotNull);
  });

  testWidgets('Network errors stay on form and show localized recovery',
      (tester) async {
    final client = MockClient((_) => throw http.ClientException('offline'));
    await tester.pumpWidget(app(client, email: 'alex@example.com'));
    final loc =
        AppLocalizations.of(tester.element(find.byType(ForgotPasswordPage)));
    await tester.tap(find.text(loc.forgotPasswordSend));
    await tester.pumpAndSettle();
    expect(find.text(loc.forgotPasswordError), findsOneWidget);
    expect(find.byType(TextFormField), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Layout supports narrow screens and large text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('pt', 'BR'),
      supportedLocales: liikLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.8)),
          child: child!),
      home: ForgotPasswordPage(
          client: MockClient((_) async => http.Response('{}', 200))),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
