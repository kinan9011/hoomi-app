import 'package:flutter/material.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

/// Localized short label for a stored recipe unit ("grams" → "g"). Legacy
/// free-text units are shown as stored.
String recipeUnitLabel(AppLocalizations l10n, String unit) {
  final value = unit.trim();
  if (value.isEmpty) return '';
  final known = recipePantryUnit(value);
  return known == null ? value : l10n.foodUnitName(known.name);
}

/// The [PantryUnit] a stored unit string maps to, or null for free text.
/// Shopping items only accept these units.
PantryUnit? recipePantryUnit(String unit) {
  final value = unit.trim();
  for (final candidate in PantryUnit.values) {
    if (candidate.toJson() == value || candidate.name == value) {
      return candidate;
    }
  }
  return null;
}

/// Locale-aware quantity with at most two decimals ("1,5" in German).
String formatRecipeQuantity(num value, String localeTag) {
  final format = NumberFormat.decimalPattern(localeTag)
    ..maximumFractionDigits = 2;
  return format.format(value);
}

/// "1,5 kg" — quantity and localized unit; omits a zero quantity
/// ("to taste" ingredients).
String formatRecipeAmount(
  AppLocalizations l10n,
  String localeTag,
  num quantity,
  String unit,
) {
  final unitLabel = recipeUnitLabel(l10n, unit);
  if (quantity <= 0) return unitLabel;
  final qty = formatRecipeQuantity(quantity, localeTag);
  return unitLabel.isEmpty ? qty : '$qty $unitLabel';
}

/// [formatRecipeAmount] for servings scaled by [scale]. An amount that is
/// not a number ("handful", stored with quantity 0) keeps its text and gets
/// the factor appended like the design ("handful ×1.5"), never NaN.
String scaledRecipeAmount(
  AppLocalizations l10n,
  String localeTag,
  num quantity,
  String unit,
  double scale,
) {
  final amount = formatRecipeAmount(l10n, localeTag, quantity * scale, unit);
  if (quantity > 0 || amount.isEmpty || (scale - 1).abs() < 0.001) {
    return amount;
  }
  final factor = formatRecipeQuantity((scale * 10).round() / 10, localeTag);
  return '$amount ×$factor';
}

/// One ingredient on the recipe detail screen: name, (scaled) amount, pantry
/// availability and the linked pantry item with its stock.
///
/// When [checked] is non-null the row is in cooking mode and shows a
/// checkbox; [onTap] then toggles it.
class RecipeIngredientRow extends StatelessWidget {
  const RecipeIngredientRow({
    super.key,
    required this.ingredient,
    this.scale = 1,
    this.checked,
    this.onTap,
    this.tapHint,
    this.trailing,
    this.showPantryStatus = true,
  });

  final RecipeIngredientOut ingredient;

  /// Servings multiplier applied to the displayed quantity.
  final double scale;
  final bool? checked;
  final VoidCallback? onTap;

  /// Screen-reader hint describing what [onTap] does.
  final String? tapHint;
  final Widget? trailing;

  /// False when no pantry module is usable: the availability and the linked
  /// stock are hidden, like the readiness badge and banner.
  final bool showPantryStatus;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = recipeIngredientStatusPresentation(
      ingredient.availabilityStatus,
      colors,
      l10n,
    );
    final amount = scaledRecipeAmount(
      l10n,
      locale,
      ingredient.quantity,
      ingredient.unit,
      scale,
    );
    final stockLabel = showPantryStatus ? _stockLabel(l10n, locale) : null;
    final isChecked = checked ?? false;
    final nameStyle = textTheme.bodyLarge?.copyWith(
      color: isChecked ? colors.inkMuted : colors.ink,
      fontWeight: FontWeight.w600,
      decoration: isChecked ? TextDecoration.lineThrough : null,
    );

    final semanticsLabel = [
      ingredient.name,
      if (amount.isNotEmpty) amount,
      if (showPantryStatus) status.label,
      if (ingredient.optional) l10n.recipeDetailIngredientOptional,
      ?stockLabel,
    ].join(', ');

    final leading = checked != null
        ? Checkbox(value: isChecked, onChanged: (_) => onTap?.call())
        : Padding(
            padding: const EdgeInsetsDirectional.only(
              start: HoomiSpacing.sm,
              end: HoomiSpacing.md,
            ),
            child: showPantryStatus
                ? Icon(status.icon, size: 22, color: status.color)
                : Icon(
                    Icons.fiber_manual_record_rounded,
                    size: 10,
                    color: colors.inkMuted,
                  ),
          );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(ingredient.name, style: nameStyle)),
            if (amount.isNotEmpty) ...[
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: Text(
                  amount,
                  textAlign: TextAlign.end,
                  style: textTheme.bodyLarge?.copyWith(
                    color: isChecked ? colors.inkMuted : colors.inkSoft,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ],
        ),
        if (!isChecked) ...[
          const SizedBox(height: 2),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (showPantryStatus)
                _StatusLabel(label: status.label, color: status.color),
              if (ingredient.optional)
                _StatusLabel(
                  label: l10n.recipeDetailIngredientOptional,
                  color: colors.inkMuted,
                ),
              if (stockLabel != null)
                _StatusLabel(
                  icon: ingredient.suppliesItem != null
                      ? Icons.inventory_2_outlined
                      : Icons.kitchen_outlined,
                  label: stockLabel,
                  color: colors.inkSoft,
                ),
            ],
          ),
        ],
      ],
    );

    return Semantics(
      container: true,
      button: onTap != null && checked == null,
      checked: checked,
      label: semanticsLabel,
      hint: tapHint,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Row(
                children: [
                  ExcludeSemantics(child: leading),
                  Expanded(child: ExcludeSemantics(child: content)),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// "Flour · 2 kg" — the linked pantry item and what is in stock.
  String? _stockLabel(AppLocalizations l10n, String locale) {
    final food = ingredient.foodItem;
    final supplies = ingredient.suppliesItem;
    final name = food?.name ?? supplies?.name;
    if (name == null || name.isEmpty) return null;
    final quantity = food?.quantity ?? supplies?.quantity ?? 0;
    final unit = food?.unit ?? supplies?.unit ?? '';
    final stock = formatRecipeAmount(l10n, locale, quantity, unit);
    return quantity > 0 && stock.isNotEmpty ? '$name · $stock' : name;
  }
}

/// Color, icon and label for a backend ingredient availability status
/// (`available`, `missing`, `unit-mismatch`, `unlinked`).
({Color color, IconData icon, String label}) recipeIngredientStatusPresentation(
  String status,
  HoomiColors colors,
  AppLocalizations l10n,
) {
  return switch (status) {
    'available' => (
      color: colors.success,
      icon: Icons.check_circle_rounded,
      label: l10n.recipeDetailInPantry,
    ),
    'missing' => (
      color: colors.warning,
      icon: Icons.remove_shopping_cart_rounded,
      label: l10n.recipeDetailNotAtHome,
    ),
    'unit-mismatch' => (
      color: colors.warning,
      icon: Icons.sync_problem_rounded,
      label: l10n.recipeDetailIngredientUnitMismatch,
    ),
    'partial' => (
      color: colors.warning,
      icon: Icons.timelapse_rounded,
      label: l10n.recipeDetailIngredientPartial,
    ),
    _ => (
      color: colors.inkMuted,
      icon: Icons.link_off_rounded,
      label: l10n.recipeDetailIngredientUnlinked,
    ),
  };
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel({required this.label, required this.color, this.icon});

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
    final glyph = icon;
    if (glyph == null) return text;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(glyph, size: 14, color: color),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(child: text),
      ],
    );
  }
}
