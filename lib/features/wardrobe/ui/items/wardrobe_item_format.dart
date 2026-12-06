// Formatting helpers shared by the Wardrobe item form/detail/list screens.
//
// Every backend enum a user can see (item type, category, pattern, size
// system, fit, usage frequency, lifecycle status, photo type, purchase
// return status, lending/resale condition, care symbols, rule kind) has a
// localized label here. The enum value lists mirror the backend validators
// (itemsvc/service.go, mediasvc/service.go, caresvc/care_fields.go,
// lifecyclesvc/fsm.go, resalesvc/pricing.go). An unknown value — e.g. a new
// backend enum the app doesn't know yet — falls back to
// [formatWardrobeEnumValue], never to a blank string.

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

/// `attributes.category` (itemsvc validateAttributes).
const List<String> kWardrobeCategories = <String>[
  'tops',
  'bottoms',
  'outerwear',
  'dress',
  'suit',
  'underwear',
  'activewear',
  'swimwear',
  'footwear',
  'accessory',
  'watch',
  'bag',
  'jewelry',
  'perfume',
  'other',
];

/// `attributes.pattern`.
const List<String> kWardrobePatterns = <String>[
  'solid',
  'striped',
  'checked',
  'floral',
  'graphic',
  'animal',
  'geometric',
  'textured',
  'other',
];

/// `attributes.size_system`. Unlike the other enums, `other` here has no
/// companion text field server-side.
const List<String> kWardrobeSizeSystems = <String>[
  'eu',
  'us',
  'uk',
  'jp',
  'international',
  'other',
];

/// `attributes.fit`.
const List<String> kWardrobeFits = <String>[
  'slim',
  'regular',
  'relaxed',
  'oversized',
  'tailored',
  'other',
];

/// `attributes.usage_frequency`.
const List<String> kWardrobeUsageFrequencies = <String>[
  'daily',
  'weekly',
  'monthly',
  'occasionally',
  'rarely',
  'other',
];

/// Photo `photo_type` values accepted by mediasvc (`validPhotoTypes`).
const List<String> kWardrobePhotoTypes = <String>[
  'front',
  'back',
  'side',
  'detail',
  'label',
  'care',
  'receipt',
  'damage',
  'worn',
];

/// Purchase `return_status` (itemsvc validatePurchase).
const List<String> kWardrobeReturnStatuses = <String>[
  'none',
  'return_requested',
  'returned',
  'partially_refunded',
  'refunded',
];

/// Lending `condition_before` / `condition_after`.
const List<String> kWardrobeLendingConditions = <String>[
  'new',
  'excellent',
  'good',
  'fair',
  'poor',
];

/// Resale listing `condition` (resalesvc.SupportedConditions).
const List<String> kWardrobeResaleConditions = <String>[
  'new_with_tags',
  'like_new',
  'good',
  'fair',
  'poor',
  'unknown',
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

String wardrobeCategoryLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'tops' => l10n.wardrobeDetailCategoryTops,
    'bottoms' => l10n.wardrobeDetailCategoryBottoms,
    'outerwear' => l10n.wardrobeDetailCategoryOuterwear,
    'dress' => l10n.wardrobeDetailCategoryDress,
    'suit' => l10n.wardrobeDetailCategorySuit,
    'underwear' => l10n.wardrobeDetailCategoryUnderwear,
    'activewear' => l10n.wardrobeDetailCategoryActivewear,
    'swimwear' => l10n.wardrobeDetailCategorySwimwear,
    'footwear' => l10n.wardrobeDetailCategoryFootwear,
    'accessory' => l10n.wardrobeDetailCategoryAccessory,
    'watch' => l10n.wardrobeDetailCategoryWatch,
    'bag' => l10n.wardrobeDetailCategoryBag,
    'jewelry' => l10n.wardrobeDetailCategoryJewelry,
    'perfume' => l10n.wardrobeDetailCategoryPerfume,
    'other' => l10n.wardrobeDetailEnumOther,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobePatternLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'solid' => l10n.wardrobeDetailPatternSolid,
    'striped' => l10n.wardrobeDetailPatternStriped,
    'checked' => l10n.wardrobeDetailPatternChecked,
    'floral' => l10n.wardrobeDetailPatternFloral,
    'graphic' => l10n.wardrobeDetailPatternGraphic,
    'animal' => l10n.wardrobeDetailPatternAnimal,
    'geometric' => l10n.wardrobeDetailPatternGeometric,
    'textured' => l10n.wardrobeDetailPatternTextured,
    'other' => l10n.wardrobeDetailEnumOther,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobeSizeSystemLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'eu' => l10n.wardrobeDetailSizeSystemEu,
    'us' => l10n.wardrobeDetailSizeSystemUs,
    'uk' => l10n.wardrobeDetailSizeSystemUk,
    'jp' => l10n.wardrobeDetailSizeSystemJp,
    'international' => l10n.wardrobeDetailSizeSystemInternational,
    'other' => l10n.wardrobeDetailEnumOther,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobeFitLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'slim' => l10n.wardrobeDetailFitSlim,
    'regular' => l10n.wardrobeDetailFitRegular,
    'relaxed' => l10n.wardrobeDetailFitRelaxed,
    'oversized' => l10n.wardrobeDetailFitOversized,
    'tailored' => l10n.wardrobeDetailFitTailored,
    'other' => l10n.wardrobeDetailEnumOther,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobeUsageFrequencyLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'daily' => l10n.wardrobeDetailUsageDaily,
    'weekly' => l10n.wardrobeDetailUsageWeekly,
    'monthly' => l10n.wardrobeDetailUsageMonthly,
    'occasionally' => l10n.wardrobeDetailUsageOccasionally,
    'rarely' => l10n.wardrobeDetailUsageRarely,
    'other' => l10n.wardrobeDetailEnumOther,
    _ => formatWardrobeEnumValue(value),
  };
}

