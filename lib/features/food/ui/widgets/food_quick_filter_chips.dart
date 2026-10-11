import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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
        icon: Icons.inventory_2_outlined,
        label: l10n.foodQuickAll,
      ),
      (
        value: FoodQuickFilter.expiring,
        icon: Icons.schedule_outlined,
        label: l10n.foodFilterExpiringSoon,
      ),
      (
        value: FoodQuickFilter.expired,
        icon: Icons.event_busy_outlined,
        label: l10n.foodFilterExpired,
      ),
      (
        value: FoodQuickFilter.lowStock,
        icon: Icons.trending_down_outlined,
        label: l10n.foodFilterLowStock,
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        children: <Widget>[
          for (var index = 0; index < entries.length; index++) ...<Widget>[
            ChoiceChip(
              avatar: Icon(entries[index].icon, size: 18),
              label: Text(entries[index].label),
              selected: selected == entries[index].value,
              onSelected: enabled
                  ? (_) => onSelected(entries[index].value)
                  : null,
              showCheckmark: false,
              labelPadding: const EdgeInsetsDirectional.only(
                start: HoomiSpacing.xs,
                end: HoomiSpacing.xs,
              ),
            ),
            if (index != entries.length - 1)
              const SizedBox(width: HoomiSpacing.sm),
          ],
        ],
      ),
    );
  }
}
