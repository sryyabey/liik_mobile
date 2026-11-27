import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_profile_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final complete in [true, false]) {
    testWidgets('AI generation fills every editor or preserves existing content: $complete',
        (tester) async {
      SharedPreferences.setMockInitialValues({'bearer_token': 'test'});
      tester.view.physicalSize = const Size(1000, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final generated = {
        'description': 'I help small businesses improve their daily operations.',
        'footer': 'An operations consultant for small businesses.',
        'seo_title': 'Operations consulting',
        'seo_description': 'Practical operations support for small businesses.',
        'seo_keywords': 'operations, consulting, planning, processes, business',
      };
      Map<String, dynamic>? saved;
      var generations = 0;
      await http.runWithClient(() async {
        await tester.pumpWidget(MaterialApp(
          locale: const Locale('en', 'US'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
          home: const AiProfilePage(),
        ));
        await tester.pumpAndSettle();
        final loc = AppLocalizations.of(tester.element(find.byType(AiProfilePage)));
        Finder field(String label) => find.byWidgetPredicate(
            (w) => w is TextField && w.decoration?.labelText == label);
        final profession = find.byType(DropdownButton<String>).first;
        await tester.ensureVisible(profession);
        await tester.tap(profession);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Consultant').last);
        await tester.pumpAndSettle();
        await tester.enterText(field(loc.aiProfileFieldExpertise), 'Operations');
        await tester.enterText(field(loc.aiProfileFieldAudience), 'Small businesses');
        final generate = find.widgetWithText(FilledButton, loc.aiProfileGenerateButton);
        await tester.ensureVisible(generate);
        await tester.tap(generate);
        await tester.pumpAndSettle();
        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();
        expect(generations, 1);
        final labels = {
          'description': loc.aiProfileFieldBio, 'footer': loc.aiProfileFieldFooter,
          'seo_title': loc.aiProfileFieldSeoTitle, 'seo_description': loc.aiProfileFieldSeoDesc,
          'seo_keywords': loc.aiProfileFieldSeoKeywords,
        };
        for (final entry in labels.entries) {
          expect(tester.widget<TextField>(field(entry.value)).controller!.text,
              complete ? generated[entry.key] : 'Existing ${entry.key} content for review.');
        }
        // Let the incomplete-response snackbar leave the fixed save bar unobstructed.
        if (!complete) {
          await tester.pump(const Duration(seconds: 4));
          await tester.pumpAndSettle();
        }
        final save = find.widgetWithText(ElevatedButton, loc.aiProfileSave);
        await tester.ensureVisible(save);
        await tester.tap(save);
        await tester.pumpAndSettle();
        for (final key in generated.keys) {
          expect(saved![key], complete ? generated[key] : 'Existing $key content for review.');
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }, () => MockClient((request) async {
        dynamic data = {};
        if (request.url.path == '/api/ai-profile') {
          data = {
            'profile': {'description': 'Existing description content for review.', 'footer': 'Existing footer content for review.'},
            'seo': {'title': 'Existing seo_title content for review.', 'description': 'Existing seo_description content for review.', 'keywords': 'Existing seo_keywords content for review.'},
            'professions': ['Consultant'], 'themes': [], 'existing_links': {},
            'remaining_generations': 5, 'daily_generation_limit': 5,
          };
        } else if (request.url.path.endsWith('/generate')) {
          generations++;
          data = complete ? {...generated, 'remaining_generations': 4} : {'description': generated['description']};
        } else if (request.url.path.endsWith('/save')) {
          saved = jsonDecode(request.body);
        }
        return http.Response(jsonEncode({'data': data}), 200,
            headers: {'content-type': 'application/json; charset=utf-8'});
      }));
    });
  }
}
