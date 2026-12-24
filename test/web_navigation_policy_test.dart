import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/blog_page.dart';
import 'package:liik_mobile/web_navigation_policy.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

import 'themes_page_test.dart' show ThemeTestWebView, ThemeTestDelegate;

class _BlogTestWebView extends ThemeTestWebView {
  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
          PlatformNavigationDelegateCreationParams params) =>
      _BlogTestDelegate(params);
}

class _BlogTestDelegate extends ThemeTestDelegate {
  _BlogTestDelegate(super.params);

  @override
  Future<void> setOnProgress(ProgressCallback callback) async {}
}

void main() {
  test('only the exact Liik HTTPS origin is allowed', () {
    for (final url in [
      'https://liik.net',
      'https://liik.net/blog/example?lang=en#details',
      'https://liik.net/@someone',
      'https://liik.net:443/privacy',
    ]) {
      expect(isAllowedLiikWebUrl(url), isTrue, reason: url);
    }
    for (final url in [
      'https://example.com',
      'https://liik.net.example.com',
      'https://example.com/liik.net',
      'https://liik.net@example.com',
      'https://example.com@liik.net',
      'https://www.liik.net',
      'http://liik.net',
      'https://liik.net:8443',
      '//liik.net/blog',
      'javascript:alert(1)',
      'data:text/html,hello',
      'file:///private/example',
      'intent://example.com',
      'mailto:info@sryya.dev',
      'about:blank',
      'https://[invalid',
      '',
    ]) {
      expect(isAllowedLiikWebUrl(url), isFalse, reason: url);
      for (final mainFrame in [true, false]) {
        expect(
          liikNavigationDecision(
              NavigationRequest(url: url, isMainFrame: mainFrame)),
          NavigationDecision.prevent,
          reason: '$url main frame: $mainFrame',
        );
      }
    }
  });

  test('inline announcements allow only their blank document and Liik links',
      () {
    for (final url in ['about:blank', 'https://liik.net/blog']) {
      expect(
          announcementNavigationDecision(
              NavigationRequest(url: url, isMainFrame: true)),
          NavigationDecision.navigate);
    }
    for (final url in [
      'about:srcdoc',
      'data:text/html,hello',
      'https://example.com'
    ]) {
      expect(
          announcementNavigationDecision(
              NavigationRequest(url: url, isMainFrame: true)),
          NavigationDecision.prevent);
    }
  });

  for (final allowed in [true, false]) {
    testWidgets(
        'blog validates initial URL and subsequent navigation: $allowed',
        (tester) async {
      final previous = WebViewPlatform.instance;
      final web = _BlogTestWebView();
      WebViewPlatform.instance = web;
      addTearDown(() {
        if (previous != null) WebViewPlatform.instance = previous;
      });
      final url =
          allowed ? 'https://liik.net/blog/example' : 'https://example.com';
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: BlogWebViewPage(url: url, title: 'Example'),
      ));
      await tester.pumpAndSettle();
      final controller = web.controllers.single;
      expect(controller.requested, allowed ? Uri.parse(url) : isNull);
      for (final mainFrame in [true, false]) {
        expect(
            await controller.delegate!.navigation!(NavigationRequest(
                url: 'https://external.example/redirect',
                isMainFrame: mainFrame)),
            NavigationDecision.prevent);
      }
      expect(
          await controller.delegate!.navigation!(const NavigationRequest(
              url: 'https://liik.net/privacy', isMainFrame: true)),
          NavigationDecision.navigate);
      if (!allowed) {
        expect(find.text('Could not load articles.'), findsOneWidget);
      }
    });
  }
}
