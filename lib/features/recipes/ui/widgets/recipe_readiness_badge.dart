import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class RecipeReadinessBadge extends StatelessWidget {
  const RecipeReadinessBadge({super.key, required this.readiness});

  final RecipeReadiness readiness;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final presentation = switch (readiness.status) {
      RecipeReadinessStatus.ready => (
        background: colors.success.withValues(alpha: 0.12),
        foreground: colors.success,
        icon: Icons.check_circle_outline_rounded,
        label: l10n.recipeReadinessReady,
      ),
      RecipeReadinessStatus.partial => (
        background: colors.warning.withValues(alpha: 0.12),
        foreground: colors.warning,
        icon: Icons.timelapse_rounded,
        label: l10n.recipeReadinessPartial,
      ),
      RecipeReadinessStatus.missing => (
        background: colors.danger.withValues(alpha: 0.12),
        foreground: colors.danger,
        icon: Icons.error_outline_rounded,
        label: l10n.recipeReadinessMissing,
      ),
      RecipeReadinessStatus.needsLinking => (
        background: colors.info.withValues(alpha: 0.12),
        foreground: colors.info,
        icon: Icons.link_off_rounded,
        label: l10n.recipeReadinessNeedsLinking,
      ),
    };

    return Semantics(
      label: l10n.recipeReadinessBadgeText(
        readiness.availableCount,
        readiness.requiredCount,
      ),
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: presentation.background,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
              vertical: HoomiSpacing.xs,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  presentation.icon,
                  size: 16,
                  color: presentation.foreground,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 180),
                  child: Text(
                    presentation.label,
                    style: textTheme.labelMedium?.copyWith(
                      color: presentation.foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  '${readiness.availableCount}/${readiness.requiredCount}',
                  style: textTheme.labelMedium?.copyWith(
                    color: presentation.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
