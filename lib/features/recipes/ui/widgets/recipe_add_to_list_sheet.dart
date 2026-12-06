import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_lists_controller.dart';
import '../../data/recipe_add_to_list_controller.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';
import 'recipe_ingredient_row.dart';

/// Which ingredients the sheet pre-selects.
enum RecipeAddToListPreset { missing, all, custom }

/// Opens the add-to-shopping-list sheet for [recipeId]. [initialServings]
/// defaults to the recipe's own servings (no scaling).
Future<void> showRecipeAddToListSheet(
  BuildContext context, {
  required String recipeId,
  int? initialServings,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 640),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => RecipeAddToListSheet(
      recipeId: recipeId,
      initialServings: initialServings,
    ),
  );
}

/// Adds a recipe's ingredients to a shopping list.
///
/// The backend only honours per-ingredient `include` flags in `selected`
/// mode (`all` / `missing-only` ignore them), so the sheet always submits
/// `selected` with explicit flags; the presets only pre-fill the checkboxes.
/// Quantities are sent as absolute overrides — scaled to the chosen servings
/// unless the user typed their own.
class RecipeAddToListSheet extends ConsumerStatefulWidget {
  const RecipeAddToListSheet({
    super.key,
    required this.recipeId,
    this.initialServings,
  });

  final String recipeId;
  final int? initialServings;

  @override
  ConsumerState<RecipeAddToListSheet> createState() =>
      _RecipeAddToListSheetState();
}

