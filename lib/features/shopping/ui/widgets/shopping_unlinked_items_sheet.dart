import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';
import 'shopping_complete_item_row.dart';

class ShoppingUnlinkedItemsSheet extends ConsumerStatefulWidget {
  const ShoppingUnlinkedItemsSheet({
    super.key,
    required this.listId,
    required this.unlinkedItems,
  });

  final String listId;
  final List<ShoppingItemOut> unlinkedItems;

  @override
  ConsumerState<ShoppingUnlinkedItemsSheet> createState() =>
      _ShoppingUnlinkedItemsSheetState();
}

class _ShoppingUnlinkedItemsSheetState
    extends ConsumerState<ShoppingUnlinkedItemsSheet> {
  final Map<String, CompleteAction> _resolutions = {};
  bool _submitting = false;

  Future<void> _save() async {
    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved ${_resolutions.length} resolutions.'),
      ),
    );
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
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              children: widget.unlinkedItems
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
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: const Text('Skip all'),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton(
                  onPressed: _submitting ? null : _save,
                  child: _submitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save selections'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}