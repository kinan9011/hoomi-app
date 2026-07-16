import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';
import 'shopping_complete_item_row.dart';
import 'shopping_item_link_sheet.dart';

String _actionToApi(CompleteAction a) => switch (a) {
      CompleteAction.addToFood => 'add_new',
      CompleteAction.addToSupplies => 'add_new',
      CompleteAction.linkExisting => 'link_existing',
      CompleteAction.skip => 'skip',
    };

class ShoppingUnlinkedItemsSheet extends ConsumerStatefulWidget {
  const ShoppingUnlinkedItemsSheet({
    super.key,
    required this.unlinkedItems,
  });

  final List<ShoppingItemOut> unlinkedItems;

  @override
  ConsumerState<ShoppingUnlinkedItemsSheet> createState() =>
      _ShoppingUnlinkedItemsSheetState();
}

class _ShoppingUnlinkedItemsSheetState
    extends ConsumerState<ShoppingUnlinkedItemsSheet> {
  final Map<String, _Resolution> _resolutions = {};

  void _save() {
    final actions = <CompleteItemAction>[];
    for (final entry in _resolutions.entries) {
      actions.add(CompleteItemAction(
        shoppingItemId: entry.key,
        action: _actionToApi(entry.value.action),
        linkToId: entry.value.linkToId,
      ));
    }
    Navigator.of(context).pop(actions);
  }

  Future<void> _onResolved(
    ShoppingItemOut item,
    CompleteAction action,
  ) async {
    String? linkToId;
    if (action == CompleteAction.linkExisting) {
      final result = await showModalBottomSheet<ShoppingItemLinkResult>(
        context: context,
        isScrollControlled: true,
        builder: (_) => ShoppingItemLinkSheet(category: item.category),
      );
      if (!mounted || result == null) {
        // ponytail: no link chosen → fall back to skip; backend rejects
        // link_existing without linkToId.
        setState(() {
          _resolutions[item.id] =
              const _Resolution(action: CompleteAction.skip);
        });
        return;
      }
      linkToId = result.id;
    }
    if (!mounted) return;
    setState(() {
      _resolutions[item.id] =
          _Resolution(action: action, linkToId: linkToId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: HoomiSpacing.sm),
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Text(
              'Unlinked items',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            child: Text(
              "These items weren't linked to your pantry. Resolve them now.",
              style: textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding:
                  const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              children: widget.unlinkedItems
                  .map(
                    (item) => ShoppingCompleteItemRow(
                      item: item,
                      resolution: _resolutions[item.id]?.action,
                      onResolved: (action) => _onResolved(item, action),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Skip all'),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton(
                  onPressed: _save,
                  child: const Text('Save selections'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Resolution {
  const _Resolution({required this.action, this.linkToId});
  final CompleteAction action;
  final String? linkToId;
}
