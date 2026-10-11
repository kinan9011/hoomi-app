// Small formatting helpers shared by the Wardrobe item form/detail/list
// screens: the 7-value `wardrobe_type` enum gets a fully localized label
// (it is the single most prominent, required identity field); every other
// backend-defined attribute enum (category, pattern, fit, usage_frequency,
// size_system, and the free-text arrays) is rendered by lightly formatting
// the raw snake_case wire value rather than hand-maintaining a second
// enum-to-locale table for ~30 secondary values — these are data values the
// backend defines, not app UI chrome text.

import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';

const List<String> kWardrobeTypes = <String>[
  'clothing',
  'shoes',
  'accessory',
  'watch',
  'bag',
  'jewelry',
  'perfume',
];

String wardrobeTypeLabel(AppLocalizations l10n, String type) {
  return switch (type) {
    'clothing' => l10n.wardrobeTypeClothing,
    'shoes' => l10n.wardrobeTypeShoes,
    'accessory' => l10n.wardrobeTypeAccessory,
    'watch' => l10n.wardrobeTypeWatch,
    'bag' => l10n.wardrobeTypeBag,
    'jewelry' => l10n.wardrobeTypeJewelry,
    'perfume' => l10n.wardrobeTypePerfume,
    _ => formatWardrobeEnumValue(type),
  };
}

/// Formats an opaque backend enum/slug value (`primary_color`, `category`,
/// `pattern`, `fit`, `usage_frequency`, `size_system`, free-text tags, ...)
/// for display: `outerwear` -> `Outerwear`, `credit_card` -> `Credit card`.
String formatWardrobeEnumValue(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return trimmed;
  final words = trimmed.split('_').where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return trimmed;
  final first = words.first;
  final capitalizedFirst = first[0].toUpperCase() + first.substring(1);
  return [capitalizedFirst, ...words.skip(1)].join(' ');
}

/// Formats nullable minor-unit money for display, honoring [locale] and the
/// item's own currency (never the app's default currency). Returns null
/// when either half of the pair is missing — the caller decides how to
/// render "no price recorded".
String? formatWardrobeMoney(int? minorUnits, String? currency, String locale) {
  if (minorUnits == null || currency == null || currency.isEmpty) return null;
  try {
    final format = NumberFormat.currency(locale: locale, name: currency);
    return format.format(minorUnits / 100);
  } catch (_) {
    final major = (minorUnits / 100).toStringAsFixed(2);
    return '$major $currency';
  }
}

/// Parses a localized decimal string (e.g. "42,50" in `de`) entered as a
/// major-unit price into minor units (cents). Returns null for blank input.
int? parseWardrobeMoneyMinor(String raw, String locale) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  double? parsedMajor;
  try {
    final parsed = NumberFormat.decimalPattern(locale).parse(value);
    parsedMajor = parsed.toDouble();
  } on FormatException {
    parsedMajor = double.tryParse(value.replaceAll(',', '.'));
  }
  if (parsedMajor == null) return null;
  return (parsedMajor * 100).round();
}
