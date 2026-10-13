import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';

/// Bottom sheet to add one pantry item (food or supplies) to an active
/// shopping list — Wave 4's pantry → shopping link, for low-stock and
/// expired items. Modeled on `RecipeAddToListSheet`, simplified to a single
/// item at quantity 1 (the user adjusts quantity on the list afterwards).
class AddToShoppingListSheet extends ConsumerStatefulWidget {
  const AddToShoppingListSheet({
    super.key,
    required this.name,
    required this.unit,
    this.foodItemId,
    this.suppliesItemId,
  }) : assert(
         foodItemId != null || suppliesItemId != null,
         'must link to a food or supplies item',
       );

  final String name;
  final String unit;
  final String? foodItemId;
  final String? suppliesItemId;

  @override
  ConsumerState<AddToShoppingListSheet> createState() =>
      _AddToShoppingListSheetState();
}

class _AddToShoppingListSheetState
    extends ConsumerState<AddToShoppingListSheet> {
  String? _selectedListId;
  bool _submitting = false;

  Future<void> _submit(String listId) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(shoppingRepositoryProvider)
          .addItem(
            listId,
            ShoppingItemCreate(
              name: widget.name,
              quantity: 1,
              unit: widget.unit,
              category: widget.foodItemId != null ? 'food' : 'supplies',
              foodItemId: widget.foodItemId,
              suppliesItemId: widget.suppliesItemId,
            ),
          );
      // The target list's item count changed.
      ref.invalidate(shoppingListsControllerProvider);
      if (!mounted) return;
      Navigator.pop(context, true);
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.pantryAddToShoppingListSuccess)),
        );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.recipeAddToListFailure)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final listsState = ref.watch(shoppingListsControllerProvider);
    final activeLists = listsState.items
        .where(
          (list) =>
              list.status == ShoppingListStatus.active && !list.isTemplate,
        )
        .toList(growable: false);
    final loading =
        activeLists.isEmpty &&
        (listsState.status == ShoppingListsStatus.initial ||
            listsState.status == ShoppingListsStatus.loading);
    final failed =
        activeLists.isEmpty && listsState.status == ShoppingListsStatus.failure;
    final selectedListId = activeLists.any((list) => list.id == _selectedListId)
        ? _selectedListId
        : activeLists.isEmpty
        ? null
        : activeLists.first.id;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.lg,
          HoomiSpacing.lg,
          HoomiSpacing.lg,
          HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.pantryAddToShoppingListTitle,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              widget.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            if (loading)
              const LinearProgressIndicator()
            else if (failed)
              Row(
                children: [
                  Expanded(child: Text(l10n.shoppingListsLoadFailure)),
                  TextButton(
                    onPressed: () => ref
                        .read(shoppingListsControllerProvider.notifier)
                        .retry(),
                    child: Text(l10n.shoppingRetry),
                  ),
                ],
              )
            else if (activeLists.isEmpty)
              Text(
                l10n.recipeAddToListNoActiveLists,
                style: TextStyle(color: colors.danger),
              )
            else
              DropdownButtonFormField<String>(
                initialValue: selectedListId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.recipeAddToListShoppingListLabel,
                ),
                items: [
                  for (final list in activeLists)
                    DropdownMenuItem(
                      value: list.id,
                      child: Text(list.name, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: _submitting
                    ? null
                    : (value) => setState(() => _selectedListId = value),
              ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              onPressed: (_submitting || selectedListId == null)
                  ? null
                  : () => _submit(selectedListId),
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.pantryAddToShoppingListAction),
            ),
          ],
        ),
      ),
    );
  }
}
