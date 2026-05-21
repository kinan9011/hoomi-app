import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';
import 'shopping_item_link_sheet.dart';

const _commonUnits = [
  PantryUnit.piece,
  PantryUnit.kilogram,
  PantryUnit.gram,
  PantryUnit.liter,
  PantryUnit.milliliter,
  PantryUnit.ounce,
  PantryUnit.pound,
  PantryUnit.can,
  PantryUnit.package,
  PantryUnit.bunch,
];

String _unitLabel(PantryUnit u) => u.toJson();

final _addItemStoresProvider = FutureProvider.autoDispose<List<StoreOut>>((ref) {
  return ref.read(shoppingRepositoryProvider).fetchStores();
});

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
  PantryUnit _selectedUnit = PantryUnit.piece;
  String _selectedCategory = 'food';
  List<String> _selectedStoreIds = [];
  String? _linkedFoodItemId;
  String? _linkedSupplyItemId;
  String? _linkedItemName;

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
      text: item?.estimatedPrice?.toString() ?? '',
    );
    if (item != null) {
      _selectedUnit = item.unit;
      _selectedCategory = item.category ?? 'food';
      _selectedStoreIds = item.stores.map((s) => s.id).toList();
      _linkedFoodItemId = item.linkedFoodItemId;
      _linkedSupplyItemId = item.linkedSupplyItemId;
      _linkedItemName = item.foodItem?.name ?? item.suppliesItem?.name;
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

    final quantityText = _quantityController.text.trim();
    final quantity = quantityText.isNotEmpty ? num.tryParse(quantityText) : null;
    final priceText = _priceController.text.trim();
    final estimatedPrice = priceText.isNotEmpty ? num.tryParse(priceText) : null;
    final notes = _notesController.text.trim();
    final notifier =
        ref.read(shoppingDetailControllerProvider(widget.listId).notifier);

    if (_isEditing) {
      await notifier.updateItem(
        widget.existingItem!.id,
        ShoppingItemUpdate(
          name: name,
          quantity: quantity ?? 1,
          unit: _selectedUnit,
          notes: notes.isEmpty ? null : notes,
          category: _selectedCategory,
          storeIds: _selectedStoreIds,
          estimatedPrice: estimatedPrice,
          linkedFoodItemId: _linkedFoodItemId,
          linkedSupplyItemId: _linkedSupplyItemId,
        ),
      );
    } else {
      await notifier.addItem(
        ShoppingItemCreate(
          name: name,
          quantity: quantity ?? 1,
          unit: _selectedUnit,
          notes: notes.isEmpty ? null : notes,
          category: _selectedCategory,
          storeIds: _selectedStoreIds,
          estimatedPrice: estimatedPrice,
          linkedFoodItemId: _linkedFoodItemId,
          linkedSupplyItemId: _linkedSupplyItemId,
        ),
      );
    }

    if (!mounted) return;
    final state = ref.read(shoppingDetailControllerProvider(widget.listId));
    if (state.itemMutationStatus == ShoppingMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? 'Could not update item. Try again.' : 'Could not add item. Try again.',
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

  Future<void> _openLinkPicker() async {
    final result = await showModalBottomSheet<ShoppingItemLinkResult>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ShoppingItemLinkSheet(category: _selectedCategory),
    );
    if (result != null && mounted) {
      setState(() {
        if (result.isFoodItem) {
          _linkedFoodItemId = result.id;
          _linkedSupplyItemId = null;
        } else {
          _linkedSupplyItemId = result.id;
          _linkedFoodItemId = null;
        }
        _linkedItemName = result.name;
      });
    }
  }

  void _clearLink() {
    setState(() {
      _linkedFoodItemId = null;
      _linkedSupplyItemId = null;
      _linkedItemName = null;
    });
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
                _isEditing ? 'Edit Item' : 'Add Item',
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _quantityController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(labelText: 'Quantity'),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<PantryUnit>(
                      initialValue: _selectedUnit,
                      decoration: const InputDecoration(labelText: 'Unit'),
                      items: _commonUnits
                          .map(
                            (u) => DropdownMenuItem(
                              value: u,
                              child: Text(_unitLabel(u)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedUnit = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: const [
                  DropdownMenuItem(value: 'food', child: Text('Food')),
                  DropdownMenuItem(value: 'supplies', child: Text('Supplies')),
                ],
                onChanged: (v) {
                  if (v != null) {
                    setState(() {
                      _selectedCategory = v;
                      _linkedFoodItemId = null;
                      _linkedSupplyItemId = null;
                      _linkedItemName = null;
                    });
                  }
                },
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _priceController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration:
                    const InputDecoration(labelText: 'Estimated price (optional)'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Notes (optional)'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              stores.when(
                data: (list) {
                  if (list.isEmpty) return const SizedBox.shrink();
                  return _StoreMultiSelector(
                    stores: list,
                    selectedIds: _selectedStoreIds,
                    onChanged: (ids) =>
                        setState(() => _selectedStoreIds = ids),
                    colors: colors,
                    textTheme: textTheme,
                  );
                },
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _InventoryLinkTile(
                linkedItemName: _linkedItemName,
                category: _selectedCategory,
                onLink: _openLinkPicker,
                onClear: _clearLink,
                colors: colors,
                textTheme: textTheme,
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
                        : Text(_isEditing ? 'Save' : 'Add item'),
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

class _StoreMultiSelector extends StatelessWidget {
  const _StoreMultiSelector({
    required this.stores,
    required this.selectedIds,
    required this.onChanged,
    required this.colors,
    required this.textTheme,
  });

  final List<StoreOut> stores;
  final List<String> selectedIds;
  final ValueChanged<List<String>> onChanged;
  final HoomiColors colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stores (optional)',
          style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: stores.map((store) {
            final selected = selectedIds.contains(store.id);
            return FilterChip(
              label: Text(store.name),
              selected: selected,
              onSelected: (_) {
                final updated = List<String>.from(selectedIds);
                if (selected) {
                  updated.remove(store.id);
                } else {
                  updated.add(store.id);
                }
                onChanged(updated);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _InventoryLinkTile extends StatelessWidget {
  const _InventoryLinkTile({
    required this.linkedItemName,
    required this.category,
    required this.onLink,
    required this.onClear,
    required this.colors,
    required this.textTheme,
  });

  final String? linkedItemName;
  final String category;
  final VoidCallback onLink;
  final VoidCallback onClear;
  final HoomiColors colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    if (linkedItemName != null) {
      return Row(
        children: [
          Icon(Icons.link, size: 16, color: colors.info),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Text(
              linkedItemName!,
              style: textTheme.bodySmall?.copyWith(color: colors.info),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 16),
            onPressed: onClear,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      );
    }

    return OutlinedButton.icon(
      onPressed: onLink,
      icon: const Icon(Icons.link, size: 16),
      label: Text('Link to ${category == 'food' ? 'food' : 'supplies'} item'),
      style: OutlinedButton.styleFrom(
        textStyle: textTheme.bodySmall,
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
      ),
    );
  }
}
