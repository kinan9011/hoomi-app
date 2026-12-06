// Localized labels and formatting for the wishlist screens.

import 'package:intl/intl.dart';

import '../../../../core/utils/calendar_days.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/wardrobe_secondary_models.dart';

/// Price-event `source` written by this app for a manually logged price.
const String kWardrobeManualPriceSource = 'manual_log';

/// Currency used when neither the item nor the collection has one; also the
/// backend's own default.
const String kWardrobeFallbackCurrency = 'EUR';

String wardrobeWishlistPriorityLabel(AppLocalizations l10n, String priority) {
  return switch (priority) {
    WardrobeWishlistPriority.low => l10n.wardrobeWishlistPriorityLow,
    WardrobeWishlistPriority.high => l10n.wardrobeWishlistPriorityHigh,
    _ => l10n.wardrobeWishlistPriorityMedium,
  };
}

String wardrobeWishlistAvailabilityLabel(
  AppLocalizations l10n,
  String availability,
) {
  return switch (availability) {
    WardrobeWishlistAvailability.backorder => l10n.wardrobeWishlistBackorder,
    WardrobeWishlistAvailability.discontinued =>
      l10n.wardrobeWishlistDiscontinued,
    _ => l10n.wardrobeWishlistInStock,
  };
}

/// Money in minor units, formatted for [locale] in [currency].
String formatWardrobeWishlistMoney(
  int minorUnits,
  String currency,
  String locale,
) {
  final code = currency.trim().isEmpty
      ? kWardrobeFallbackCurrency
      : currency.trim().toUpperCase();
  try {
    // simpleCurrency shows the symbol (`€250.00`, `250,00 €`) where intl
    // knows one, and the code otherwise.
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: code,
    ).format(minorUnits / 100);
  } catch (_) {
    return '${(minorUnits / 100).toStringAsFixed(2)} $code';
  }
}

/// Major-unit amount for an input field (`42.5` -> `42,50` in German).
String formatWardrobeMoneyInput(int minorUnits, String locale) {
  final format = NumberFormat.decimalPatternDigits(
    locale: locale,
    decimalDigits: 2,
  )..turnOffGrouping();
  return format.format(minorUnits / 100);
}

/// A date-only value (deadline, observation day) for display.
String formatWardrobeWishlistDate(DateTime value, String locale) =>
    DateFormat.yMMMd(locale).format(calendarDate(value));

String wardrobePriceSourceLabel(AppLocalizations l10n, String source) {
  final trimmed = source.trim();
  if (trimmed.isEmpty ||
      trimmed == kWardrobeManualPriceSource ||
      trimmed == 'manual') {
    return l10n.wardrobeWishlistPriceSourceManual;
  }
  return trimmed;
}

/// Localized text for the purchase advice the backend generates, chosen by
/// the row's stable `code` and `params` (WR37). Unknown codes, or a row
/// without one, show the server's English text.
({String title, String? body, bool positive}) wardrobeWishlistAdviceText(
  AppLocalizations l10n,
  WardrobeRuleFinding finding,
) {
  final subject = finding.subjectSummary ?? '';
  final explanation = finding.explanation ?? '';
  final params = finding.params;
  final count = (params['count'] as num?)?.toInt();
  final colour = (params['colour'] as String?)?.trim() ?? '';
  switch (finding.code) {
    case 'own_similar' when count != null:
      return (
        title: l10n.wardrobeWishlistAdviceOwnSimilarTitle,
        body: l10n.wardrobeWishlistAdviceOwnSimilarBody(count),
        positive: false,
      );
    case 'colour_match_count' when count != null:
      return (
        title: l10n.wardrobeWishlistAdviceColourFewTitle,
        body: l10n.wardrobeWishlistAdviceColourCountBody(count),
        positive: false,
      );
    case 'no_compatible_shoes':
      return (
        title: l10n.wardrobeWishlistAdviceNoShoesTitle,
        body: l10n.wardrobeWishlistAdviceNoShoesBody,
        positive: false,
      );
    case 'gap_filler' when colour.isNotEmpty:
      return (
        title: l10n.wardrobeWishlistAdviceGapTitle,
        body: l10n.wardrobeWishlistAdviceGapBody(colour),
        positive: true,
      );
  }
  return (
    title: subject.isEmpty ? l10n.wardrobeWishlistAdviceHeading : subject,
    body: explanation.isEmpty ? null : explanation,
    positive: finding.code == 'gap_filler',
  );
}

/// Parses a major-unit price typed by the user into minor units. Accepts
/// `.` or `,` as the decimal separator (whichever comes last and is
/// followed by one or two digits), thousands separators, and Arabic-Indic
/// digits, so `12.50`, `12,50`, `1.234,56` and `١٢٫٥` all work in every
/// locale. Returns null for blank or invalid input.
int? parseWardrobeWishlistMoney(String raw) {
  const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  const easternArabic = '۰۱۲۳۴۵۶۷۸۹';
  final buffer = StringBuffer();
  for (final rune in raw.trim().runes) {
    final char = String.fromCharCode(rune);
    final a = arabicIndic.indexOf(char);
    final e = easternArabic.indexOf(char);
    if (a >= 0) {
      buffer.write(a);
    } else if (e >= 0) {
      buffer.write(e);
    } else if (char == '٫') {
      buffer.write('.');
    } else if (char == '٬' || char.trim().isEmpty || char == "'") {
      continue;
    } else {
      buffer.write(char);
    }
  }
  final value = buffer.toString();
  if (value.isEmpty) return null;
  if (!RegExp(r'^[\d.,]+$').hasMatch(value)) return null;
  final lastSep = value.lastIndexOf(RegExp(r'[.,]'));
  String integerPart = value;
  String fraction = '';
  if (lastSep >= 0) {
    final after = value.substring(lastSep + 1);
    if (after.isNotEmpty && after.length <= 2) {
      integerPart = value.substring(0, lastSep);
      fraction = after;
    }
  }
  integerPart = integerPart.replaceAll(RegExp(r'[.,]'), '');
  if (integerPart.isEmpty && fraction.isEmpty) return null;
  if (!RegExp(r'^\d*$').hasMatch(fraction)) return null;
  final major = int.tryParse(integerPart.isEmpty ? '0' : integerPart);
  if (major == null) return null;
  final minor = int.parse(fraction.padRight(2, '0'));
  return major * 100 + minor;
}
