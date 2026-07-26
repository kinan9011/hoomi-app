import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_lists_controller.dart';
import '../../data/recipe_add_to_list_controller.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';

class RecipeAddToListSheet extends ConsumerStatefulWidget {
  const RecipeAddToListSheet({
    super.key,
    required this.recipeId,
    required this.rangeKey,
  });

  final String recipeId;
  final String rangeKey;

  @override
  ConsumerState<RecipeAddToListSheet> createState() =>
      _RecipeAddToListSheetState();
}

class _RecipeAddToListSheetState extends ConsumerState<RecipeAddToListSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _servingsController = TextEditingController(
    text: '1',
  );
  final Set<String> _excludedIngredientIds = <String>{};
  final Map<String, TextEditingController> _quantityControllers = {};

  String? _selectedListId;
  String _mode = 'all';

  @override
  void initState() {
    super.initState();
    final detail = ref.read(recipeDetailControllerProvider(widget.recipeId));
    _ensureQuantityControllers(detail.detail?.ingredients ?? const []);
  }

  @override
  void dispose() {
    _servingsController.dispose();
    for (final controller in _quantityControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _ensureQuantityControllers(List<RecipeIngredientOut> ingredients) {
    for (final ingredient in ingredients) {
      _quantityControllers.putIfAbsent(
        ingredient.id,
            () => TextEditingController(text: ingredient.quantity.toString()),
      );
    }
  }

  Future<void> _submit({
    required String shoppingListId,
    required List<RecipeIngredientOut> ingredients,
  }) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final locale = Localizations.localeOf(context);
    final servings = _tryParseLocalizedNumber(
      _servingsController.text,
      locale,
    )!.toInt();
    final selections = <IngredientSelection>[
      for (final ingredient in ingredients)
        IngredientSelection(
          ingredientId: ingredient.id,
          include: !_excludedIngredientIds.contains(ingredient.id),
          quantity: _excludedIngredientIds.contains(ingredient.id)
              ? 0
              : _tryParseLocalizedNumber(
            _quantityControllers[ingredient.id]!.text,
            locale,
          )!,
        ),
    ];

    final provider = recipeAddToListControllerProvider(widget.recipeId);
    await ref.read(provider.notifier).submit(
      shoppingListId: shoppingListId,
      servings: servings,
      mode: _mode,
      selections: selections,
    );

    if (!mounted) return;
    final result = ref.read(provider);
    if (result.status != RecipeAddToListStatus.success) return;

    final created = result.response?.created.length ?? 0;
    final skipped = result.response?.skipped.length ?? 0;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            l10n.recipeAddToListSummary(created, skipped),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final listsState = ref.watch(shoppingListsControllerProvider);
    final detailState = ref.watch(
      recipeDetailControllerProvider(widget.recipeId),
    );
    final submitState = ref.watch(
      recipeAddToListControllerProvider(widget.recipeId),
    );

    final activeLists = listsState.items
        .where(
          (list) =>
      list.status == ShoppingListStatus.active && !list.isTemplate,
    )
        .toList(growable: false);
    final ingredients =
        detailState.detail?.ingredients ?? const <RecipeIngredientOut>[];
    _ensureQuantityControllers(ingredients);

    final selectedListId = activeLists.any(
          (list) => list.id == _selectedListId,
    )
        ? _selectedListId
        : activeLists.isEmpty
        ? null
        : activeLists.first.id;
    final isSubmitting =
        submitState.status == RecipeAddToListStatus.submitting;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.hairlineSoft,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusFull,
                        ),
                      ),
                      child: const SizedBox(width: 36, height: 4),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    l10n.recipeAddToListTitle,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Expanded(
                    child: ListView(
                      keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                      children: [
                        if (activeLists.isEmpty)
                          _MessagePanel(
                            icon: Icons.info_outline_rounded,
                            message: l10n.recipeAddToListNoActiveLists,
                            color: colors.danger,
                          )
                        else
                          DropdownButtonFormField<String>(
                            initialValue: selectedListId,
                            decoration: InputDecoration(
                              labelText: l10n.recipeAddToListShoppingListLabel,
                            ),
                            items: [
                              for (final list in activeLists)
                                DropdownMenuItem(
                                  value: list.id,
                                  child: Text(
                                    list.name,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                            onChanged: isSubmitting
                                ? null
                                : (value) {
                              setState(() => _selectedListId = value);
                            },
                          ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _servingsController,
                          enabled: !isSubmitting,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: l10n.recipeAddToListServingsLabel,
                          ),
                          validator: (value) {
                            final parsed = _tryParseLocalizedNumber(
                              value ?? '',
                              Localizations.localeOf(context),
                            );
                            if (parsed == null ||
                                parsed <= 0 ||
                                parsed != parsed.roundToDouble()) {
                              return l10n.recipeAddToListServingsInvalid;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        Text(
                          l10n.recipeAddToListModeLabel,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        Wrap(
                          spacing: HoomiSpacing.sm,
                          runSpacing: HoomiSpacing.sm,
                          children: [
                            _ModeChip(
                              value: 'all',
                              selectedValue: _mode,
                              label: l10n.recipeAddToListAll,
                              onSelected: isSubmitting
                                  ? null
                                  : (value) => setState(() => _mode = value),
                            ),
                            _ModeChip(
                              value: 'missing-only',
                              selectedValue: _mode,
                              label: l10n.recipeAddToListMissing,
                              onSelected: isSubmitting
                                  ? null
                                  : (value) => setState(() => _mode = value),
                            ),
                            _ModeChip(
                              value: 'selected',
                              selectedValue: _mode,
                              label: l10n.recipeAddToListSelected,
                              onSelected: isSubmitting
                                  ? null
                                  : (value) => setState(() => _mode = value),
                            ),
                          ],
                        ),
                        if (ingredients.isNotEmpty) ...[
                          const SizedBox(height: HoomiSpacing.lg),
                          Text(
                            l10n.recipeAddToListIngredientsLabel,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                          for (final ingredient in ingredients)
                            _IngredientSelectionRow(
                              ingredient: ingredient,
                              controller:
                              _quantityControllers[ingredient.id]!,
                              included: !_excludedIngredientIds.contains(
                                ingredient.id,
                              ),
                              enabled: !isSubmitting,
                              onIncludedChanged: (included) {
                                setState(() {
                                  if (included) {
                                    _excludedIngredientIds.remove(
                                      ingredient.id,
                                    );
                                  } else {
                                    _excludedIngredientIds.add(ingredient.id);
                                  }
                                });
                              },
                            ),
                        ],
                        if (submitState.status ==
                            RecipeAddToListStatus.failure) ...[
                          const SizedBox(height: HoomiSpacing.md),
                          _MessagePanel(
                            icon: Icons.error_outline_rounded,
                            message: l10n.recipeAddToListFailure,
                            color: colors.danger,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  FilledButton(
                    onPressed: isSubmitting || selectedListId == null
                        ? null
                        : () => _submit(
                      shoppingListId: selectedListId,
                      ingredients: ingredients,
                    ),
                    child: isSubmitting
                        ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : Text(l10n.recipeAddToListAction),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.value,
    required this.selectedValue,
    required this.label,
    required this.onSelected,
  });

  final String value;
  final String selectedValue;
  final String label;
  final ValueChanged<String>? onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: value == selectedValue,
      onSelected: onSelected == null
          ? null
          : (selected) {
        if (selected) onSelected!(value);
      },
    );
  }
}

class _IngredientSelectionRow extends StatelessWidget {
  const _IngredientSelectionRow({
    required this.ingredient,
    required this.controller,
    required this.included,
    required this.enabled,
    required this.onIncludedChanged,
  });

  final RecipeIngredientOut ingredient;
  final TextEditingController controller;
  final bool included;
  final bool enabled;
  final ValueChanged<bool> onIncludedChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context)
                .extension<HoomiColors>()!
                .hairlineSoft,
          ),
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
                onChanged: enabled
                    ? (value) => onIncludedChanged(value ?? false)
                    : null,
              ),
              Expanded(
                child: Text(
                  ingredient.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              SizedBox(
                width: 96,
                child: TextFormField(
                  controller: controller,
                  enabled: enabled && included,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    labelText: l10n.recipeAddToListQuantityLabel,
                    isDense: true,
                  ),
                  validator: (value) {
                    if (!included) return null;
                    final parsed = _tryParseLocalizedNumber(
                      value ?? '',
                      Localizations.localeOf(context),
                    );
                    if (parsed == null || parsed < 0) {
                      return l10n.recipeAddToListQuantityInvalid;
                    }
                    return null;
                  },
                ),
              ),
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
  });

  final IconData icon;
  final String message;
  final Color color;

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}


num? _tryParseLocalizedNumber(String raw, Locale locale) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  try {
    return NumberFormat.decimalPattern(locale.toLanguageTag()).parse(value);
  } on FormatException {
    return num.tryParse(value);
  }
}