import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import 'pantry_enums.dart';

/// Locale-formatted quantity: `num.toString()` showed `2.0` / `1.5` in de
/// and ar.
String formatPantryQuantity(BuildContext context, num quantity) {
  final locale = Localizations.localeOf(context).toString();
  return NumberFormat.decimalPattern(locale).format(quantity);
}

/// Localized name of [unit], e.g. "pieces".
String pantryUnitLabel(AppLocalizations l10n, PantryUnit unit) =>
    l10n.foodUnitName(unit.name);

/// "2.5 L"-style label: [quantity] formatted for the locale and joined with
/// an already localized [unitName] in the locale's word order.
String formatPantryQuantityWithUnit(
  BuildContext context,
  num quantity,
  String unitName,
) {
  return AppLocalizations.of(context)!.pantrySuppliesQuantityWithUnit(
    formatPantryQuantity(context, quantity),
    unitName,
  );
}

/// [formatPantryQuantityWithUnit] for a [PantryUnit].
String formatPantryAmount(BuildContext context, num quantity, PantryUnit unit) {
  return formatPantryQuantityWithUnit(
    context,
    quantity,
    pantryUnitLabel(AppLocalizations.of(context)!, unit),
  );
}
