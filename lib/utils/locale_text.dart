import 'package:flutter/services.dart';

/// Normalize Arabic-Indic input at numeric boundaries; keep machine payloads
/// independent of the display language and never rewrite free-form text.
String asciiDigits(String value) =>
    value.replaceAllMapped(RegExp('[٠-٩۰-۹]'), (match) {
      final code = match[0]!.codeUnitAt(0);
      return String.fromCharCode(
          48 + code - (code >= 0x06f0 ? 0x06f0 : 0x0660));
    });

class LocaleDigitsFormatter extends TextInputFormatter {
  const LocaleDigitsFormatter();
  @override
  TextEditingValue formatEditUpdate(
          TextEditingValue oldValue, TextEditingValue newValue) =>
      newValue.copyWith(text: asciiDigits(newValue.text));
}
