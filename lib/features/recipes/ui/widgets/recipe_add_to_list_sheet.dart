import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/pantry/pantry_enums.dart';
import '../../data/recipe_add_to_list_controller.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';
import '../../../shopping/data/shopping_lists_controller.dart';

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
  String? _selectedListId;
  int _servings = 1;
  String _mode = 'all';
  final Set<String> _excluded = {};
  final Map<String, TextEditingController> _qtyCtrls = {};

  @override
  void initState() {
    super.initState();
    final state = ref.read(recipeDetailControllerProvider(widget.recipeId));
    final ingredients = state.detail?.ingredients ?? const [];
    for (final ing in ingredients) {
      _qtyCtrls[ing.id] =
          TextEditingController(text: ing.quantity.toString());
    }
  }

  @override
  void dispose() {
    for (final c in _qtyCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_selectedListId == null) return;
    final detail = ref.read(recipeDetailControllerProvider(widget.recipeId));
    final ingredients = detail.detail?.ingredients ?? const [];

    final selections = <IngredientSelection>[];
    for (final ing in ingredients) {
      final include = !_excluded.contains(ing.id);
      // ponytail: backend rejects include=false with qty>0;
      // excluded ingredients serialize quantity: 0.
      final qty = include
          ? num.tryParse(_qtyCtrls[ing.id]?.text ?? '') ?? ing.quantity
          : num.parse('0');
      selections.add(
        IngredientSelection(
          ingredientId: ing.id,
          include: include,
          quantity: qty,
        ),
      );
    }

    final notifier = ref.read(
      recipeAddToListControllerProvider(widget.recipeId).notifier,
    );
    await notifier.submit(
      shoppingListId: _selectedListId!,
      servings: _servings,
      mode: _mode,
      selections: selections,
    );

    if (!mounted) return;
    final s = ref.read(recipeAddToListControllerProvider(widget.recipeId));
    if (s.status == RecipeAddToListStatus.success) {
      final created = s.response?.created.length ?? 0;
      final skipped = s.response?.skipped.length ?? 0;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text('Added $created, skipped $skipped')),
        );
      Navigator.of(context).pop();
    } else if (s.status == RecipeAddToListStatus.failure) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final listsState = ref.watch(shoppingListsControllerProvider);
    final detail = ref.watch(recipeDetailControllerProvider(widget.recipeId));
    final result = ref.watch(recipeAddToListControllerProvider(widget.recipeId));

    final activeLists = listsState.items
        .where(
          (l) =>
              l.status == ShoppingListStatus.active && !l.isTemplate,
        )
        .toList(growable: false);

    _selectedListId ??= activeLists.isNotEmpty ? activeLists.first.id : null;

    final ingredients = detail.detail?.ingredients ?? const <RecipeIngredientOut>[];
    final isSubmitting =
        result.status == RecipeAddToListStatus.submitting;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom:
              MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 32,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.hairlineSoft,
                    borderRadius:
                        BorderRadius.circular(HoomiSpacing.radiusFull),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                'Add to Shopping List',
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (activeLists.isEmpty)
                Text(
                  'No active shopping lists. Create one first.',
                  style: textTheme.bodyMedium?.copyWith(color: colors.danger),
                )
              else
                DropdownButtonFormField<String>(
                  value: _selectedListId,
                  decoration: InputDecoration(
                    labelText: 'Shopping list',
                    filled: true,
                    fillColor: colors.surfaceAlt,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: activeLists
                      .map(
                        (l) => DropdownMenuItem(
                          value: l.id,
                          child: Text(
                            l.name,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedListId = v),
                ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Servings',
                  filled: true,
                  fillColor: colors.surfaceAlt,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.number,
                initialValue: '1',
                onChanged: (v) =>
                    setState(() => _servings = int.tryParse(v) ?? 1),
              ),
              const SizedBox(height: HoomiSpacing.md),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'all', label: Text('All')),
                  ButtonSegment(
                      value: 'missing-only', label: Text('Missing')),
                  ButtonSegment(value: 'selected', label: Text('Selected')),
                ],
                selected: {_mode},
                onSelectionChanged: (s) =>
                    setState(() => _mode = s.first),
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (ingredients.isNotEmpty) ...[
                Text(
                  'Ingredients',
                  style: textTheme.titleSmall,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                for (final ing in ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          value: !_excluded.contains(ing.id),
                          onChanged: (v) => setState(() {
                            if (v ?? false) {
                              _excluded.remove(ing.id);
                            } else {
                              _excluded.add(ing.id);
                            }
                          }),
                        ),
                        Expanded(
                          child: Text(
                            ing.name,
                            style: textTheme.bodyMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(
                          width: 72,
                          child: TextField(
                            controller: _qtyCtrls[ing.id],
                            enabled: !_excluded.contains(ing.id),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: HoomiSpacing.sm,
                                vertical: HoomiSpacing.xs,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              if (result.status == RecipeAddToListStatus.failure) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  'Could not add to list. Try again.',
                  style: textTheme.bodyMedium?.copyWith(color: colors.danger),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: (isSubmitting ||
                          _selectedListId == null ||
                          activeLists.isEmpty)
                      ? null
                      : _submit,
                  child: isSubmitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Add to List'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
