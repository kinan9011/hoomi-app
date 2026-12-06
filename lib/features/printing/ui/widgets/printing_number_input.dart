import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// Parses a user-typed decimal, accepting `,` as the decimal separator
/// (German/Arabic keyboards emit it). Returns null when not a number.
double? parsePrintingDecimal(String raw) =>
    double.tryParse(raw.trim().replaceAll(',', '.'));

/// Digits plus one `.`/`,` separator and at most two decimals.
final printingDecimalFormatter = FilteringTextInputFormatter.allow(
  RegExp(r'^\d*[.,]?\d{0,2}'),
);

/// Locale-aware display of a printing number (`1.75` → `1,75` in German).
String printingNum(BuildContext context, num value, [int maxDecimals = 2]) =>
    (NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    )..maximumFractionDigits = maxDecimals).format(value);
