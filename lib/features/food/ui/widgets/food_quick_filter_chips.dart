import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import 'food_list_enums.dart';

export 'food_list_enums.dart' show FoodQuickFilter;

class FoodQuickFilterChips extends StatelessWidget {
  const FoodQuickFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final FoodQuickFilter selected;
  final ValueChanged<FoodQuickFilter> onSelected;

  static const _entries = FoodQuickFilter.values;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        children: [
          for (final f in _entries) ...[
            ChoiceChip(
              label: Text(_labelFor(f)),
              selected: selected == f,
              onSelected: (_) => onSelected(f),
            ),
            const SizedBox(width: HoomiSpacing.sm),
          ],
        ],
      ),
    );
  }

  String _labelFor(FoodQuickFilter f) {
    switch (f) {
      case FoodQuickFilter.all:
        return 'All';
      case FoodQuickFilter.expiring:
        return 'Expiring';
      case FoodQuickFilter.fresh:
        return 'Fresh';
      case FoodQuickFilter.lowStock:
        return 'Low stock';
    }
  }
}
