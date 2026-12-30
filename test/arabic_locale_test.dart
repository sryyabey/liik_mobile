import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:liik_mobile/app_locale.dart';
import 'package:liik_mobile/main.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/utils/locale_text.dart';
import 'package:liik_mobile/utils/appointment_date_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
      'Arabic catalog covers every message and preserves interpolation variables',
      () {
    final source = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
        as Map<String, dynamic>;
    final arabic = jsonDecode(File('lib/l10n/app_ar.arb').readAsStringSync())
        as Map<String, dynamic>;
    final keys = source.keys.where((key) => !key.startsWith('@')).toSet();
    expect(arabic.keys.where((key) => !key.startsWith('@')).toSet(), keys);
    final variables = RegExp(r'\{([a-zA-Z][a-zA-Z0-9_]*)(?:\}|,)');
    final technical = {
      'profileUsernamePlaceholder',
      'loginEmailHint',
      'aiProfileFieldExperienceHint'
    };
    for (final key in keys) {
      final value = arabic[key] as String;
      expect(value.trim(), isNotEmpty, reason: key);
      expect(variables.allMatches(value).map((m) => m[1]).toSet(),
          variables.allMatches(source[key] as String).map((m) => m[1]).toSet(),
          reason: key);
      if (!technical.contains(key))
        expect(value, matches(RegExp(r'[\u0600-\u06ff]')), reason: key);
    }
  });

  test('Arabic regional tags resolve to the common Arabic catalog', () {
    for (final tag in ['ar', 'ar-SA', 'ar_AE', 'ar-EG', 'ar-KW']) {
      expect(parseLiikLocale(tag), const Locale('ar'));
    }
    expect(liikLocaleLabel(const Locale('ar')), 'العربية');
    expect(liikAlphabetFor(const Locale('ar')),
        containsAll(['أ', 'ب', 'م', 'ي', 'A']));
  });

  test('Arabic plural rules distinguish zero, one, two, few and many', () {
    final loc = lookupAppLocalizations(const Locale('ar'));
    expect(loc.contactsCount(0), 'لا يوجد عملاء');
    expect(loc.contactsCount(1), 'عميل واحد');
    expect(loc.contactsCount(2), 'عميلان');
    expect(loc.contactsCount(3), contains('عملاء'));
    expect(loc.contactsCount(11), contains('عميلًا'));
    expect(loc.announcementHoursAgo(2), 'قبل ساعتين');
    expect(loc.analyticsDays(7), contains('أيام'));
  });

  test('Arabic numeric input preserves ASCII API date and phone formats', () {
    expect(asciiDigits('+٩٦٦ ٥٠ ١٢٣ ٤٥٦٧'), '+966 50 123 4567');
    expect(asciiDigits('۰۱۲۳۴۵۶۷۸۹'), '0123456789');
    expect(asciiDigits('موعد ١٢'), 'موعد 12');
    expect(AppointmentDateUtils.normalizeDateToApi('٢٥-١٢-٢٠٢٦'), '2026-12-25');
    expect(AppointmentDateUtils.normalizeDateToApi('٢٠٢٦-١٢-٢٥'), '2026-12-25');
    const formatter = LocaleDigitsFormatter();
    final formatted = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
            text: '٣٠', selection: TextSelection.collapsed(offset: 2)));
    expect(formatted.text, '30');
    expect(formatted.selection.baseOffset, 2);
  });

  testWidgets(
      'Saved Arabic is restored by the app and language changes persist',
      (tester) async {
    SharedPreferences.setMockInitialValues({'preferred_locale': 'ar-SA'});
    await tester.pumpWidget(const LiikApp());
    await tester.pumpAndSettle();
    final state = tester.state<LiikAppState>(find.byType(LiikApp));
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.locale, const Locale('ar'));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('preferred_locale'), 'ar');
    state.setLocale(const Locale('en', 'US'));
    await tester.pumpAndSettle();
    expect(prefs.getString('preferred_locale'), 'en-US');
    state.setLocale(const Locale('ar'));
    await tester.pumpAndSettle();
    expect(prefs.getString('preferred_locale'), 'ar');
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(LiikLanguagePicker).first);
    expect(Directionality.of(context), TextDirection.rtl);
  });
}
