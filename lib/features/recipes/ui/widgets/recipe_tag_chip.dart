import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeTagChip extends StatelessWidget {
  const RecipeTagChip({super.key, required this.tag});

  final TagOut tag;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Chip(
      label: Text(tag.name, style: textTheme.titleMedium),
      backgroundColor: colors.surfaceAlt,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: HoomiSpacing.xs,
      ),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
    );
  }
}
