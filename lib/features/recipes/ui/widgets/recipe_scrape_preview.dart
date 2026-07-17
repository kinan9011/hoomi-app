import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Editable preview of a scraped recipe. Allows tweaking ingredients, tags,
/// and metadata before importing.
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
  late RecipeScrapeResponse _state;
  final _newTagCtrl = TextEditingController();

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

  @override
  void initState() {
    super.initState();
    _state = widget.scrapeResult;
  }

  void _emit() {
    widget.onChanged?.call(_state);
  }

  void _addIngredient() {
    final list = List<ScrapedIngredient>.from(
      _state.recipe.ingredients ?? const <ScrapedIngredient>[],
    );
    list.add(ScrapedIngredient(quantity: 1, unit: 'pieces', name: ''));
    _state = _copyWith(ingredients: list);
    setState(() {});
    _emit();
  }

  void _removeIngredient(int i) {
    final list = List<ScrapedIngredient>.from(
      _state.recipe.ingredients ?? const <ScrapedIngredient>[],
    );
    list.removeAt(i);
    _state = _copyWith(ingredients: list);
    setState(() {});
    _emit();
  }

  void _addTag(String value) {
    final v = value.trim();
    if (v.isEmpty) return;
    final list = List<String>.from(_state.tags ?? const <String>[]);
    if (!list.contains(v)) list.add(v);
    _state = ScrapedRecipeData == _state.runtimeType
        ? _state
        : RecipeScrapeResponse(
            recipe: _state.recipe,
            imageUrl: _state.imageUrl,
            partial: _state.partial,
            tags: list,
          );
    // ponytail: simpler — re-emit full response with updated tags.
    _state = RecipeScrapeResponse(
      recipe: _state.recipe,
      imageUrl: _state.imageUrl,
      partial: _state.partial,
      tags: list,
    );
    setState(() {});
    _emit();
  }

  void _removeTag(int i) {
    final list = List<String>.from(_state.tags ?? const <String>[]);
    list.removeAt(i);
    _state = RecipeScrapeResponse(
      recipe: _state.recipe,
      imageUrl: _state.imageUrl,
      partial: _state.partial,
      tags: list,
    );
    setState(() {});
    _emit();
  }

  RecipeScrapeResponse _copyWith({List<ScrapedIngredient>? ingredients}) {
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
      tags: _state.tags,
    );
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
          color: colors.info.withValues(alpha: 0.4),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_state.partial)
            Container(
              margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.sm,
                vertical: HoomiSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: colors.warning.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                border: Border.all(
                  color: colors.warning.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 16,
                        color: colors.warning,
                      ),
                      const SizedBox(width: HoomiSpacing.xs),
                      Text(
                        l10n.recipeCreatePreviewPartialWarning,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.recipeCreatePreviewPartialBody,
                    style: textTheme.bodySmall?.copyWith(color: colors.warning),
                  ),
                ],
              ),
            ),
          if (_state.imageUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: HoomiNetworkImage(
                url: _state.imageUrl,
                height: 140,
                width: double.infinity,
                thumbWidth: 400,
              ),
            ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            _state.recipe.name,
            style: textTheme.titleLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (_state.recipe.description != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              _state.recipe.description!,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          if (ingredients.isNotEmpty) ...[
            Text(
              l10n.recipeCreatePickIngredient,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            for (int i = 0; i < ingredients.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                child: Row(
                  children: [
                    SizedBox(
                      width: 56,
                      child: TextFormField(
                        initialValue: ingredients[i].quantity.toString(),
                        decoration: const InputDecoration(isDense: true),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: (v) {
                          final list = List<ScrapedIngredient>.from(
                            ingredients,
                          );
                          list[i] = ScrapedIngredient(
                            quantity: num.tryParse(v) ?? 0,
                            unit: list[i].unit,
                            name: list[i].name,
                          );
                          _state = _copyWith(ingredients: list);
                          _emit();
                        },
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    SizedBox(
                      width: 96,
                      child: DropdownButtonFormField<String>(
                        initialValue: _units.contains(ingredients[i].unit)
                            ? ingredients[i].unit
                            : 'pieces',
                        decoration: const InputDecoration(isDense: true),
                        items: _units
                            .map(
                              (u) => DropdownMenuItem(value: u, child: Text(u)),
                            )
                            .toList(),
                        onChanged: (v) {
                          final list = List<ScrapedIngredient>.from(
                            ingredients,
                          );
                          list[i] = ScrapedIngredient(
                            quantity: list[i].quantity,
                            unit: v ?? 'pieces',
                            name: list[i].name,
                          );
                          _state = _copyWith(ingredients: list);
                          _emit();
                        },
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: TextFormField(
                        initialValue: ingredients[i].name,
                        decoration: const InputDecoration(
                          isDense: true,
                          hintText: 'Name',
                        ),
                        onChanged: (v) {
                          final list = List<ScrapedIngredient>.from(
                            ingredients,
                          );
                          list[i] = ScrapedIngredient(
                            quantity: list[i].quantity,
                            unit: list[i].unit,
                            name: v,
                          );
                          _state = _copyWith(ingredients: list);
                          _emit();
                        },
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 18),
                      tooltip: l10n.recipeCreateRemoveIngredient,
                      onPressed: () => _removeIngredient(i),
                    ),
                  ],
                ),
              ),
            OutlinedButton.icon(
              icon: const Icon(Icons.add, size: 16),
              label: Text(l10n.recipeCreatePickIngredient),
              onPressed: _addIngredient,
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.recipeCreateTagChip,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (int i = 0; i < tags.length; i++)
                InputChip(label: Text(tags[i]), onDeleted: () => _removeTag(i)),
              SizedBox(
                width: 160,
                child: TextField(
                  controller: _newTagCtrl,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.recipeCreateTagAdd,
                  ),
                  onSubmitted: (v) {
                    _addTag(v);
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
