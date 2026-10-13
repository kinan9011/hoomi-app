import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

// These values map to the existing completion API contract.
enum CompleteAction { addToFood, addToSupplies, linkExisting, skip }

/// One unlinked item in the completion review. Stateless on purpose: the
/// selection shown is always the parent's recorded [resolution], so a
/// cancelled "link existing" picker does not leave a chip looking selected.
class ShoppingCompleteItemRow extends StatelessWidget {
  const ShoppingCompleteItemRow({
    super.key,
    required this.item,
    required this.onResolved,
    this.resolution,
  });

  final ShoppingItemOut item;
  final ValueChanged<CompleteAction> onResolved;
  final CompleteAction? resolution;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final addAction = item.category == 'supplies'
        ? CompleteAction.addToSupplies
        : CompleteAction.addToFood;

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                shoppingQuantityLabel(l10n, item.quantity, item.unit),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  ChoiceChip(
                    label: Text(
                      addAction == CompleteAction.addToSupplies
                          ? l10n.shoppingResolveAddToSupplies
                          : l10n.shoppingResolveAddToFood,
                    ),
                    avatar: const Icon(Icons.add_circle_outline, size: 18),
                    selected: resolution == addAction,
                    onSelected: (_) => onResolved(addAction),
                  ),
                  ChoiceChip(
                    label: Text(l10n.shoppingResolveLinkExisting),
                    avatar: const Icon(Icons.link, size: 18),
                    selected: resolution == CompleteAction.linkExisting,
                    onSelected: (_) => onResolved(CompleteAction.linkExisting),
                  ),
                  ChoiceChip(
                    label: Text(l10n.shoppingResolveSkip),
                    avatar: const Icon(Icons.skip_next_outlined, size: 18),
                    selected: resolution == CompleteAction.skip,
                    onSelected: (_) => onResolved(CompleteAction.skip),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
