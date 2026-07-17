import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingToggleCaptureDialog extends ConsumerStatefulWidget {
  const ShoppingToggleCaptureDialog({
    super.key,
    required this.listId,
    required this.item,
  });
  final String listId;
  final ShoppingItemOut item;

  @override
  ConsumerState<ShoppingToggleCaptureDialog> createState() =>
      _ShoppingToggleCaptureDialogState();
}

class _ShoppingToggleCaptureDialogState
    extends ConsumerState<ShoppingToggleCaptureDialog> {
  late final TextEditingController _qtyController;
  late final TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _qtyController = TextEditingController(
      text: (widget.item.actualQuantity ?? widget.item.quantity).toString(),
    );
    _priceController = TextEditingController(
      text: widget.item.actualPrice > 0
          ? widget.item.actualPrice.toString()
          : (widget.item.estimatedPrice > 0
                ? widget.item.estimatedPrice.toString()
                : ''),
    );
  }

  @override
  void dispose() {
    _qtyController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final qtyRaw = _qtyController.text.trim();
    final priceRaw = _priceController.text.trim();
    final qty = qtyRaw.isEmpty ? null : num.tryParse(qtyRaw)?.toInt();
    final price = priceRaw.isEmpty ? null : num.tryParse(priceRaw)?.toInt();
    await ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .toggleItemCheckedWithActuals(
          widget.item.id,
          ShoppingItemStatus.checked,
          actualQuantity: qty,
          actualPrice: price,
        );
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text(widget.item.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _qtyController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Actual quantity'),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _priceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Actual price'),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            'In ${widget.item.unit}',
            style: textTheme.labelSmall?.copyWith(color: colors.inkMuted),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
