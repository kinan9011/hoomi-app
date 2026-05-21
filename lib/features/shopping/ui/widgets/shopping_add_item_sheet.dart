import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_lists_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingAddItemSheet extends ConsumerStatefulWidget {
  const ShoppingAddItemSheet({super.key, required this.listId});

  final String listId;

  @override
  ConsumerState<ShoppingAddItemSheet> createState() =>
      _ShoppingAddItemSheetState();
}

class _ShoppingAddItemSheetState extends ConsumerState<ShoppingAddItemSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _quantityController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final quantityText = _quantityController.text.trim();
    final quantity = quantityText.isNotEmpty ? num.tryParse(quantityText) : null;

    await ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .addItem(
          ShoppingItemCreate(
            name: name,
            quantity: quantity ?? 1,
            unit: PantryUnit.piece,
          ),
        );

    if (!mounted) return;
    final state =
        ref.read(shoppingDetailControllerProvider(widget.listId));
    if (state.itemMutationStatus == ShoppingMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not add item. Try again.')),
      );
    } else {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item added')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final mutationStatus = ref.watch(
      shoppingDetailControllerProvider(widget.listId)
          .select((s) => s.itemMutationStatus),
    );
    final isSubmitting = mutationStatus == ShoppingMutationStatus.submitting;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Add Item',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Item name'),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Quantity (optional)'),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Dismiss'),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                FilledButton(
                  onPressed: isSubmitting ? null : _submit,
                  child: isSubmitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Add item'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
