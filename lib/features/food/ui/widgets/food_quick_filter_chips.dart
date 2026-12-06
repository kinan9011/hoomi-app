import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'food_list_enums.dart';

export 'food_list_enums.dart' show FoodQuickFilter;

class FoodQuickFilterChips extends StatelessWidget {
  const FoodQuickFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
    this.enabled = true,
    this.padding = EdgeInsets.zero,
  });

  final FoodQuickFilter selected;
  final ValueChanged<FoodQuickFilter> onSelected;
  final bool enabled;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = <({FoodQuickFilter value, IconData icon, String label})>[
      (
        value: FoodQuickFilter.all,
        icon: Icons.inventory_2_rounded,
        label: l10n.foodQuickAll,
      ),
      (
        value: FoodQuickFilter.expiring,
        icon: Icons.schedule_rounded,
        label: l10n.foodFilterExpiringSoon,
      ),
      (
        value: FoodQuickFilter.expired,
        icon: Icons.event_busy_rounded,
        label: l10n.foodFilterExpired,
      ),
      (
        value: FoodQuickFilter.lowStock,
        icon: Icons.trending_down_rounded,
        label: l10n.foodFilterLowStock,
      ),
    ];

    // 48 high: the chips stretch to it and meet the tap-target guideline.
    return SizedBox(
      height: 48,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: padding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (var index = 0; index < entries.length; index++) ...<Widget>[
              HChip(
                icon: entries[index].icon,
                label: entries[index].label,
                selected: selected == entries[index].value,
                onTap: enabled ? () => onSelected(entries[index].value) : null,
              ),
              if (index != entries.length - 1) const SizedBox(width: 8),
            ],
          ],
        ),
      ),
    );
  }
}
