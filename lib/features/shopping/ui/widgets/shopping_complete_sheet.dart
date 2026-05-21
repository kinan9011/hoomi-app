import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_lists_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_complete_item_row.dart';

class ShoppingCompleteSheet extends ConsumerStatefulWidget {
  const ShoppingCompleteSheet({
    super.key,
    required this.listId,
    required this.uncheckedItems,
  });

  final String listId;
  final List<ShoppingItemOut> uncheckedItems;

  @override
  ConsumerState<ShoppingCompleteSheet> createState() =>
      _ShoppingCompleteSheetState();
}

class _ShoppingCompleteSheetState
    extends ConsumerState<ShoppingCompleteSheet> {
  final Map<String, CompleteAction> _resolutions = {};
  bool _submitting = false;

  bool get allResolved =>
      _resolutions.length == widget.uncheckedItems.length;

  Future<void> _submit() async {
    setState(() => _submitting = true);
    try {
      await ref
          .read(shoppingListsControllerProvider.notifier)
          .completeList(widget.listId);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('List marked complete')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not complete list. Try again.')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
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
              'Complete List',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            child: Text(
              'Resolve unchecked items before completing.',
              style: textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (widget.uncheckedItems.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Text(
                'All items resolved. Ready to complete.',
                style: textTheme.bodySmall?.copyWith(color: colors.success),
              ),
            )
          else
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                ),
                children: widget.uncheckedItems
                    .map(
                      (item) => ShoppingCompleteItemRow(
                        item: item,
                        onResolved: (action) {
                          setState(() => _resolutions[item.id] = action);
                        },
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
                  child: const Text('Keep editing'),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton(
                  onPressed:
                      (allResolved || widget.uncheckedItems.isEmpty) &&
                              !_submitting
                          ? _submit
                          : null,
                  child: _submitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Mark complete'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
