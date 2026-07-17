import 'package:flutter/material.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeReadinessBadge extends StatelessWidget {
  const RecipeReadinessBadge({super.key, required this.readiness});

  final RecipeReadiness readiness;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final ratio = readiness.requiredCount == 0
        ? 1.0
        : readiness.availableCount / readiness.requiredCount;

    final Color bg;
    final Color textColor;
    if (ratio >= 0.80) {
      bg = colors.success.withValues(alpha: 0.12);
      textColor = colors.success;
    } else if (ratio >= 0.40) {
      bg = colors.warning.withValues(alpha: 0.12);
      textColor = colors.warning;
    } else {
      bg = colors.danger.withValues(alpha: 0.12);
      textColor = colors.danger;
    }

    return Semantics(
      label:
          'Readiness: ${readiness.availableCount} of ${readiness.requiredCount} ingredients available',
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          '${readiness.availableCount}/${readiness.requiredCount}',
          style: textTheme.titleMedium?.copyWith(color: textColor),
        ),
      ),
    );
  }
}
