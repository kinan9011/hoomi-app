import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../pantry_enums.dart';

class PantryUnitDropdown extends StatelessWidget {
  const PantryUnitDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.decoration,
    this.isExpanded = true,
    this.labelKey,
  });

  final PantryUnit? value;
  final ValueChanged<PantryUnit?> onChanged;
  final InputDecoration? decoration;
  final bool isExpanded;
  final String Function(BuildContext, PantryUnit)? labelKey;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labelOf = labelKey ?? (ctx, u) => l10n.foodUnitName(u.name);
    return DropdownButtonFormField<PantryUnit>(
      initialValue: value,
      isExpanded: isExpanded,
      decoration: decoration,
      items: PantryUnit.values
          .map(
            (u) => DropdownMenuItem<PantryUnit>(
              value: u,
              child: Text(labelOf(context, u)),
            ),
          )
          .toList(growable: false),
      onChanged: onChanged,
    );
  }
}
