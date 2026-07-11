import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingNewItemsSheet extends ConsumerStatefulWidget {
  const ShoppingNewItemsSheet({
    super.key,
    required this.listId,
    required this.newItems,
  });

  final String listId;
  final List<ShoppingItemOut> newItems;

  @override
  ConsumerState<ShoppingNewItemsSheet> createState() =>
      _ShoppingNewItemsSheetState();
}

class _ShoppingNewItemsSheetState extends ConsumerState<ShoppingNewItemsSheet> {
  final Set<String> _selected = {};
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _selected.addAll(widget.newItems.map((i) => i.id));
  }

  Future<void> _sync() async {
    setState(() => _submitting = true);
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .syncNewItems(_selected.toList());
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Synced ${_selected.length} items to template.'),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not sync items. Try again.')),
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
              'New items since template',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            child: Text(
              "These items weren't on the original template. Sync them back?",
              style: textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.newItems.length,
              itemBuilder: (_, i) {
                final item = widget.newItems[i];
                return CheckboxListTile(
                  value: _selected.contains(item.id),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        _selected.add(item.id);
                      } else {
                        _selected.remove(item.id);
                      }
                    });
                  },
                  title: Text(item.name),
                  subtitle: Text('${item.quantity} ${item.unit.name}'),
                );
              },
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
                  child: const Text('Close'),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton(
                  onPressed: (_selected.isEmpty || _submitting)
                      ? null
                      : _sync,
                  child: _submitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text('Sync to template (${_selected.length})'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}