/// The 16 lifecycle statuses (lifecyclesvc/fsm.go).
String wardrobeLifecycleStatusLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'wishlist' => l10n.wardrobeDetailStatusWishlist,
    'ordered' => l10n.wardrobeDetailStatusOrdered,
    'owned' => l10n.wardrobeDetailStatusOwned,
    'in_use' => l10n.wardrobeDetailStatusInUse,
    'in_laundry' => l10n.wardrobeDetailStatusInLaundry,
    'at_tailor' => l10n.wardrobeDetailStatusAtTailor,
    'at_dry_cleaner' => l10n.wardrobeDetailStatusAtDryCleaner,
    'in_repair' => l10n.wardrobeDetailStatusInRepair,
    'lent' => l10n.wardrobeDetailStatusLent,
    'for_sale' => l10n.wardrobeDetailStatusForSale,
    'reserved' => l10n.wardrobeDetailStatusReserved,
    'sold' => l10n.wardrobeDetailStatusSold,
    'donated' => l10n.wardrobeDetailStatusDonated,
    'lost' => l10n.wardrobeDetailStatusLost,
    'disposed' => l10n.wardrobeDetailStatusDisposed,
    'archived' => l10n.wardrobeDetailStatusArchived,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobePhotoTypeLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'front' => l10n.wardrobeDetailPhotoTypeFront,
    'back' => l10n.wardrobeDetailPhotoTypeBack,
    'side' => l10n.wardrobeDetailPhotoTypeSide,
    'detail' => l10n.wardrobeDetailPhotoTypeDetail,
    'label' => l10n.wardrobeDetailPhotoTypeLabelTag,
    'care' => l10n.wardrobeDetailPhotoTypeCare,
    'receipt' => l10n.wardrobeDetailPhotoTypeReceipt,
    'damage' => l10n.wardrobeDetailPhotoTypeDamage,
    'worn' => l10n.wardrobeDetailPhotoTypeWorn,
    _ => formatWardrobeEnumValue(value),
  };
}

String wardrobeReturnStatusLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'none' => l10n.wardrobeDetailReturnStatusNone,
    'return_requested' => l10n.wardrobeDetailReturnStatusRequested,
    'returned' => l10n.wardrobeDetailReturnStatusReturned,
    'partially_refunded' => l10n.wardrobeDetailReturnStatusPartiallyRefunded,
    'refunded' => l10n.wardrobeDetailReturnStatusRefunded,
    _ => formatWardrobeEnumValue(value),
  };
}

