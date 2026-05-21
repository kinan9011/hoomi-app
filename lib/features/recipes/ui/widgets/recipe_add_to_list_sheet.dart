import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
  bool _isSubmitting = false;
  String? _error;

  Future<void> _submit() async {
    if (_selectedListId == null) return;
    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    final detail = ref.read(recipeDetailControllerProvider(widget.recipeId));
    final ingredients = detail.detail?.ingredients ?? [];
    final request = AddToListRequest(
      shoppingListId: _selectedListId!,
      servings: _servings,
      ingredientSelections: ingredients
          .map(
            (i) => IngredientSelection(
              ingredientId: i.id,
              include: true,
              quantity: i.quantity,
            ),
          )
          .toList(),
    );

    await ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .addToShoppingList(request);

    if (!mounted) return;

    final state = ref.read(recipeDetailControllerProvider(widget.recipeId));
    if (state.addToListStatus == RecipeMutationStatus.success) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _error = 'Could not add to list. Try again.';
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final listsState = ref.watch(shoppingListsControllerProvider);
    final lists = listsState.items;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
        ),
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
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Add to Shopping List',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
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
              items: lists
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
            if (_error != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _error!,
                style: textTheme.bodyMedium?.copyWith(color: colors.danger),
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed:
                    (_isSubmitting || _selectedListId == null) ? null : _submit,
                child: _isSubmitting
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
    );
  }
}
