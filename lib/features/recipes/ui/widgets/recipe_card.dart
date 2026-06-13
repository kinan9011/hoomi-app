import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart' show HoomiColors;
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_card.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_readiness_badge.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe, required this.onTap});

  final RecipeOutSummary recipe;
  final VoidCallback onTap;

  Widget _imageFallback(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      color: colors.surfaceAlt,
      child: Icon(Icons.image_outlined, color: colors.inkMuted),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: recipe.name,
      child: HoomiCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(HoomiSpacing.radiusMd),
                      topRight: Radius.circular(HoomiSpacing.radiusMd),
                    ),
                    child: recipe.coverUrl != null
                        ? HoomiNetworkImage(
                            url: recipe.coverUrl!,
                            thumbWidth: 600,
                            thumbQuality: 85,
                          )
                        : _imageFallback(context),
                  ),
                ),
                if (recipe.readiness != null)
                  Positioned(
                    top: HoomiSpacing.xs,
                    right: HoomiSpacing.xs,
                    child: RecipeReadinessBadge(readiness: recipe.readiness!),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                recipe.name,
                style: textTheme.titleLarge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
