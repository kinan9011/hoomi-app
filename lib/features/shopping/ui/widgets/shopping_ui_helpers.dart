import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/controllers/collection_controller.dart';

/// ISO code of the active collection's currency (`GroupInfo.currency`), or
/// null while it loads / when it failed. Shopping amounts carry no currency of
/// their own, so they are shown in the household currency.
final shoppingCurrencyProvider = Provider<String?>((ref) {
  final code = ref.watch(
    collectionControllerProvider.select(
      (s) => s.groupInfo.valueOrNull?.currency,
    ),
  );
  final trimmed = code?.trim().toUpperCase();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
});

/// Currency formatter for minor-unit amounts. Without [currency] the amount is
/// shown as a plain locale number (no symbol).
NumberFormat shoppingAmountFormat(String locale, String? currency) {
  return NumberFormat.currency(
    locale: locale,
    name: currency,
    symbol: currency == null
        ? ''
        : NumberFormat.simpleCurrency(
            locale: locale,
            name: currency,
          ).currencySymbol,
    decimalDigits: 2,
  );
}

String formatShoppingMinorAmount(
  BuildContext context,
  num minorUnits, {
  String? currency,
}) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return shoppingAmountFormat(locale, currency).format(minorUnits / 100).trim();
}

/// Maps Arabic-Indic and Persian digits (and the Arabic decimal/grouping
/// marks) to ASCII so number fields accept what the keyboard types.
String _normalizeShoppingDigits(String raw) {
  const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  const persian = '۰۱۲۳۴۵۶۷۸۹';
  final buffer = StringBuffer();
  for (final rune in raw.trim().runes) {
    final char = String.fromCharCode(rune);
    var digit = arabicIndic.indexOf(char);
    if (digit < 0) digit = persian.indexOf(char);
    if (digit >= 0) {
      buffer.write(digit);
    } else if (char == '٫') {
      buffer.write('.');
    } else if (char == '٬') {
      buffer.write(',');
    } else {
      buffer.write(char);
    }
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), '');
}

/// Parses a whole-number quantity, accepting Arabic-Indic digits.
/// Returns null for anything that is not a plain integer.
int? parseShoppingQuantity(String raw) {
  final normalized = _normalizeShoppingDigits(raw);
  if (!RegExp(r'^[+-]?\d+$').hasMatch(normalized)) return null;
  return int.tryParse(normalized);
}

int? parseShoppingMajorAmountToMinorUnits(String raw, Locale locale) {
  final normalizedDigits = _normalizeShoppingDigits(raw);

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

  // Reject exponents, stray letters and doubled signs that double.tryParse
  // would otherwise accept ("1e3", "Infinity").
  if (!RegExp(r'^[+-]?(\d+\.?\d*|\.\d+)$').hasMatch(value)) return null;
  final parsed = double.tryParse(value);
  if (parsed == null || !parsed.isFinite) return null;
  return (parsed * 100).round();
}

/// "Go forward" chevron. `Icons.chevron_right` already mirrors itself in RTL
/// (`matchTextDirection`), so picking `chevron_left` there would point the
/// wrong way.
IconData shoppingForwardIcon(BuildContext context) => Icons.chevron_right;

BoxConstraints shoppingModalConstraints(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return BoxConstraints(maxWidth: 640, maxHeight: size.height * 0.92);
}

/// Localized short unit label ("pc", "kg", "Stk."). Units the app does not
/// know (legacy free text) are shown as stored.
String shoppingUnitLabel(AppLocalizations l10n, String unit) {
  final value = unit.trim();
  for (final candidate in PantryUnit.values) {
    if (candidate.toJson() == value || candidate.name == value) {
      return l10n.foodUnitName(candidate.name);
    }
  }
  return value;
}

/// "2 kg" with a localized unit.
String shoppingQuantityLabel(AppLocalizations l10n, int quantity, String unit) {
  return '$quantity ${shoppingUnitLabel(l10n, unit)}'.trim();
}
