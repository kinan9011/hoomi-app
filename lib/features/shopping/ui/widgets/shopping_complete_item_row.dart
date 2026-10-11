import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

// These values map to the existing completion API contract.
enum CompleteAction { addToFood, addToSupplies, linkExisting, skip }

class ShoppingCompleteItemRow extends StatefulWidget {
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
  State<ShoppingCompleteItemRow> createState() =>
      _ShoppingCompleteItemRowState();
}

class _ShoppingCompleteItemRowState extends State<ShoppingCompleteItemRow> {
  CompleteAction? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.resolution;
  }

  @override
  void didUpdateWidget(covariant ShoppingCompleteItemRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.resolution != widget.resolution) {
      _selected = widget.resolution;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final addAction = widget.item.category == 'supplies'
        ? CompleteAction.addToSupplies
        : CompleteAction.addToFood;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.item.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                '${widget.item.quantity} ${widget.item.unit}'.trim(),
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
                    selected: _selected == addAction,
                    onSelected: (_) => _select(addAction),
                  ),
                  ChoiceChip(
                    label: Text(l10n.shoppingResolveLinkExisting),
                    avatar: const Icon(Icons.link, size: 18),
                    selected: _selected == CompleteAction.linkExisting,
                    onSelected: (_) => _select(CompleteAction.linkExisting),
                  ),
                  ChoiceChip(
                    label: Text(l10n.shoppingResolveSkip),
                    avatar: const Icon(Icons.skip_next_outlined, size: 18),
                    selected: _selected == CompleteAction.skip,
                    onSelected: (_) => _select(CompleteAction.skip),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _select(CompleteAction action) {
    setState(() => _selected = action);
    widget.onResolved(action);
  }
}
