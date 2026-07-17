import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_card.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe, required this.onTap});

  final RecipeOutSummary recipe;
  final VoidCallback onTap;

  String _sourceLabel(AppLocalizations l10n) {
    // RecipeOutSummary doesn't expose sourceType; default to manual in cards.
    return l10n.recipeSourceManual;
  }

  String _readinessLabel(AppLocalizations l10n) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return l10n.recipeReadinessReady;
      case RecipeReadinessStatus.partial:
        return l10n.recipeReadinessPartial;
      case RecipeReadinessStatus.missing:
        return l10n.recipeReadinessMissing;
      case RecipeReadinessStatus.needsLinking:
        return l10n.recipeReadinessNeedsLinking;
      default:
        return l10n.recipeReadinessReady;
    }
  }

  Color _readinessBg(HoomiColors colors) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return colors.success.withValues(alpha: 0.12);
      case RecipeReadinessStatus.partial:
        return colors.warning.withValues(alpha: 0.12);
      case RecipeReadinessStatus.missing:
        return colors.danger.withValues(alpha: 0.12);
      case RecipeReadinessStatus.needsLinking:
        return colors.info.withValues(alpha: 0.12);
      default:
        return colors.surfaceAlt;
    }
  }

  Color _readinessFg(HoomiColors colors) {
    switch (recipe.readiness?.status) {
      case RecipeReadinessStatus.ready:
        return colors.success;
      case RecipeReadinessStatus.partial:
        return colors.warning;
      case RecipeReadinessStatus.missing:
        return colors.danger;
      case RecipeReadinessStatus.needsLinking:
        return colors.info;
      default:
        return colors.inkSoft;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final coverage = recipe.readiness?.coveragePercent.toInt() ?? 0;
    final missing = recipe.readiness?.missingCount ?? 0;

    return Semantics(
      label: recipe.name,
      child: HoomiCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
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
                        : Container(
                            color: colors.surfaceAlt,
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: colors.inkMuted,
                            ),
                          ),
                  ),
                ),
                if (recipe.readiness != null)
                  Positioned(
                    top: HoomiSpacing.xs,
                    right: HoomiSpacing.xs,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _readinessBg(colors),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        _readinessLabel(l10n),
                        style: textTheme.labelSmall?.copyWith(
                          color: _readinessFg(colors),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    recipe.name,
                    style: textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceAlt,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusXs,
                          ),
                        ),
                        child: Text(
                          _sourceLabel(l10n),
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.inkSoft,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (recipe.readiness != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.recipeCoverageLabel(coverage),
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.ink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          l10n.recipeMissingLabel(missing),
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                      child: LinearProgressIndicator(
                        value: (coverage / 100).clamp(0.0, 1.0),
                        minHeight: 4,
                        backgroundColor: colors.surfaceAlt,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          colors.accent,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
