import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../_shared/module_definitions.dart';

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
  return NumberFormat.simpleCurrency(locale: locale).format(minorUnits / 100);
}

String formatSupplyDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.yMMMd(locale).format(date);
}

String formatSupplyShortDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.MMMd(locale).format(date);
}

/// Below this stock fraction the bar uses the danger tone.
const double kSupplyStockDangerFraction = 0.3;

/// Stock bar fill for a supply (design have/target `HBar`). Supplies have no
/// target, only [lowStockThreshold], so "full" is 2 × threshold (controller
/// ruling, shared with the supply detail screen). Null when the threshold is
/// 0 or missing: show the count only, no bar (no division by zero).
double? supplyStockFraction(num quantity, int lowStockThreshold) =>
    lowStockThreshold <= 0
    ? null
    : (quantity / (2 * lowStockThreshold)).clamp(0.0, 1.0).toDouble();

/// Tone of a supply's stock line and bar: [HTone.danger] under
/// [kSupplyStockDangerFraction], [HTone.warn] when otherwise at or below the
/// low-stock threshold ("Running low"), null when stock is fine or there is
/// no threshold.
HTone? supplyStockTone(num quantity, int lowStockThreshold) {
  final fraction = supplyStockFraction(quantity, lowStockThreshold);
  if (fraction == null || quantity > lowStockThreshold) return null;
  return fraction < kSupplyStockDangerFraction ? HTone.danger : HTone.warn;
}

/// [HBar] hue for a supply's stock [tone] (from [supplyStockTone]), shared
/// by the list card and the detail screen so both agree. HBar takes a hue,
/// not a colour: these are the hues of HoomiGlass's danger and warn tones;
/// no tone is the supplies module hue.
double supplyStockHue(HTone? tone) => switch (tone) {
  HTone.danger => HoomiGlass.dangerHue,
  HTone.warn => HoomiGlass.warnHue,
  _ => HoomiModule.supplies.hue,
};
