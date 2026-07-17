import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeIngredientRow extends StatelessWidget {
  const RecipeIngredientRow({super.key, required this.ingredient});

  final RecipeIngredientOut ingredient;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final Color borderColor;
    if (ingredient.availabilityStatus == 'available') {
      borderColor = colors.success;
    } else if (ingredient.availabilityStatus == 'partial') {
      borderColor = colors.warning;
    } else {
      borderColor = colors.danger;
    }

    return Container(
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: borderColor, width: 4)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ingredient.name, style: textTheme.bodyLarge),
                if (ingredient.optional)
                  Text(
                    'Optional',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                if (ingredient.foodItem != null ||
                    ingredient.suppliesItem != null) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        ingredient.foodItem != null
                            ? Icons.restaurant_outlined
                            : Icons.inventory_2_outlined,
                        size: 12,
                        color: colors.info,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          ingredient.foodItem?.name ??
                              ingredient.suppliesItem?.name ??
                              '',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.info,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Text(
            // ponytail: divergence #10 — requiredQuantity mirrors quantity server-side; display quantity only
            '${ingredient.quantity} ${ingredient.unit}',
            style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
        ],
      ),
    );
  }
}
