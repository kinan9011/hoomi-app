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
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _priceCtrl;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController(
      text: widget.item.actualQuantity?.toString() ??
          widget.item.quantity.toString(),
    );
    _priceCtrl = TextEditingController(
      text: widget.item.actualPrice?.toString() ??
          widget.item.estimatedPrice?.toString() ??
          '',
    );
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _submitting = true);
    final qty = int.tryParse(_qtyCtrl.text.trim());
    final price = int.tryParse(_priceCtrl.text.trim());
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .toggleItemCheckedWithActuals(
            widget.item.id,
            ShoppingItemStatus.checked,
            actualQuantity: qty,
            actualPrice: price,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save actuals.')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: const Text('Capture actuals'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.item.name, style: textTheme.titleMedium),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              'Planned: ${widget.item.quantity} ${widget.item.unit.name}'
              '${widget.item.estimatedPrice != null ? ' • Est. ${widget.item.estimatedPrice}' : ''}',
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Actual quantity',
                suffixText: widget.item.unit.name,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Actual price',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Skip'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: _submitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Save'),
        ),
      ],
    );
  }
}