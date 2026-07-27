import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String formatShoppingMinorAmount(BuildContext context, num minorUnits) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final formatter = NumberFormat.currency(
    locale: locale,
    symbol: '',
    decimalDigits: 2,
  );
  return formatter.format(minorUnits / 100).trim();
}

int? parseShoppingMajorAmountToMinorUnits(String raw, Locale locale) {
  final normalizedDigits = raw
      .trim()
      .replaceAll('٠', '0')
      .replaceAll('١', '1')
      .replaceAll('٢', '2')
      .replaceAll('٣', '3')
      .replaceAll('٤', '4')
      .replaceAll('٥', '5')
      .replaceAll('٦', '6')
      .replaceAll('٧', '7')
      .replaceAll('٨', '8')
      .replaceAll('٩', '9')
      .replaceAll('۰', '0')
      .replaceAll('۱', '1')
      .replaceAll('۲', '2')
      .replaceAll('۳', '3')
      .replaceAll('۴', '4')
      .replaceAll('۵', '5')
      .replaceAll('۶', '6')
      .replaceAll('۷', '7')
      .replaceAll('۸', '8')
      .replaceAll('۹', '9')
      .replaceAll('٫', '.')
      .replaceAll('٬', ',')
      .replaceAll(RegExp(r'\s+'), '');

  if (normalizedDigits.isEmpty) return null;

  final symbols = NumberFormat.decimalPattern(locale.toLanguageTag()).symbols;
  var value = normalizedDigits;
  final lastDot = value.lastIndexOf('.');
  final lastComma = value.lastIndexOf(',');

  String? decimalSeparator;
  if (lastDot >= 0 && lastComma >= 0) {
    decimalSeparator = lastDot > lastComma ? '.' : ',';
  } else if (lastDot >= 0 || lastComma >= 0) {
    final separator = lastDot >= 0 ? '.' : ',';
    final separatorIndex = value.lastIndexOf(separator);
    final fractionLength = value.length - separatorIndex - 1;
    if (separator == symbols.DECIMAL_SEP || fractionLength <= 2) {
      decimalSeparator = separator;
    }
  }

  if (decimalSeparator != null) {
    final groupingSeparator = decimalSeparator == '.' ? ',' : '.';
    value = value.replaceAll(groupingSeparator, '');
    if (decimalSeparator != '.') {
      value = value.replaceAll(decimalSeparator, '.');
    }
  } else {
    value = value.replaceAll(RegExp(r'[.,]'), '');
  }

  final parsed = double.tryParse(value);
  if (parsed == null || !parsed.isFinite) return null;
  return (parsed * 100).round();
}

IconData shoppingForwardIcon(BuildContext context) {
  return Directionality.of(context) == TextDirection.RTL
      ? Icons.chevron_left
      : Icons.chevron_right;
}

BoxConstraints shoppingModalConstraints(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return BoxConstraints(maxWidth: 640, maxHeight: size.height * 0.92);
}
