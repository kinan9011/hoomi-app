import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

String formatSupplyQuantity(BuildContext context, num value) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return NumberFormat.decimalPattern(locale).format(value);
}

num? parseSupplyQuantity(BuildContext context, String raw) {
  final value = raw.trim();
  if (value.isEmpty) return null;

  final locale = Localizations.localeOf(context).toLanguageTag();
  try {
    final parsed = NumberFormat.decimalPattern(locale).parse(value);
    if (!parsed.isFinite) return null;
    return parsed;
  } on FormatException {
    final normalized = value.replaceAll(RegExp(r'\s'), '').replaceAll(',', '.');
    final parsed = num.tryParse(normalized);
    if (parsed == null || !parsed.isFinite) return null;
    return parsed;
  }
}

String formatSupplyPrice(
  BuildContext context,
  num? minorUnits, {
  required String unavailable,
}) {
  if (minorUnits == null || minorUnits == 0) return unavailable;
  final locale = Localizations.localeOf(context).toLanguageTag();
  return NumberFormat.simpleCurrency(
    locale: locale,
  ).format(minorUnits / 100);
}

String formatSupplyDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.yMMMd(locale).format(date);
}

String formatSupplyShortDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.MMMd(locale).format(date);
}
