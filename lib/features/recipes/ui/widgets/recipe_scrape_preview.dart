import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';

/// Editable preview of a scraped recipe before it is imported.
class RecipeScrapePreview extends StatefulWidget {
  const RecipeScrapePreview({
    super.key,
    required this.scrapeResult,
    this.onChanged,
  });

  final RecipeScrapeResponse scrapeResult;
  final ValueChanged<RecipeScrapeResponse>? onChanged;

  @override
  State<RecipeScrapePreview> createState() => _RecipeScrapePreviewState();
}

class _RecipeScrapePreviewState extends State<RecipeScrapePreview> {
  static const _units = [
    'pieces',
    'grams',
    'kg',
    'ml',
    'liters',
    'oz',
    'lbs',
    'cup',
    'tbsp',
    'tsp',
    'fl_oz',
    'mg',
    'pinch',
    'dash',
    'bunch',
    'slice',
    'clove',
    'can',
    'package',
    'stick',
    'handful',
  ];

  late RecipeScrapeResponse _state;
  final _newTagCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _state = widget.scrapeResult;
  }

  @override
  void didUpdateWidget(covariant RecipeScrapePreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.scrapeResult, widget.scrapeResult)) {
      _state = widget.scrapeResult;
    }
  }

  @override
  void dispose() {
    _newTagCtrl.dispose();
    super.dispose();
  }

  void _emit() {
    widget.onChanged?.call(_state);
  }

  RecipeScrapeResponse _copyWith({
    List<ScrapedIngredient>? ingredients,
    List<String>? tags,
  }) {
    return RecipeScrapeResponse(
      recipe: ScrapedRecipeData(
        name: _state.recipe.name,
        description: _state.recipe.description,
        servings: _state.recipe.servings,
        prepTime: _state.recipe.prepTime,
        cookTime: _state.recipe.cookTime,
        instructions: _state.recipe.instructions,
        categoryId: _state.recipe.categoryId,
        notes: _state.recipe.notes,
        cuisine: _state.recipe.cuisine,
        calories: _state.recipe.calories,
        nutrition: _state.recipe.nutrition,
        sourceUrl: _state.recipe.sourceUrl,
        sourceType: _state.recipe.sourceType,
        ingredients: ingredients ?? _state.recipe.ingredients,
        steps: _state.recipe.steps,
      ),
      imageUrl: _state.imageUrl,
      partial: _state.partial,
      tags: tags ?? _state.tags,
    );
  }

  void _addIngredient() {
    final ingredients = List<ScrapedIngredient>.from(
      _state.recipe.ingredients ?? const <ScrapedIngredient>[],
    )..add(ScrapedIngredient(quantity: 1, unit: 'pieces', name: ''));
    setState(() => _state = _copyWith(ingredients: ingredients));
    _emit();
  }

  void _updateIngredient(
      int index, {
        num? quantity,
        String? unit,
        String? name,
      }) {
    final ingredients = List<ScrapedIngredient>.from(
      _state.recipe.ingredients ?? const <ScrapedIngredient>[],
    );
    final current = ingredients[index];
    ingredients[index] = ScrapedIngredient(
      quantity: quantity ?? current.quantity,
      unit: unit ?? current.unit,
      name: name ?? current.name,
    );
    _state = _copyWith(ingredients: ingredients);
    _emit();
  }

  void _removeIngredient(int index) {
    final ingredients = List<ScrapedIngredient>.from(
      _state.recipe.ingredients ?? const <ScrapedIngredient>[],
    )..removeAt(index);
    setState(() => _state = _copyWith(ingredients: ingredients));
    _emit();
  }

  void _addTag(String value) {
    final tag = value.trim();
    if (tag.isEmpty) return;

    final tags = List<String>.from(_state.tags ?? const <String>[]);
    if (tags.contains(tag)) return;
    tags.add(tag);
    setState(() => _state = _copyWith(tags: tags));
    _emit();
  }

  void _removeTag(int index) {
    final tags = List<String>.from(_state.tags ?? const <String>[])
      ..removeAt(index);
    setState(() => _state = _copyWith(tags: tags));
    _emit();
  }


  String _normalizeDigits(String value) {
    const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
    const easternArabic = '۰۱۲۳۴۵۶۷۸۹';
    final buffer = StringBuffer();
    for (final rune in value.runes) {
      final character = String.fromCharCode(rune);
      final arabicIndex = arabicIndic.indexOf(character);
      if (arabicIndex >= 0) {
        buffer.write(arabicIndex);
        continue;
      }
      final easternIndex = easternArabic.indexOf(character);
      if (easternIndex >= 0) {
        buffer.write(easternIndex);
        continue;
      }
      buffer.write(character);
    }
    return buffer.toString();
  }

  num? _parseQuantity(String raw) {
    var normalized = _normalizeDigits(raw.trim())
        .replaceAll('٬', '')
        .replaceAll('٫', '.')
        .replaceAll(' ', '');
    if (normalized.isEmpty) return null;

    final languageCode = Localizations.localeOf(context).languageCode;
    if (languageCode == 'de') {
      normalized = normalized.replaceAll('.', '').replaceAll(',', '.');
    } else if (languageCode == 'ar') {
      normalized = normalized.replaceAll(',', '.');
    } else {
      normalized = normalized.replaceAll(',', '');
    }
    return num.tryParse(normalized);
  }

  String _localizedUnit(AppLocalizations l10n, String unit) {
    final localizationKey = switch (unit) {
      'pieces' => 'piece',
      'grams' => 'gram',
      'kg' => 'kilogram',
      'ml' => 'milliliter',
      'liters' => 'liter',
      'oz' => 'ounce',
      'lbs' => 'pound',
      'tbsp' => 'tablespoon',
      'tsp' => 'teaspoon',
      'fl_oz' => 'fluidOunce',
      'mg' => 'milligram',
      _ => unit,
    };
    return l10n.foodUnitName(localizationKey);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final tags = _state.tags ?? const <String>[];
    final ingredients =
        _state.recipe.ingredients ?? const <ScrapedIngredient>[];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: colors.info.withValues(alpha: 0.35),
        ),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_state.partial) ...[
            Container(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: colors.warning.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                border: Border.all(
                  color: colors.warning.withValues(alpha: 0.32),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 20,
                    color: colors.warning,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.recipeCreatePreviewPartialWarning,
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.warning,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.recipeCreatePreviewPartialBody,
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          if (_state.imageUrl.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: HoomiNetworkImage(
                  url: _state.imageUrl,
                  width: double.infinity,
                  thumbWidth: 800,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          Text(
            _state.recipe.name,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (_state.recipe.description?.trim().isNotEmpty ?? false) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              _state.recipe.description!,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ],
          const SizedBox(height: HoomiSpacing.xl),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.recipeDetailIngredients,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton.icon(
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.recipeCreatePickIngredient),
                onPressed: _addIngredient,
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (ingredients.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Text(
                l10n.recipeDetailIngredientsEmpty,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
              ),
            )
          else
            for (var index = 0; index < ingredients.length; index++)
              Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                child: _IngredientEditor(
                  key: ValueKey(
                    'ingredient-${ingredients.length}-$index-${ingredients[index].name}',
                  ),
                  ingredient: ingredients[index],
                  units: _units,
                  unitLabel: (unit) => _localizedUnit(l10n, unit),
                  quantityLabel: l10n.recipeCreateIngredientQty,
                  unitFieldLabel: l10n.recipeCreateIngredientUnit,
                  nameLabel: l10n.recipeCreateIngredientName,
                  quantityNumberError: l10n.recipeCreateValidationNumber,
                  quantityNonNegativeError:
                  l10n.recipeCreateValidationNonNegative,
                  removeTooltip: l10n.recipeCreateRemoveIngredient,
                  parseQuantity: _parseQuantity,
                  onQuantityChanged: (value) =>
                      _updateIngredient(index, quantity: value),
                  onUnitChanged: (value) =>
                      _updateIngredient(index, unit: value),
                  onNameChanged: (value) =>
                      _updateIngredient(index, name: value),
                  onRemove: () => _removeIngredient(index),
                ),
              ),
          const SizedBox(height: HoomiSpacing.lg),
          Text(
            l10n.recipeCreateTagChip,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (var index = 0; index < tags.length; index++)
                InputChip(
                  label: Text(tags[index]),
                  onDeleted: () => _removeTag(index),
                ),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 240),
                child: TextField(
                  controller: _newTagCtrl,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.recipeCreateTagAdd,
                  ),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (value) {
                    _addTag(value);
                    _newTagCtrl.clear();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IngredientEditor extends StatelessWidget {
  const _IngredientEditor({
    super.key,
    required this.ingredient,
    required this.units,
    required this.unitLabel,
    required this.quantityLabel,
    required this.unitFieldLabel,
    required this.nameLabel,
    required this.quantityNumberError,
    required this.quantityNonNegativeError,
    required this.removeTooltip,
    required this.parseQuantity,
    required this.onQuantityChanged,
    required this.onUnitChanged,
    required this.onNameChanged,
    required this.onRemove,
  });

  final ScrapedIngredient ingredient;
  final List<String> units;
  final String Function(String unit) unitLabel;
  final String quantityLabel;
  final String unitFieldLabel;
  final String nameLabel;
  final String quantityNumberError;
  final String quantityNonNegativeError;
  final String removeTooltip;
  final num? Function(String value) parseQuantity;
  final ValueChanged<num> onQuantityChanged;
  final ValueChanged<String> onUnitChanged;
  final ValueChanged<String> onNameChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final selectedUnit = units.contains(ingredient.unit)
        ? ingredient.unit
        : 'pieces';

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;
          final quantityField = TextFormField(
            initialValue: ingredient.quantity.toString(),
            decoration: InputDecoration(
              labelText: quantityLabel,
              isDense: true,
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              final parsed = parseQuantity(value ?? '');
              if (parsed == null) return quantityNumberError;
              if (parsed < 0) return quantityNonNegativeError;
              return null;
            },
            onChanged: (value) {
              final parsed = parseQuantity(value);
              if (parsed != null && parsed >= 0) {
                onQuantityChanged(parsed);
              }
            },
          );
          final unitField = DropdownButtonFormField<String>(
            initialValue: selectedUnit,
            decoration: InputDecoration(
              labelText: unitFieldLabel,
              isDense: true,
            ),
            items: [
              for (final unit in units)
                DropdownMenuItem(
                  value: unit,
                  child: Text(
                    unitLabel(unit),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) {
              if (value != null) onUnitChanged(value);
            },
          );
          final nameField = TextFormField(
            initialValue: ingredient.name,
            decoration: InputDecoration(
              labelText: nameLabel,
              isDense: true,
            ),
            textInputAction: TextInputAction.next,
            onChanged: onNameChanged,
          );
          final deleteButton = IconButton(
            icon: Icon(Icons.delete_outline_rounded, color: colors.danger),
            tooltip: removeTooltip,
            onPressed: onRemove,
          );

          if (compact) {
            return Column(
              children: [
                Row(
                  children: [
                    Expanded(child: quantityField),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(child: unitField),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  children: [
                    Expanded(child: nameField),
                    deleteButton,
                  ],
                ),
              ],
            );
          }

          return Row(
            children: [
              Expanded(flex: 2, child: quantityField),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(flex: 3, child: unitField),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(flex: 5, child: nameField),
              deleteButton,
            ],
          );
        },
      ),
    );
  }
}