import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// Shared money input/display helpers for the expenses module. Wire amounts
// are int64 minor units (see expensesMinorToMajor in expenses_models.dart).

/// Decimal symbol of the current locale ("." for en, "," for de).
String expensesDecimalSeparator(BuildContext context) =>
    NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).symbols.DECIMAL_SEP;

/// Formats a major-unit [amount] for the current locale. With a [currency]
/// code it uses the currency pattern (`$12.50`, `12,50 €`); otherwise a plain
/// two-decimal number.
String formatExpensesMoney(
  BuildContext context,
  double amount, {
  String? currency,
}) {
  final locale = Localizations.localeOf(context).toString();
  final code = (currency ?? '').trim().toUpperCase();
  final plain = NumberFormat.decimalPatternDigits(
    locale: locale,
    decimalDigits: 2,
  );
  if (code.isEmpty) return plain.format(amount);
  try {
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: code,
    ).format(amount);
  } catch (_) {
    return '${plain.format(amount)} $code';
  }
}

/// Parses a user-typed amount, accepting the locale's decimal separator as
/// well as `.`/`,`, grouping separators, spaces and Arabic-Indic digits.
/// [decimalSeparator] is the current locale's decimal symbol; it decides how
/// a lone separator is read (`1,234` is 1234 in `en` but 1.234 in `de`).
/// Without a [decimalSeparator], a lone separator followed by groups of exactly
/// three digits is read as grouping (money never has three decimals).
/// Returns null for empty or non-numeric input.
double? parseExpensesAmount(String value, {String? decimalSeparator}) {
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  const persianDigits = '۰۱۲۳۴۵۶۷۸۹';
  final buf = StringBuffer();
  for (final ch in value.trim().split('')) {
    final ar = arabicDigits.indexOf(ch);
    final fa = persianDigits.indexOf(ch);
    if (ar >= 0) {
      buf.write(ar);
    } else if (fa >= 0) {
      buf.write(fa);
    } else if (ch == '٫') {
      buf.write('.'); // Arabic decimal separator
    } else if (ch == '٬' || ch == "'" || ch == '’') {
      // Arabic / Swiss grouping separators — ignore.
    } else if (ch == '−') {
      buf.write('-');
    } else if (ch.trim().isNotEmpty) {
      buf.write(ch);
    }
  }
  final compact = buf.toString();
  if (compact.isEmpty) return null;
  final lastComma = compact.lastIndexOf(',');
  final lastDot = compact.lastIndexOf('.');
  String normalized;
  if (lastComma >= 0 && lastDot >= 0) {
    // Both present: whichever comes last is the decimal separator.
    normalized = lastComma > lastDot
        ? compact.replaceAll('.', '').replaceFirst(',', '.')
        : compact.replaceAll(',', '');
  } else if (lastComma >= 0 || lastDot >= 0) {
    final sep = lastComma >= 0 ? ',' : '.';
    final parts = compact.split(sep);
    // A separator that is not the locale decimal symbol and is followed by
    // groups of exactly three digits is a thousands separator.
    final looksGrouped =
        (decimalSeparator == null || sep != decimalSeparator) &&
        parts.length >= 2 &&
        parts.skip(1).every((p) => p.length == 3);
    if (looksGrouped || parts.length > 2) {
      normalized = parts.join();
    } else {
      normalized = compact.replaceAll(sep, '.');
    }
  } else {
    normalized = compact;
  }
  final parsed = double.tryParse(normalized);
  return parsed != null && parsed.isFinite ? parsed : null;
}
