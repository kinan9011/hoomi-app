import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

/// Wrap of suggestion cards for seasonal item recommendations.
class ShoppingSeasonalGrid extends StatelessWidget {
  const ShoppingSeasonalGrid({super.key, required this.seasonal});

  final ShoppingSeasonalSuggestions seasonal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (seasonal.suggestions.isEmpty) {
      return Center(
        child: Text(
          'No seasonal suggestions.',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: colors.inkMuted,
          ),
        ),
      );
    }

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: seasonal.suggestions.map((s) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Text(
              '${s.season}: ${s.itemName}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
