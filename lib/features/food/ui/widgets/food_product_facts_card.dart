import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

/// Brand, package size, allergens, Nutri-Score and per-100 g nutrition of a
/// food item (FB3) — usually copied from a barcode lookup.
class FoodProductFactsCard extends StatelessWidget {
  const FoodProductFactsCard({super.key, required this.item});

  final FoodItemOut item;

  /// Whether [item] has any fact worth a card.
  static bool hasFacts(FoodItemOut item) =>
      item.brand.trim().isNotEmpty ||
      item.packageSize.trim().isNotEmpty ||
      item.allergens.isNotEmpty ||
      _grade(item.nutriScore) != null ||
      !item.nutrimentsPer100g.isEmpty;

  static String? _grade(String value) {
    final grade = value.trim().toLowerCase();
    return 'abcde'.contains(grade) && grade.length == 1 ? grade : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final grade = _grade(item.nutriScore);
    final brand = item.brand.trim();
    final packageSize = item.packageSize.trim();
    final labelStyle = textTheme.labelLarge?.copyWith(
      color: colors.inkSoft,
      fontWeight: FontWeight.w600,
    );

    final sections = <Widget>[
      if (brand.isNotEmpty || packageSize.isNotEmpty || grade != null)
        Wrap(
          spacing: HoomiSpacing.lg,
          runSpacing: HoomiSpacing.md,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (brand.isNotEmpty)
              _Fact(label: l10n.foodBrandLabel, value: brand),
            if (packageSize.isNotEmpty)
              _Fact(label: l10n.foodPackageSizeLabel, value: packageSize),
            if (grade != null) _NutriScoreBadge(grade: grade),
          ],
        ),
      if (item.allergens.isNotEmpty)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.foodDetailAllergensLabel, style: labelStyle),
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.xs,
              children: [
                for (final allergen in item.allergens)
                  HoomiMetaChip(
                    icon: Icons.warning_amber_rounded,
                    label: _allergenLabel(allergen),
                    color: colors.warning,
                  ),
              ],
            ),
          ],
        ),
      if (!item.nutrimentsPer100g.isEmpty)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.foodDetailNutritionPer100g, style: labelStyle),
            const SizedBox(height: HoomiSpacing.xs),
            _NutritionTable(nutriments: item.nutrimentsPer100g),
          ],
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.foodDetailProductFactsSection),
        GlassCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, section) in sections.indexed) ...[
                if (i > 0) const SizedBox(height: HoomiSpacing.md),
                section,
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// OpenFoodFacts tags ("en:" already stripped), e.g. "gluten-free".
  static String _allergenLabel(String tag) {
    final text = tag.replaceAll(RegExp(r'[-_]+'), ' ').trim();
    return text.isEmpty ? tag : text[0].toUpperCase() + text.substring(1);
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: textTheme.labelLarge?.copyWith(
              color: colors.inkSoft,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _NutriScoreBadge extends StatelessWidget {
  const _NutriScoreBadge({required this.grade});

  final String grade;

  // Official Nutri-Score colours, A (best) to E.
  static const _tones = {
    'a': (Color(0xFF038141), Colors.white),
    'b': (Color(0xFF85BB2F), Color(0xFF1B1B1B)),
    'c': (Color(0xFFFECB02), Color(0xFF1B1B1B)),
    'd': (Color(0xFFEE8100), Colors.white),
    'e': (Color(0xFFE63E11), Colors.white),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final (background, foreground) = _tones[grade]!;
    final letter = grade.toUpperCase();

    return Semantics(
      container: true,
      label: l10n.foodDetailNutriScoreSemantics(letter),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              l10n.foodDetailNutriScoreLabel,
              style: textTheme.labelLarge?.copyWith(
                color: colors.inkSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Text(
              letter,
              style: textTheme.titleMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionTable extends StatelessWidget {
  const _NutritionTable({required this.nutriments});

  final FoodNutriments nutriments;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final number = NumberFormat(
      '#,##0.##',
      Localizations.localeOf(context).toString(),
    );
    String grams(double value) => l10n.foodNutrientGrams(number.format(value));

    final rows = <(String, String?, bool)>[
      (
        l10n.foodNutrientEnergy,
        nutriments.energyKcal == null
            ? null
            : l10n.foodNutrientKcal(number.format(nutriments.energyKcal)),
        false,
      ),
      (l10n.foodNutrientFat, _map(nutriments.fat, grams), false),
      (
        l10n.foodNutrientSaturatedFat,
        _map(nutriments.saturatedFat, grams),
        true,
      ),
      (
        l10n.foodNutrientCarbohydrates,
        _map(nutriments.carbohydrates, grams),
        false,
      ),
      (l10n.foodNutrientSugars, _map(nutriments.sugars, grams), true),
      (l10n.foodNutrientFiber, _map(nutriments.fiber, grams), false),
      (l10n.foodNutrientProteins, _map(nutriments.proteins, grams), false),
      (l10n.foodNutrientSalt, _map(nutriments.salt, grams), false),
    ].where((row) => row.$2 != null).toList(growable: false);

    return Column(
      children: [
        for (var i = 0; i < rows.length; i++)
          MergeSemantics(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              decoration: i == 0
                  ? null
                  : BoxDecoration(
                      border: Border(
                        top: BorderSide(color: colors.hairlineSoft),
                      ),
                    ),
              child: Row(
                children: [
                  if (rows[i].$3) const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    flex: 3,
                    child: Text(
                      rows[i].$1,
                      style: textTheme.bodyMedium?.copyWith(
                        color: rows[i].$3 ? colors.inkSoft : colors.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Flexible(
                    flex: 2,
                    child: Text(
                      rows[i].$2!,
                      textAlign: TextAlign.end,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.ink,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  static String? _map(double? value, String Function(double) format) =>
      value == null ? null : format(value);
}