/// Lending (`new`..`poor`) and resale (`new_with_tags`..`unknown`)
/// condition values share one label table.
String wardrobeConditionLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'new' => l10n.wardrobeDetailConditionNew,
    'new_with_tags' => l10n.wardrobeDetailConditionNewWithTags,
    'like_new' => l10n.wardrobeDetailConditionLikeNew,
    'excellent' => l10n.wardrobeDetailConditionExcellent,
    'good' => l10n.wardrobeDetailConditionGood,
    'fair' => l10n.wardrobeDetailConditionFair,
    'poor' => l10n.wardrobeDetailConditionPoor,
    'unknown' => l10n.wardrobeDetailConditionUnknown,
    _ => formatWardrobeEnumValue(value),
  };
}

/// Care-instruction symbol values (`wash_temp`, `wash_process`, `bleach`,
/// `dry`, `iron`, `professional_care`) — the value sets don't overlap, so
/// one lookup covers every care field.
String wardrobeCareValueLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'wash_cold' => l10n.wardrobeCareValueWashCold,
    'wash_30' => l10n.wardrobeCareValueWash30,
    'wash_40' => l10n.wardrobeCareValueWash40,
    'wash_60' => l10n.wardrobeCareValueWash60,
    'wash_95' => l10n.wardrobeCareValueWash95,
    'wash_gentle' => l10n.wardrobeCareValueWashGentle,
    'wash_normal' => l10n.wardrobeCareValueWashNormal,
    'wash_hand' => l10n.wardrobeCareValueWashHand,
    'bleach_none' => l10n.wardrobeCareValueBleachNone,
    'bleach_any' => l10n.wardrobeCareValueBleachAny,
    'bleach_only' => l10n.wardrobeCareValueBleachOnly,
    'dry_tumble' => l10n.wardrobeCareValueDryTumble,
    'dry_natural' => l10n.wardrobeCareValueDryNatural,
    'dry_both' => l10n.wardrobeCareValueDryBoth,
    'iron_none' => l10n.wardrobeCareValueIronNone,
    'iron_low' => l10n.wardrobeCareValueIronLow,
    'iron_medium' => l10n.wardrobeCareValueIronMedium,
    'iron_high' => l10n.wardrobeCareValueIronHigh,
    'prof_clean' => l10n.wardrobeCareValueProfClean,
    'prof_none' => l10n.wardrobeCareValueProfNone,
    _ => formatWardrobeEnumValue(value),
  };
}

/// Outfit-rule `kind` (looksvc/rules.go).
String wardrobeRuleKindLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'excludes' => l10n.wardrobeDetailRuleKindExcludes,
    'requires' => l10n.wardrobeDetailRuleKindRequires,
    'clashes_with' => l10n.wardrobeDetailRuleKindClashesWith,
    'restricted_to' => l10n.wardrobeDetailRuleKindRestrictedTo,
    _ => formatWardrobeEnumValue(value),
  };
}

/// Per-type `long_tail` keys (itemsvc longTailFields).
String wardrobeLongTailLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'fragrance_concentration' => l10n.wardrobeDetailLongTailFragrance,
    'watch_movement' => l10n.wardrobeDetailLongTailWatchMovement,
    'bag_capacity_liters' => l10n.wardrobeDetailLongTailBagCapacity,
    _ => formatWardrobeEnumValue(key),
  };
}

/// Formats an opaque backend value with no localized label (free-text
/// colors/materials/tags the user typed, or an enum value the app doesn't
/// know yet): `outerwear` -> `Outerwear`, `credit_card` -> `Credit card`.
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
    // simpleCurrency renders the symbol ("€42.50" / "42,50 €"), not the
    // raw ISO code glued to the number ("EUR42.50").
    final format = NumberFormat.simpleCurrency(locale: locale, name: currency);
    return format.format(minorUnits / 100);
  } catch (_) {
    final major = (minorUnits / 100).toStringAsFixed(2);
    return '$major $currency';
  }
}

/// Formats minor units as a plain localized decimal (no currency symbol),
/// for pre-filling a money text field: `4250` -> `42.50` (en) / `42,50` (de).
String formatWardrobeMoneyInput(int minorUnits, String locale) {
  // Plain ASCII digits (what the money fields' input filter allows), only
  // the decimal mark follows the locale.
  final plain = (minorUnits / 100).toStringAsFixed(2);
  String decimal;
  try {
    decimal = NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
  } catch (_) {
    decimal = '.';
  }
  return decimal == ',' ? plain.replaceAll('.', ',') : plain;
}

