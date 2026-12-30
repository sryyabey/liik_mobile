import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/profile.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_timezone_test.dart' show profileApp, profileResponse;

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'bearer_token': 'test-token'});
  });

  for (final locale in [defaultLiikLocale, const Locale('ar')]) {
    testWidgets('Profile tracks edits and protects refresh in $locale',
        (tester) async {
      await http.runWithClient(() async {
        await tester.pumpWidget(profileApp(locale));
        await tester.pumpAndSettle();
        final loc =
            AppLocalizations.of(tester.element(find.byType(ProfilePage)));
        final save = find.widgetWithText(ElevatedButton, loc.save);
        expect(tester.widget<ElevatedButton>(save).onPressed, isNull);
        final name = find.byWidgetPredicate((w) =>
            w is TextField && w.decoration?.labelText == loc.profileFieldName);
        await tester.ensureVisible(name);
        await tester.enterText(name, 'Updated name');
        await tester.pump();
        expect(tester.widget<ElevatedButton>(save).onPressed, isNotNull);
        expect(find.text(loc.profileUnsaved), findsOneWidget);
        final refresh =
            tester.widget<RefreshIndicator>(find.byType(RefreshIndicator));
        final pendingRefresh = refresh.onRefresh();
        await tester.pumpAndSettle();
        await tester.tap(find.text(loc.customersCancel));
        await tester.pumpAndSettle();
        await pendingRefresh;
        expect(tester.widget<TextField>(name).controller!.text, 'Updated name');
        await tester.enterText(name, 'Alex');
        await tester.pump();
        expect(tester.widget<ElevatedButton>(save).onPressed, isNull);
        expect(find.text(loc.profileUpToDate), findsOneWidget);
        expect(tester.takeException(), isNull);
      }, () => MockClient((_) async => profileResponse('UTC')));
    });
  }

  testWidgets('Copy link uses saved username while edits remain a draft',
      (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData')
        copied = (call.arguments as Map)['text'] as String;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    await http.runWithClient(() async {
      await tester.pumpWidget(profileApp(defaultLiikLocale));
      await tester.pumpAndSettle();
      final loc = AppLocalizations.of(tester.element(find.byType(ProfilePage)));
      final username = find.byWidgetPredicate((w) =>
          w is TextField &&
          w.decoration?.labelText == loc.profileFieldUsername);
      await tester.ensureVisible(username);
      await tester.enterText(username, 'draft');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      final copy = find.widgetWithText(TextButton, 'liik.net/alex');
      await tester.ensureVisible(copy);
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(copied, 'https://liik.net/alex');
    }, () => MockClient((_) async => profileResponse('UTC')));
  });

  testWidgets('Load failure offers retry without an empty editable form',
      (tester) async {
    var requests = 0;
    await http.runWithClient(() async {
      await tester.pumpWidget(profileApp(defaultLiikLocale));
      await tester.pumpAndSettle();
      final loc = AppLocalizations.of(tester.element(find.byType(ProfilePage)));
      expect(find.byType(TextField), findsNothing);
      expect(find.widgetWithText(ElevatedButton, loc.save), findsNothing);
      await tester.tap(find.text(loc.customersRetry));
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsWidgets);
      expect(tester.takeException(), isNull);
    },
        () => MockClient((_) async => ++requests == 1
            ? http.Response('{}', 500)
            : profileResponse('UTC')));
  });
}