class _RecipeAddToListSheetState extends ConsumerState<RecipeAddToListSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _quantityControllers = {};
  final Set<String> _included = <String>{};

  /// Ingredients whose quantity the user typed; servings changes leave them.
  final Set<String> _edited = <String>{};

  String? _selectedListId;
  RecipeAddToListPreset _preset = RecipeAddToListPreset.missing;
  int _servings = 1;
  int _baseServings = 0;
  bool _initialized = false;

  @override
  void dispose() {
    for (final controller in _quantityControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String get _localeTag => Localizations.localeOf(context).toLanguageTag();

  double get _scale => _baseServings > 0 ? _servings / _baseServings : 1.0;

  bool _isSupported(RecipeIngredientOut ingredient) =>
      recipePantryUnit(ingredient.unit) != null;

  /// Default shopping quantity: the scaled recipe amount, or 1 for
  /// "to taste" ingredients (the backend skips a zero quantity).
  num _defaultQuantity(RecipeIngredientOut ingredient) {
    final scaled = ingredient.quantity * _scale;
    return scaled > 0 ? scaled : 1;
  }

  void _initialize(RecipeOut recipe) {
    if (_initialized) return;
    _initialized = true;
    _baseServings = recipe.servings;
    final requested = widget.initialServings ?? recipe.servings;
    _servings = requested > 0 ? requested : 1;
    final anyMissing = recipe.ingredients.any(
      (i) => _isSupported(i) && i.availabilityStatus != 'available',
    );
    _preset = anyMissing
        ? RecipeAddToListPreset.missing
        : RecipeAddToListPreset.all;
    _ensureControllers(recipe.ingredients);
    _applyPreset(recipe.ingredients);
  }

  String _fieldText(RecipeIngredientOut ingredient) =>
      formatRecipeFieldQuantity(_defaultQuantity(ingredient), _localeTag);

  /// Creates controllers for ingredients that appeared since the last build.
  void _ensureControllers(List<RecipeIngredientOut> ingredients) {
    for (final ingredient in ingredients) {
      _quantityControllers.putIfAbsent(
        ingredient.id,
        () => TextEditingController(text: _fieldText(ingredient)),
      );
    }
  }

  /// Re-scales every quantity the user has not typed over.
  void _syncControllers(List<RecipeIngredientOut> ingredients) {
    _ensureControllers(ingredients);
    for (final ingredient in ingredients) {
      if (_edited.contains(ingredient.id)) continue;
      final text = _fieldText(ingredient);
      final controller = _quantityControllers[ingredient.id]!;
      if (controller.text != text) controller.text = text;
    }
  }

  void _applyPreset(List<RecipeIngredientOut> ingredients) {
    if (_preset == RecipeAddToListPreset.custom) return;
    _included
      ..clear()
      ..addAll([
        for (final ingredient in ingredients)
          if (_isSupported(ingredient) &&
              (_preset == RecipeAddToListPreset.all ||
                  (ingredient.availabilityStatus != 'available' &&
                      !ingredient.optional)))
            ingredient.id,
      ]);
  }

  void _setServings(int value, List<RecipeIngredientOut> ingredients) {
    if (value < 1) return;
    setState(() {
      _servings = value;
      _syncControllers(ingredients);
    });
  }

  Future<void> _submit({
    required String shoppingListId,
    required List<RecipeIngredientOut> ingredients,
  }) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final selections = <IngredientSelection>[
      for (final ingredient in ingredients)
        if (_included.contains(ingredient.id))
          IngredientSelection(
            ingredientId: ingredient.id,
            include: true,
            quantity:
                parseRecipeQuantity(
                  _quantityControllers[ingredient.id]!.text,
                  _localeTag,
                ) ??
                _defaultQuantity(ingredient),
          )
        else
          IngredientSelection(
            ingredientId: ingredient.id,
            include: false,
            quantity: 0,
          ),
    ];

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.maybeOf(context);
    final navigator = Navigator.of(context);
    final provider = recipeAddToListControllerProvider(widget.recipeId);
    await ref
        .read(provider.notifier)
        .submit(
          shoppingListId: shoppingListId,
          servings: _servings,
          mode: 'selected',
          selections: selections,
        );

    if (!mounted) return;
    final result = ref.read(provider);
    if (result.status != RecipeAddToListStatus.success) return;

    final created = result.response?.created.length ?? 0;
    // Unticked rows come back as skipped too; report only the others.
    final notAdded = result.response?.notAdded ?? const <AddToListSkipped>[];
    navigator.pop();
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            [
              l10n.recipeAddToListSummary(created, notAdded.length),
              if (notAdded.isNotEmpty)
                l10n.recipesAddToListNotAdded(
                  notAdded.map((s) => s.name).join(', '),
                ),
            ].join('\n'),
          ),
          action: router == null
              ? null
              : SnackBarAction(
                  label: l10n.recipeDetailAddToListOpenList,
                  onPressed: () => router.push(
                    Routes.shoppingListDetail_(id: shoppingListId),
                  ),
                ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final listsState = ref.watch(shoppingListsControllerProvider);
    final recipe = ref.watch(
      recipeDetailControllerProvider(widget.recipeId).select((s) => s.detail),
    );
    final submitState = ref.watch(
      recipeAddToListControllerProvider(widget.recipeId),
    );

    if (recipe != null) {
      _initialize(recipe);
      _ensureControllers(recipe.ingredients);
    }
    final ingredients = recipe?.ingredients ?? const <RecipeIngredientOut>[];

    final activeLists = listsState.items
        .where(
          (list) =>
              list.status == ShoppingListStatus.active && !list.isTemplate,
        )
        .toList(growable: false);
    final listsLoading =
        activeLists.isEmpty &&
        (listsState.status == ShoppingListsStatus.initial ||
            listsState.status == ShoppingListsStatus.loading);
    final listsFailed =
        activeLists.isEmpty && listsState.status == ShoppingListsStatus.failure;
    final selectedListId = activeLists.any((list) => list.id == _selectedListId)
        ? _selectedListId
        : activeLists.isEmpty
        ? null
        : activeLists.first.id;
    final isSubmitting = submitState.status == RecipeAddToListStatus.submitting;
    final selectedCount = ingredients
        .where((i) => _included.contains(i.id))
        .length;
    final canSubmit =
        !isSubmitting && selectedListId != null && selectedCount > 0;

    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;

    Widget listPicker;
    if (listsLoading) {
      listPicker = _MessagePanel(
        icon: Icons.hourglass_empty_rounded,
        message: l10n.recipeDetailAddToListLoadingLists,
        color: colors.inkSoft,
        busy: true,
      );
    } else if (listsFailed) {
      listPicker = _MessagePanel(
        icon: Icons.error_outline_rounded,
        message: l10n.recipeDetailAddToListListsError,
        color: colors.danger,
        actionLabel: l10n.recipeDetailRetry,
        onAction: ref.read(shoppingListsControllerProvider.notifier).retry,
      );
    } else if (activeLists.isEmpty) {
      listPicker = _MessagePanel(
        icon: Icons.info_outline_rounded,
        message: l10n.recipeAddToListNoActiveLists,
        color: colors.warning,
      );
    } else {
      listPicker = DropdownButtonFormField<String>(
        initialValue: selectedListId,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: l10n.recipeAddToListShoppingListLabel,
          prefixIcon: const Icon(Icons.shopping_cart_outlined),
        ),
        items: [
          for (final list in activeLists)
            DropdownMenuItem(
              value: list.id,
              child: Text(list.name, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: isSubmitting
            ? null
            : (value) => setState(() => _selectedListId = value),
      );
    }

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.lg,
                    0,
                    HoomiSpacing.lg,
                    HoomiSpacing.md,
                  ),
                  child: Text(
                    l10n.recipeAddToListTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.lg,
                    ),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      listPicker,
                      const SizedBox(height: HoomiSpacing.md),
                      _ServingsStepper(
                        value: _servings,
                        enabled: !isSubmitting && recipe != null,
                        onChanged: (value) => _setServings(value, ingredients),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      Text(
                        l10n.recipeAddToListModeLabel,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Wrap(
                        spacing: HoomiSpacing.sm,
                        runSpacing: HoomiSpacing.sm,
                        children: [
                          for (final (preset, label) in [
                            (
                              RecipeAddToListPreset.missing,
                              l10n.recipeAddToListMissing,
                            ),
                            (
                              RecipeAddToListPreset.all,
                              l10n.recipeAddToListAll,
                            ),
                            (
                              RecipeAddToListPreset.custom,
                              l10n.recipeAddToListSelected,
                            ),
                          ])
                            ChoiceChip(
                              label: Text(label),
                              selected: _preset == preset,
                              onSelected: isSubmitting
                                  ? null
                                  : (selected) {
                                      if (!selected) return;
                                      setState(() {
                                        _preset = preset;
                                        _applyPreset(ingredients);
                                      });
                                    },
                            ),
                        ],
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                      Text(
                        l10n.recipeDetailAddToListSelectedCount(selectedCount),
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        l10n.recipeDetailAddToListRoundingHint,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      for (final ingredient in ingredients)
                        _IngredientSelectionRow(
                          key: ValueKey(ingredient.id),
                          ingredient: ingredient,
                          controller: _quantityControllers[ingredient.id]!,
                          included: _included.contains(ingredient.id),
                          supported: _isSupported(ingredient),
                          enabled: !isSubmitting,
                          onQuantityEdited: () => _edited.add(ingredient.id),
                          onIncludedChanged: (included) {
                            setState(() {
                              _preset = RecipeAddToListPreset.custom;
                              if (included) {
                                _included.add(ingredient.id);
                              } else {
                                _included.remove(ingredient.id);
                              }
                            });
                          },
                        ),
                      if (submitState.status ==
                          RecipeAddToListStatus.failure) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        _MessagePanel(
                          icon: Icons.error_outline_rounded,
                          message: l10n.recipeAddToListFailure,
                          color: colors.danger,
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.md),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.lg,
                    HoomiSpacing.sm,
                    HoomiSpacing.lg,
                    HoomiSpacing.lg,
                  ),
                  child: FilledButton.icon(
                    onPressed: canSubmit
                        ? () => _submit(
                            shoppingListId: selectedListId,
                            ingredients: ingredients,
                          )
                        : null,
                    icon: isSubmitting
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.add_shopping_cart_outlined),
                    label: Text(l10n.recipeAddToListAction),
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

class _ServingsStepper extends StatelessWidget {
  const _ServingsStepper({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final int value;
  final bool enabled;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.recipeAddToListServingsLabel,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        IconButton.outlined(
          tooltip: l10n.recipeDetailServingsDecrease,
          onPressed: enabled && value > 1 ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_rounded),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48),
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            semanticsLabel: l10n.recipeDetailServingsCount(value),
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        IconButton.outlined(
          tooltip: l10n.recipeDetailServingsIncrease,
          onPressed: enabled && value < 99 ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}

class _IngredientSelectionRow extends StatelessWidget {
  const _IngredientSelectionRow({
    super.key,
    required this.ingredient,
    required this.controller,
    required this.included,
    required this.supported,
    required this.enabled,
    required this.onQuantityEdited,
    required this.onIncludedChanged,
  });

  final RecipeIngredientOut ingredient;
  final TextEditingController controller;
  final bool included;
  final bool supported;
  final bool enabled;
  final VoidCallback onQuantityEdited;
  final ValueChanged<bool> onIncludedChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final status = recipeIngredientStatusPresentation(
      ingredient.availabilityStatus,
      colors,
      l10n,
    );
    final unitLabel = recipeUnitLabel(l10n, ingredient.unit);
    final canToggle = enabled && supported;

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: colors.hairlineSoft),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.sm,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              Checkbox(
                value: included,
                semanticLabel: ingredient.name,
                onChanged: canToggle
                    ? (value) => onIncludedChanged(value ?? false)
                    : null,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ingredient.name,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: supported ? colors.ink : colors.inkMuted,
                      ),
                    ),
                    Text(
                      supported
                          ? status.label
                          : l10n.recipeDetailAddToListUnsupportedUnit,
                      style: textTheme.bodySmall?.copyWith(
                        color: supported ? status.color : colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (supported) ...[
                const SizedBox(width: HoomiSpacing.sm),
                SizedBox(
                  width: 112,
                  child: TextFormField(
                    controller: controller,
                    enabled: enabled && included,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textAlign: TextAlign.end,
                    onChanged: (_) => onQuantityEdited(),
                    decoration: InputDecoration(
                      labelText: l10n.recipeAddToListQuantityLabel,
                      suffixText: unitLabel.isEmpty ? null : unitLabel,
                      isDense: true,
                    ),
                    validator: (value) {
                      if (!included) return null;
                      final parsed = parseRecipeQuantity(
                        value ?? '',
                        Localizations.localeOf(context).toLanguageTag(),
                      );
                      if (parsed == null || parsed <= 0) {
                        return l10n.recipeAddToListQuantityInvalid;
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MessagePanel extends StatelessWidget {
  const _MessagePanel({
    required this.icon,
    required this.message,
    required this.color,
    this.busy = false,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final Color color;
  final bool busy;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          children: [
            if (busy)
              const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              Icon(icon, color: color),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(message)),
            if (actionLabel != null && onAction != null)
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ),
      ),
    );
  }
}

/// Quantity for an editable field: no grouping separators, so the value
/// parses back unambiguously ("1000", "1,5").
String formatRecipeFieldQuantity(num value, String localeTag) {
  final format = NumberFormat.decimalPattern(localeTag)
    ..maximumFractionDigits = 2
    ..turnOffGrouping();
  return format.format(value);
}

/// Parses a quantity typed in the user's locale ("1,5" in German, "1.5" in
/// English). Falls back to a plain `num.tryParse` with either separator.
num? parseRecipeQuantity(String raw, String localeTag) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  try {
    final format = NumberFormat.decimalPattern(localeTag);
    // A lone grouping separator ("1.5" in German) would parse as 15; only
    // accept the localized parse when the decimal separator matches.
    final decimal = format.symbols.DECIMAL_SEP;
    final group = format.symbols.GROUP_SEP;
    if (!value.contains(group) || value.contains(decimal)) {
      return format.parse(value);
    }
  } on FormatException {
    // Fall through.
  }
  return num.tryParse(value.replaceAll(',', '.'));
}
