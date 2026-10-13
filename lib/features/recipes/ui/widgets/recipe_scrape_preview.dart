import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/pantry/widgets/pantry_unit_dropdown.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';
import 'recipe_form_kit.dart';

/// Editable preview of a scraped recipe before it is imported.
///
/// The fields carry validators, so place the preview inside a [Form] and
/// validate it before importing. When given a bounded height (e.g. directly
/// in a Scaffold body) the preview scrolls itself; inside a scroll view it
/// lays out at its natural height.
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

  /// Stable identities for the ingredient rows so editing or removing one
  /// row never rebuilds (and refocuses) the others.
  late List<int> _ingredientKeys;
  int _nextKey = 0;

  final _newTagCtrl = TextEditingController();
  final _newTagFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _adopt(widget.scrapeResult);
  }

  @override
  void didUpdateWidget(covariant RecipeScrapePreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.scrapeResult, widget.scrapeResult) &&
        !identical(widget.scrapeResult, _state)) {
      _adopt(widget.scrapeResult);
    }
  }

  void _adopt(RecipeScrapeResponse value) {
    _state = value;
    _ingredientKeys = [
      for (var i = 0; i < (value.recipe.ingredients?.length ?? 0); i++)
        _nextKey++,
    ];
  }

  @override
  void dispose() {
    _newTagCtrl.dispose();
    _newTagFocus.dispose();
    super.dispose();
  }

  List<ScrapedIngredient> get _ingredients =>
      _state.recipe.ingredients ?? const <ScrapedIngredient>[];

  void _commit(RecipeScrapeResponse next, {bool rebuild = true}) {
    if (rebuild) {
      setState(() => _state = next);
    } else {
      _state = next;
    }
    widget.onChanged?.call(_state);
  }

  void _setIngredients(
    List<ScrapedIngredient> ingredients, {
    bool rebuild = true,
  }) {
    _commit(
      _state.copyWith(recipe: _state.recipe.copyWith(ingredients: ingredients)),
      rebuild: rebuild,
    );
  }

  void _addIngredient() {
    _ingredientKeys = [..._ingredientKeys, _nextKey++];
    _setIngredients([
      ..._ingredients,
      ScrapedIngredient(quantity: 1, unit: PantryUnit.piece.toJson(), name: ''),
    ]);
  }

  void _updateIngredient(
    int index, {
    num? quantity,
    String? unit,
    String? name,
  }) {
    final ingredients = List<ScrapedIngredient>.of(_ingredients);
    final current = ingredients[index];
    ingredients[index] = current.copyWith(
      quantity: quantity ?? current.quantity,
      unit: unit ?? current.unit,
      name: name ?? current.name,
    );
    // Text edits must not rebuild the row being typed into.
    _setIngredients(ingredients, rebuild: unit != null);
  }

  void _removeIngredient(int index) {
    _ingredientKeys = List<int>.of(_ingredientKeys)..removeAt(index);
    _setIngredients(List<ScrapedIngredient>.of(_ingredients)..removeAt(index));
  }

  void _addTag(String value) {
    final tag = value.trim();
    _newTagCtrl.clear();
    _newTagFocus.requestFocus();
    if (tag.isEmpty) return;
    final tags = List<String>.of(_state.tags ?? const <String>[]);
    if (tags.any((t) => t.toLowerCase() == tag.toLowerCase())) return;
    _commit(_state.copyWith(tags: [...tags, tag]));
  }

  void _removeTag(int index) {
    final tags = List<String>.of(_state.tags ?? const <String>[])
      ..removeAt(index);
    _commit(_state.copyWith(tags: tags));
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildContent(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!constraints.hasBoundedHeight) return content;
        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: content,
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final tags = _state.tags ?? const <String>[];
    final ingredients = _ingredients;
    final steps = (_state.recipe.steps ?? const <String>[])
        .where((s) => s.trim().isNotEmpty)
        .toList(growable: false);
    final recipe = _state.recipe;

    final meta = <Widget>[
      if ((recipe.servings ?? 0) > 0)
        _MetaChip(
          icon: Icons.people_outline_rounded,
          label: l10n.recipeScrapeServings(recipe.servings!),
        ),
      if ((recipe.prepTime ?? 0) > 0)
        _MetaChip(
          icon: Icons.timer_outlined,
          label: l10n.recipeScrapePrepTime(recipe.prepTime!),
        ),
      if ((recipe.cookTime ?? 0) > 0)
        _MetaChip(
          icon: Icons.local_fire_department_outlined,
          label: l10n.recipeScrapeCookTime(recipe.cookTime!),
        ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_state.partial) ...[
              RecipeFormMessage(
                icon: Icons.warning_amber_rounded,
                color: colors.warning,
                message:
                    '${l10n.recipeCreatePreviewPartialWarning}\n${l10n.recipeCreatePreviewPartialBody}',
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            if (_state.imageUrl.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 220),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: HoomiNetworkImage(
                      url: _state.imageUrl,
                      width: double.infinity,
                      thumbWidth: 800,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            TextFormField(
              initialValue: recipe.name,
              decoration: InputDecoration(
                labelText: l10n.recipeScrapeNameLabel,
              ),
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                LengthLimitingTextInputFormatter(recipeNameMaxLength),
              ],
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => (value?.trim().isEmpty ?? true)
                  ? l10n.recipeCreateRequired
                  : null,
              onChanged: (value) => _commit(
                _state.copyWith(
                  recipe: _state.recipe.copyWith(name: value.trim()),
                ),
                rebuild: false,
              ),
            ),
            if (recipe.description?.trim().isNotEmpty ?? false) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                recipe.description!.trim(),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
            ],
            if (meta.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: meta,
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            _SectionTitle(
              title: l10n.recipeDetailIngredients,
              count: ingredients.length,
              action: TextButton.icon(
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.recipeCreatePickIngredient),
                onPressed: _addIngredient,
              ),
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
                  key: ValueKey('scraped-ingredient-${_ingredientKeys[index]}'),
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: _IngredientEditor(
                    ingredient: ingredients[index],
                    initialQuantityText: formatRecipeNumber(
                      ingredients[index].quantity,
                      locale,
                    ),
                    onQuantityChanged: (value) =>
                        _updateIngredient(index, quantity: value),
                    onUnitChanged: (value) =>
                        _updateIngredient(index, unit: value),
                    onNameChanged: (value) =>
                        _updateIngredient(index, name: value),
                    onRemove: () => _removeIngredient(index),
                  ),
                ),
            if (steps.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Theme(
                data: theme.copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: const EdgeInsets.only(
                    bottom: HoomiSpacing.sm,
                  ),
                  title: _SectionTitle(
                    title: l10n.recipeStepsTitle,
                    count: steps.length,
                  ),
                  children: [
                    for (var i = 0; i < steps.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 28,
                              child: Text(
                                '${i + 1}.',
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colors.inkSoft,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                steps[i].trim(),
                                style: textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            _SectionTitle(title: l10n.recipeCreateTagChip),
            const SizedBox(height: HoomiSpacing.sm),
            if (tags.isNotEmpty) ...[
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (var index = 0; index < tags.length; index++)
                    InputChip(
                      label: Text(tags[index]),
                      onDeleted: () => _removeTag(index),
                      deleteButtonTooltipMessage: l10n.recipeScrapeRemoveTag(
                        tags[index],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
            TextField(
              controller: _newTagCtrl,
              focusNode: _newTagFocus,
              decoration: InputDecoration(
                hintText: l10n.recipeCreateTagAdd,
                prefixIcon: const Icon(Icons.sell_outlined),
                suffixIcon: IconButton(
                  tooltip: l10n.recipeCreateTagAddAction,
                  icon: const Icon(Icons.add_rounded),
                  onPressed: () => _addTag(_newTagCtrl.text),
                ),
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: _addTag,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.count, this.action});

  final String title;
  final int? count;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final heading = Text.rich(
      TextSpan(
        text: title,
        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        children: [
          if (count != null && count! > 0)
            TextSpan(
              text: '  ($count)',
              style: textTheme.titleMedium?.copyWith(color: colors.inkMuted),
            ),
        ],
      ),
    );
    if (action == null) return heading;
    // Wrap instead of Row so a long title or large text moves the action
    // to the next line instead of overflowing.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: HoomiSpacing.sm,
      children: [heading, action!],
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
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
            Icon(icon, size: 16, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(label, style: Theme.of(context).textTheme.bodySmall),
            ),
          ],
        ),
      ),
    );
  }
}

class _IngredientEditor extends StatelessWidget {
  const _IngredientEditor({
    required this.ingredient,
    required this.initialQuantityText,
    required this.onQuantityChanged,
    required this.onUnitChanged,
    required this.onNameChanged,
    required this.onRemove,
  });

  final ScrapedIngredient ingredient;
  final String initialQuantityText;
  final ValueChanged<num> onQuantityChanged;
  final ValueChanged<String> onUnitChanged;
  final ValueChanged<String> onNameChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);

    final quantityField = TextFormField(
      initialValue: initialQuantityText,
      decoration: InputDecoration(
        labelText: l10n.recipeCreateIngredientQty,
        isDense: true,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: recipeQuantityFormatters(),
      textInputAction: TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        final parsed = parseRecipeNumber(value ?? '', locale);
        if (parsed == null) return l10n.recipeCreateValidationNumber;
        if (parsed < 0) return l10n.recipeCreateValidationNonNegative;
        return null;
      },
      onChanged: (value) {
        final parsed = parseRecipeNumber(value, locale);
        if (parsed != null && parsed >= 0) onQuantityChanged(parsed);
      },
    );
    final unitField = PantryUnitDropdown(
      value: PantryUnit.fromJson(ingredient.unit),
      decoration: InputDecoration(
        labelText: l10n.recipeCreateIngredientUnit,
        isDense: true,
      ),
      onChanged: (value) {
        if (value != null) onUnitChanged(value.toJson());
      },
    );
    final nameField = TextFormField(
      initialValue: ingredient.name,
      decoration: InputDecoration(
        labelText: l10n.recipeCreateIngredientName,
        isDense: true,
      ),
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.next,
      inputFormatters: [LengthLimitingTextInputFormatter(recipeNameMaxLength)],
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) => (value?.trim().isEmpty ?? true)
          ? l10n.recipeIngredientNameRequired
          : null,
      onChanged: (value) => onNameChanged(value.trim()),
    );
    final deleteButton = IconButton(
      icon: Icon(Icons.delete_outline_rounded, color: colors.danger),
      tooltip: l10n.recipeCreateRemoveIngredient,
      onPressed: onRemove,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.sm,
          HoomiSpacing.sm,
          0,
          HoomiSpacing.sm,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final compact = constraints.maxWidth < 520 || textScale > 1.3;
            if (compact) {
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: nameField),
                      deleteButton,
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: HoomiSpacing.sm,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: quantityField),
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(flex: 3, child: unitField),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
      ),
    );
  }
}
