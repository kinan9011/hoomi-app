import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeStepRow extends StatelessWidget {
  const RecipeStepRow({super.key, required this.step});

  final RecipeStepOut step;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: colors.accentSoft,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${step.position}',
                style: textTheme.titleMedium?.copyWith(
                  color: colors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (step.title.isNotEmpty)
                  Text(step.title, style: textTheme.titleLarge),
                Text(step.body, style: textTheme.bodyLarge),
                if (step.durationMinutes > 0)
                  Text(
                    '${step.durationMinutes} min',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: colors.inkSoft),
                  ),
              ],
            ),
          ),
          if (step.imagePath.isNotEmpty)
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(HoomiSpacing.radiusMd),
              child: Image.network(
                step.imagePath,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                errorBuilder: (ctx, e, s) =>
                    const SizedBox(width: 48, height: 48),
              ),
            ),
        ],
      ),
    );
  }
}
