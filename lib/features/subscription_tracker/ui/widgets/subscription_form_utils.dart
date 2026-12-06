import 'package:intl/intl.dart';

/// Billing cycles the backend accepts (`IsValidBillingCycle`).
const subscriptionBillingCycles = <String>[
  'weekly',
  'monthly',
  'quarterly',
  'yearly',
  'custom',
];

const _easternDigits = '٠١٢٣٤٥٦٧٨٩';
const _persianDigits = '۰۱۲۳۴۵۶۷۸۹';

/// Parses a user-typed money amount in any of the app locales.
///
/// Accepts `12.5`, `12,5` (German), `1.234,56`, `1,234.56`, Arabic-Indic
/// digits and the Arabic decimal/thousands separators. Returns null when the
/// text is not a finite number.
double? parseLocalizedAmount(String input, {String? locale}) {
  var s = input.trim();
  if (s.isEmpty) return null;
  final buffer = StringBuffer();
  for (final rune in s.runes) {
    final ch = String.fromCharCode(rune);
    final eastern = _easternDigits.indexOf(ch);
    final persian = _persianDigits.indexOf(ch);
    if (eastern >= 0) {
      buffer.write(eastern);
    } else if (persian >= 0) {
      buffer.write(persian);
    } else if (ch == '٫') {
      buffer.write('.');
    } else if (ch == '٬' || ch == ' ' || ch == ' ' || ch == ' ' || ch == "'") {
      continue;
    } else {
      buffer.write(ch);
    }
  }
  s = buffer.toString();
  if (!RegExp(r'^[0-9.,]+$').hasMatch(s)) return null;

  final lastDot = s.lastIndexOf('.');
  final lastComma = s.lastIndexOf(',');
  if (lastDot >= 0 && lastComma >= 0) {
    // Both present: whichever comes last is the decimal separator.
    final decimal = lastDot > lastComma ? '.' : ',';
    final group = decimal == '.' ? ',' : '.';
    s = s.replaceAll(group, '');
    if (decimal == ',') s = s.replaceAll(',', '.');
  } else if (lastDot >= 0 || lastComma >= 0) {
    final sep = lastDot >= 0 ? '.' : ',';
    final count = sep.allMatches(s).length;
    final digitsAfter = s.length - s.lastIndexOf(sep) - 1;
    final localeDecimal = _decimalSeparator(locale);
    final isDecimal = count == 1 && (sep == localeDecimal || digitsAfter != 3);
    s = isDecimal ? s.replaceAll(sep, '.') : s.replaceAll(sep, '');
  }
  final value = double.tryParse(s);
  if (value == null || !value.isFinite) return null;
  return value;
}

String _decimalSeparator(String? locale) {
  try {
    return NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
  } catch (_) {
    return '.';
  }
}

/// Formats [amount] for an editable text field: locale decimal separator, no
/// grouping, at most two decimals (`12,5` in German, `12.5` in English).
String formatEditableAmount(double amount, String locale) {
  try {
    return NumberFormat('0.##', locale).format(amount);
  } catch (_) {
    return NumberFormat('0.##').format(amount);
  }
}

/// A calendar date as the backend stores it: midnight UTC of the same
/// year/month/day. Sending the local midnight instead shifted the stored day
/// backwards in UTC+ time zones (Germany: 1 Nov became 31 Oct 23:00Z).
DateTime calendarDateUtc(DateTime d) => DateTime.utc(d.year, d.month, d.day);

/// Local date-only value for pickers and comparisons, built from the
/// year/month/day the server returned (no time-zone conversion).
DateTime calendarDateLocal(DateTime d) => DateTime(d.year, d.month, d.day);

bool isSameCalendarDay(DateTime? a, DateTime? b) {
  if (a == null || b == null) return a == b;
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Adds a scheme to bare host names (`netflix.com` -> `https://netflix.com`).
String normalizeWebsiteUrl(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return trimmed;
  if (RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://').hasMatch(trimmed)) {
    return trimmed;
  }
  return 'https://$trimmed';
}

/// Parses a CSV date cell: ISO (`2026-11-01`), `dd.MM.yyyy`, `dd/MM/yyyy`.
DateTime? parseImportDate(String? raw) {
  final s = raw?.trim() ?? '';
  if (s.isEmpty) return null;
  final iso = DateTime.tryParse(s);
  if (iso != null) return calendarDateUtc(iso);
  final m = RegExp(r'^(\d{1,2})[./-](\d{1,2})[./-](\d{4})$').firstMatch(s);
  if (m == null) return null;
  final day = int.parse(m.group(1)!);
  final month = int.parse(m.group(2)!);
  final year = int.parse(m.group(3)!);
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  final date = DateTime.utc(year, month, day);
  if (date.month != month) return null;
  return date;
}

/// Maps common spellings of a billing cycle to the backend enum.
String? normalizeImportCycle(String? raw) {
  final s = raw?.trim().toLowerCase() ?? '';
  return switch (s) {
    'weekly' || 'week' || 'wöchentlich' || 'أسبوعي' => 'weekly',
    'monthly' || 'month' || 'monatlich' || 'شهري' => 'monthly',
    'quarterly' || 'quarter' || 'vierteljährlich' || 'ربع سنوي' => 'quarterly',
    'yearly' ||
    'year' ||
    'annual' ||
    'annually' ||
    'jährlich' ||
    'سنوي' => 'yearly',
    _ => null,
  };
}

/// Next renewal after [start] for [cycle], first one on or after today.
DateTime nextRenewalFrom(DateTime start, String cycle, {DateTime? today}) {
  final now = calendarDateUtc(today ?? DateTime.now());
  var next = calendarDateUtc(start);
  var guard = 0;
  while (next.isBefore(now) && guard < 2000) {
    next = switch (cycle) {
      'weekly' => next.add(const Duration(days: 7)),
      'quarterly' => DateTime.utc(next.year, next.month + 3, next.day),
      'yearly' => DateTime.utc(next.year + 1, next.month, next.day),
      _ => DateTime.utc(next.year, next.month + 1, next.day),
    };
    guard++;
  }
  return next;
}
