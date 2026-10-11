import 'package:flutter/material.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class RecipeIngredientRow extends StatelessWidget {
  const RecipeIngredientRow({super.key, required this.ingredient});

  final RecipeIngredientOut ingredient;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final quantity = NumberFormat.decimalPattern(
      locale,
    ).format(ingredient.quantity);

    final presentation = switch (ingredient.availabilityStatus) {
      'available' => (
        color: colors.success,
        icon: Icons.check_circle_outline_rounded,
        label: l10n.recipeDetailIngredientAvailable,
      ),
      'partial' => (
        color: colors.warning,
        icon: Icons.timelapse_rounded,
        label: l10n.recipeDetailIngredientPartial,
      ),
      _ => (
        color: colors.danger,
        icon: Icons.error_outline_rounded,
        label: l10n.recipeDetailIngredientMissing,
      ),
    };

    final linkedName =
        ingredient.foodItem?.name ?? ingredient.suppliesItem?.name;
    final amount = ingredient.unit.trim().isEmpty
        ? quantity
        : '$quantity ${ingredient.unit}';

    return Semantics(
      container: true,
      label: '${ingredient.name}, ${presentation.label}, $amount',
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(color: presentation.color, width: 4),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.sm,
              HoomiSpacing.sm,
              HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        ingredient.name,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Flexible(
                      child: Text(
                        amount,
                        textAlign: TextAlign.end,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.inkSoft,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _StatusLabel(
                      icon: presentation.icon,
                      label: presentation.label,
                      color: presentation.color,
                    ),
                    if (ingredient.optional)
                      _StatusLabel(
                        icon: Icons.info_outline_rounded,
                        label: l10n.recipeDetailIngredientOptional,
                        color: colors.inkMuted,
                      ),
                    if (linkedName != null && linkedName.isNotEmpty)
                      _StatusLabel(
                        icon: ingredient.foodItem != null
                            ? Icons.restaurant_outlined
                            : Icons.inventory_2_outlined,
                        label: linkedName,
                        color: colors.info,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 220),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
