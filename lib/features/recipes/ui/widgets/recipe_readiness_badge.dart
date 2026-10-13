import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Colors, icon and label for a [RecipeReadinessStatus].
///
/// Single source of truth shared by [RecipeReadinessBadge] (detail screen)
/// and the recipe list cards so the two never drift apart.
@immutable
class RecipeReadinessPresentation {
  const RecipeReadinessPresentation({
    required this.background,
    required this.foreground,
    required this.icon,
    required this.label,
  });

  final Color background;
  final Color foreground;
  final IconData icon;
  final String label;

  factory RecipeReadinessPresentation.of(
    RecipeReadinessStatus? status,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    return switch (status) {
      RecipeReadinessStatus.ready => RecipeReadinessPresentation(
        background: colors.success.withValues(alpha: 0.12),
        foreground: colors.success,
        icon: Icons.check_circle_outline_rounded,
        label: l10n.recipeReadinessReady,
      ),
      RecipeReadinessStatus.partial => RecipeReadinessPresentation(
        background: colors.warning.withValues(alpha: 0.12),
        foreground: colors.warning,
        icon: Icons.timelapse_rounded,
        label: l10n.recipeReadinessPartial,
      ),
      RecipeReadinessStatus.missing => RecipeReadinessPresentation(
        background: colors.danger.withValues(alpha: 0.12),
        foreground: colors.danger,
        icon: Icons.error_outline_rounded,
        label: l10n.recipeReadinessMissing,
      ),
      RecipeReadinessStatus.needsLinking => RecipeReadinessPresentation(
        background: colors.info.withValues(alpha: 0.12),
        foreground: colors.info,
        icon: Icons.link_off_rounded,
        label: l10n.recipeReadinessNeedsLinking,
      ),
      null => RecipeReadinessPresentation(
        background: colors.surfaceAlt,
        foreground: colors.inkSoft,
        icon: Icons.info_outline_rounded,
        label: '',
      ),
    };
  }
}

class RecipeReadinessBadge extends StatelessWidget {
  const RecipeReadinessBadge({super.key, required this.readiness});

  final RecipeReadiness readiness;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final presentation = RecipeReadinessPresentation.of(
      readiness.status,
      colors,
      l10n,
    );
    final labelStyle = textTheme.labelMedium?.copyWith(
      color: presentation.foreground,
      fontWeight: FontWeight.w700,
    );

    return Semantics(
      label:
          '${presentation.label}, '
          '${l10n.recipeReadinessBadgeText(readiness.availableCount, readiness.requiredCount)}',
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
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: Text(
                      presentation.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: labelStyle,
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  '${readiness.availableCount}/${readiness.requiredCount}',
                  style: labelStyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
