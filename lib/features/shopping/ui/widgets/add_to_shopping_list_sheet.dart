import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';

/// Sheet body to add one item to an active shopping list — the pantry →
/// shopping link for low-stock and expired items, and the shopping home's
/// "You often buy" chips (no pantry link). Modeled on `RecipeAddToListSheet`,
/// simplified to a single item at quantity 1 (the user adjusts quantity on
/// the list afterwards).
///
/// Open it with [show] (a glass sheet; pops `true` once added).
class AddToShoppingListSheet extends ConsumerStatefulWidget {
  const AddToShoppingListSheet({
    super.key,
    required this.name,
    required this.unit,
    this.foodItemId,
    this.suppliesItemId,
  });

  final String name;
  final String unit;
  final String? foodItemId;
  final String? suppliesItemId;

  /// Opens the sheet in a glass sheet (a dialog from 900 px). Resolves to
  /// `true` once the item was added. [useRootNavigator] puts the phone sheet
  /// above the shell's bottom bar.
  static Future<bool?> show(
    BuildContext context, {
    required String name,
    required String unit,
    String? foodItemId,
    String? suppliesItemId,
    bool useRootNavigator = false,
  }) {
    // `Navigator.of` on the root navigator's own context resolves to it, so
    // the glass sheet opens there.
    final host = useRootNavigator
        ? Navigator.of(context, rootNavigator: true).context
        : context;
    return showGlassSheet<bool>(
      host,
      title: AppLocalizations.of(context)!.pantryAddToShoppingListTitle,
      builder: (_) => AddToShoppingListSheet(
        name: name,
        unit: unit,
        foodItemId: foodItemId,
        suppliesItemId: suppliesItemId,
      ),
    );
  }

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
              category:
                  widget.foodItemId == null && widget.suppliesItemId != null
                  ? 'supplies'
                  : 'food',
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

    final g = context.glass;
    final canAdd = !_submitting && selectedListId != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: hText(context, 15, color: g.inkSoft),
        ),
        const SizedBox(height: HoomiSpacing.md),
        if (loading)
          const LinearProgressIndicator()
        else if (failed)
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.shoppingListsLoadFailure,
                  style: hText(context, 14, color: g.inkSoft),
                ),
              ),
              const SizedBox(width: 10),
              HButton.glass(
                small: true,
                label: l10n.shoppingRetry,
                onPressed: () =>
                    ref.read(shoppingListsControllerProvider.notifier).retry(),
              ),
            ],
          )
        else if (activeLists.isEmpty)
          Text(
            l10n.recipeAddToListNoActiveLists,
            style: hText(context, 14, color: g.danger.fg),
          )
        else ...[
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              l10n.recipeAddToListShoppingListLabel,
              style: hText(
                context,
                13,
                weight: FontWeight.w700,
                color: g.inkSoft,
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final list in activeLists)
                HChip(
                  label: list.name,
                  selected: list.id == selectedListId,
                  onTap: _submitting
                      ? null
                      : () => setState(() => _selectedListId = list.id),
                ),
            ],
          ),
        ],
        const SizedBox(height: HoomiSpacing.lg),
        HButton(
          full: true,
          label: l10n.pantryAddToShoppingListAction,
          loading: _submitting,
          onPressed: canAdd ? () => _submit(selectedListId) : null,
        ),
      ],
    );
  }
}