/// Parses a localized decimal string (e.g. "42,50" in `de`) entered as a
/// major-unit price into minor units (cents). Returns null for blank or
/// unparseable input — callers that need to tell those apart check
/// `raw.trim().isEmpty` first.
///
/// Accepts either `.` or `,` as the decimal mark regardless of locale
/// ("42.50" typed on a German keyboard is 42,50 €, not 4.250 €): a single
/// separator followed by one or two digits is always the decimal mark;
/// when both appear, the last one is. Only an ambiguous `1.234` / `1,234`
/// falls back to the locale's own decimal symbol.
int? parseWardrobeMoneyMinor(String raw, String locale) {
  var value = raw.trim().replaceAll(RegExp(r'[\s  ]'), '');
  if (value.isEmpty) return null;
  final lastDot = value.lastIndexOf('.');
  final lastComma = value.lastIndexOf(',');
  if (lastDot >= 0 && lastComma >= 0) {
    final decimalIsComma = lastComma > lastDot;
    value = decimalIsComma
        ? value.replaceAll('.', '').replaceAll(',', '.')
        : value.replaceAll(',', '');
  } else if (lastDot >= 0 || lastComma >= 0) {
    final separator = lastDot >= 0 ? '.' : ',';
    final occurrences = separator.allMatches(value).length;
    final digitsAfter = value.length - value.lastIndexOf(separator) - 1;
    bool isDecimal;
    if (occurrences > 1) {
      isDecimal = false;
    } else if (digitsAfter != 3) {
      isDecimal = true;
    } else {
      String localeDecimal;
      try {
        localeDecimal = NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
      } catch (_) {
        localeDecimal = '.';
      }
      isDecimal = localeDecimal == separator;
    }
    value = isDecimal
        ? value.replaceAll(separator, '.')
        : value.replaceAll(separator, '');
  }
  final parsedMajor = double.tryParse(value);
  if (parsedMajor == null || parsedMajor.isNaN || parsedMajor.isInfinite) {
    return null;
  }
  return (parsedMajor * 100).round();
}

/// Design `ClothTile` swatch (`hoomi-details2.jsx:8`) for a free-text item
/// colour: `(lightness, chroma, hue)` in OKLCH, or null when the name isn't
/// one we know (callers then fall back to the module tone). Matches English
/// and German colour words anywhere in the text, most specific first, so
/// "navy blue" is navy and "light blue" is light blue.
(double, double, double)? wardrobeColorLch(String? raw) {
  final text = raw?.trim().toLowerCase() ?? '';
  if (text.isEmpty) return null;
  for (final (words, lch) in _kWardrobeColorLch) {
    if (words.any(text.contains)) return lch;
  }
  return null;
}

const List<(List<String>, (double, double, double))> _kWardrobeColorLch = [
  (['navy', 'marine', 'dunkelblau'], (0.32, 0.09, 265)),
  (['light blue', 'sky', 'hellblau', 'baby blue'], (0.78, 0.08, 235)),
  (['burgundy', 'wine', 'maroon', 'bordeaux', 'weinrot'], (0.38, 0.12, 15)),
  (['olive', 'khaki', 'oliv'], (0.6, 0.08, 110)),
  (
    ['beige', 'cream', 'camel', 'tan', 'sand', 'ivory', 'creme'],
    (0.85, 0.04, 80),
  ),
  (['black', 'schwarz'], (0.25, 0.01, 260)),
  (['white', 'weiß', 'weiss'], (0.96, 0.005, 90)),
  (['grey', 'gray', 'grau', 'silver', 'silber', 'charcoal'], (0.62, 0.01, 260)),
  (['blue', 'blau', 'denim', 'indigo'], (0.55, 0.15, 255)),
  (['red', 'rot'], (0.55, 0.19, 25)),
  (['pink', 'rosa', 'rose'], (0.78, 0.1, 350)),
  (['purple', 'violet', 'lilac', 'lila', 'lavender'], (0.5, 0.15, 305)),
  (['teal', 'turquoise', 'türkis', 'tuerkis', 'petrol'], (0.62, 0.1, 195)),
  (['green', 'grün', 'gruen', 'mint'], (0.55, 0.13, 145)),
  (['yellow', 'gelb', 'mustard', 'senf', 'gold'], (0.85, 0.15, 95)),
  (['orange', 'coral', 'koralle'], (0.7, 0.16, 55)),
  (['brown', 'braun', 'chocolate', 'cognac'], (0.45, 0.07, 55)),
];
