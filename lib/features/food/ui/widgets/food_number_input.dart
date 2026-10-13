import 'package:flutter/services.dart';

import '../../../../core/pantry/widgets/pantry_batch_form_sheet.dart';

/// Lets digits (ASCII, Arabic-Indic, Persian) and decimal/grouping
/// separators through and folds Arabic-Indic digits to ASCII, so Arabic
/// keyboards can type quantities. `digitsOnly` silently dropped them.
class FoodNumberInputFormatter extends TextInputFormatter {
  const FoodNumberInputFormatter();

  static final _disallowed = RegExp('[^0-9.,٫٬]');
  static final _easternDigits = RegExp('[٠-٩۰-۹]');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final folded = newValue.text.replaceAllMapped(_easternDigits, (match) {
      final code = match[0]!.codeUnitAt(0);
      return String.fromCharCode(
        0x30 + code - (code >= 0x06F0 ? 0x06F0 : 0x0660),
      );
    });
    final cleaned = folded.replaceAll(_disallowed, '');
    if (cleaned == newValue.text) return newValue;
    final offset =
        (newValue.selection.baseOffset -
                (newValue.text.length - cleaned.length))
            .clamp(0, cleaned.length);
    return TextEditingValue(
      text: cleaned,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}

/// Parses a locale-formatted number (`1,5` in de, `١٫٥` in ar).
num? parseFoodNumber(String? raw, String locale) =>
    raw == null ? null : parsePantryNumber(raw, locale);

/// Parses a whole number. Returns null for blanks, garbage and fractions:
/// the food API stores the low-stock threshold as an integer.
int? parseFoodWholeNumber(String? raw, String locale) {
  final value = parseFoodNumber(raw, locale);
  if (value == null || value != value.truncate()) return null;
  return value.toInt();
}
