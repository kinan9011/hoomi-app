import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';

class ShoppingAddItemSheet extends ConsumerStatefulWidget {
  const ShoppingAddItemSheet({
    super.key,
    required this.listId,
    this.existingItem,
  });

  final String listId;
  final ShoppingItemOut? existingItem;

  @override
  ConsumerState<ShoppingAddItemSheet> createState() =>
      _ShoppingAddItemSheetState();
}

class _ShoppingAddItemSheetState extends ConsumerState<ShoppingAddItemSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  late final TextEditingController _notesController;
  late final TextEditingController _priceController;
  String _selectedUnit = 'pieces';
  String _selectedCategory = 'food';
  List<String> _selectedStoreIds = [];

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existingItem;
    _nameController = TextEditingController(text: item?.name ?? '');
    _quantityController = TextEditingController(
      text: item != null ? item.quantity.toString() : '',
    );
    _notesController = TextEditingController(text: item?.notes ?? '');
    _priceController = TextEditingController(
      text: item == null || item.estimatedPrice == 0
          ? ''
          : item.estimatedPrice.toString(),
    );
    if (item != null) {
      _selectedUnit = item.unit;
      _selectedCategory = item.category;
      _selectedStoreIds = item.stores.map((s) => s.id).toList();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _notesController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final quantity = int.tryParse(_quantityController.text.trim()) ?? 1;
    final estimatedPrice = int.tryParse(_priceController.text.trim());
    final notes = _notesController.text.trim();
    final notifier = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    );

    if (_isEditing) {
      final existing = widget.existingItem!;
      // ponytail: edit sends full state — never emit nulls the backend
      // interprets as zeros for storeIds/foodItemId/suppliesItemId.
      await notifier.updateItem(
        existing.id,
        ShoppingItemUpdate(
          name: name,
          quantity: quantity,
          unit: _selectedUnit,
          notes: notes,
          category: _selectedCategory,
          storeIds: _selectedStoreIds,
          foodItemId: existing.foodItem?.id,
          suppliesItemId: existing.suppliesItem?.id,
          estimatedPrice: estimatedPrice,
        ),
      );
    } else {
      await notifier.addItem(
        ShoppingItemCreate(
          name: name,
          quantity: quantity,
          unit: _selectedUnit,
          notes: notes.isEmpty ? '' : notes,
          category: _selectedCategory,
          storeIds: _selectedStoreIds,
          estimatedPrice: estimatedPrice,
        ),
      );
    }

    if (!mounted) return;
    final state = ref.read(shoppingDetailControllerProvider(widget.listId));
    if (state.itemMutationStatus == ShoppingMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Could not update item. Try again.'
                : 'Could not add item. Try again.',
          ),
        ),
      );
    } else {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_isEditing ? 'Item updated' : 'Item added')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final stores = ref.watch(_addItemStoresProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Item name'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Estimated price'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Notes'),
              ),
              stores.when(
                data: (list) {
                  if (list.isEmpty) return const SizedBox.shrink();
                  return Wrap(
                    spacing: HoomiSpacing.xs,
                    children: list.map((store) {
                      final selected = _selectedStoreIds.contains(store.id);
                      return FilterChip(
                        label: Text(store.name),
                        selected: selected,
                        onSelected: (_) => setState(() {
                          if (selected) {
                            _selectedStoreIds.remove(store.id);
                          } else {
                            _selectedStoreIds.add(store.id);
                          }
                        }),
                      );
                    }).toList(),
                  );
                },
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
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
                    onPressed: _submit,
                    child: Text(_isEditing ? 'Save' : 'Add item'),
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

final _addItemStoresProvider = FutureProvider.autoDispose<List<StoreOut>>((
  ref,
) {
  return ref.read(shoppingRepositoryProvider).fetchStores();
});
