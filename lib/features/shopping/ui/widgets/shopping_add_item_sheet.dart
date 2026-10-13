import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/pantry/widgets/pantry_unit_dropdown.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';
import 'shopping_detail_inline_add.dart' show findOpenShoppingDuplicate;
import 'shopping_ui_helpers.dart';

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
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  late final TextEditingController _notesController;
  late final TextEditingController _priceController;
  late final FocusNode _quantityFocus;
  late final FocusNode _priceFocus;
  late final FocusNode _notesFocus;

  String _selectedCategory = 'food';
  PantryUnit _unit = PantryUnit.piece;
  List<String> _selectedStoreIds = <String>[];
  bool _submitting = false;

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existingItem;
    _nameController = TextEditingController(text: item?.name ?? '');
    _quantityController = TextEditingController(
      text: item != null ? item.quantity.toString() : '1',
    );
    // The backend only accepts the pantry unit enum; legacy free-text units
    // fall back to "pieces".
    _unit = item == null ? PantryUnit.piece : PantryUnit.fromJson(item.unit);
    _notesController = TextEditingController(text: item?.notes ?? '');
    _priceController = TextEditingController(
      text: item == null || item.estimatedPrice == 0
          ? ''
          : (item.estimatedPrice / 100).toStringAsFixed(2),
    );
    _quantityFocus = FocusNode();
    _priceFocus = FocusNode();
    _notesFocus = FocusNode();

    if (item != null) {
      _selectedCategory = item.category;
      _selectedStoreIds = item.stores.map((store) => store.id).toList();
    } else {
      final defaultCategory = ref
          .read(shoppingDetailControllerProvider(widget.listId))
          .list
          ?.defaultCategory;
      if (defaultCategory == 'supplies') _selectedCategory = 'supplies';
    }
    _nameController.addListener(_onNameChanged);
  }

  void _onNameChanged() => setState(() {});

  void _stepQuantity(int delta) {
    final current = parseShoppingQuantity(_quantityController.text) ?? 1;
    final next = (current + delta).clamp(1, 9999);
    _quantityController.text = '$next';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _notesController.dispose();
    _priceController.dispose();
    _quantityFocus.dispose();
    _priceFocus.dispose();
    _notesFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context)!;
    final quantity = parseShoppingQuantity(_quantityController.text)!;
    final priceRaw = _priceController.text.trim();
    final estimatedPrice = priceRaw.isEmpty
        ? 0
        : parseShoppingMajorAmountToMinorUnits(
                priceRaw,
                Localizations.localeOf(context),
              ) ??
              0;
    final notifier = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    );
    final name = _nameController.text.trim();
    final notes = _notesController.text.trim();
    final storeIds = List<String>.of(_selectedStoreIds);

    setState(() => _submitting = true);
    final existing = widget.existingItem;
    final ok = existing != null
        // Start from the full current item: the PUT replaces every column,
        // so omitted actuals / pantry links would be wiped.
        ? await notifier.updateItem(
            existing.id,
            shoppingItemUpdateFrom(existing).copyWith(
              name: name,
              quantity: quantity,
              unit: _unit.toJson(),
              notes: notes,
              category: _selectedCategory,
              storeIds: storeIds,
              estimatedPrice: estimatedPrice,
            ),
          )
        : await notifier.addItem(
            ShoppingItemCreate(
              name: name,
              quantity: quantity,
              unit: _unit.toJson(),
              notes: notes,
              category: _selectedCategory,
              storeIds: storeIds,
              estimatedPrice: estimatedPrice,
            ),
          );
    if (!mounted) return;

    if (!ok) {
      setState(() => _submitting = false);
      _showMessage(
        _isEditing
            ? l10n.shoppingItemUpdateFailure
            : l10n.shoppingItemAddFailure,
      );
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          _isEditing ? l10n.shoppingItemUpdated : l10n.shoppingItemAdded,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stores = ref.watch(_addItemStoresProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final duplicate = findOpenShoppingDuplicate(
      ref.watch(shoppingDetailControllerProvider(widget.listId)).items,
      _nameController.text,
      exceptId: widget.existingItem?.id,
    );

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _isEditing
                        ? l10n.shoppingEditItemTitle
                        : l10n.shoppingAddItem,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  TextFormField(
                    controller: _nameController,
                    autofocus: !_isEditing,
                    maxLength: 255,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => _quantityFocus.requestFocus(),
                    decoration: InputDecoration(
                      labelText: l10n.shoppingItemNameLabel,
                      hintText: l10n.shoppingItemNameHint,
                      counterText: '',
                      helperText: duplicate == null
                          ? null
                          : l10n.shoppingItemDuplicateWarning,
                      helperStyle: TextStyle(color: colors.tertiary),
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? l10n.shoppingItemNameRequired
                        : null,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final stack = constraints.maxWidth < 420;
                      final quantityField = TextFormField(
                        controller: _quantityController,
                        focusNode: _quantityFocus,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => _priceFocus.requestFocus(),
                        decoration: InputDecoration(
                          labelText: l10n.shoppingQuantityLabel,
                          prefixIcon: IconButton(
                            tooltip: l10n.shoppingQuantityDecrease,
                            icon: const Icon(Icons.remove),
                            onPressed: _submitting
                                ? null
                                : () => _stepQuantity(-1),
                          ),
                          suffixIcon: IconButton(
                            tooltip: l10n.shoppingQuantityIncrease,
                            icon: const Icon(Icons.add),
                            onPressed: _submitting
                                ? null
                                : () => _stepQuantity(1),
                          ),
                        ),
                        validator: (value) {
                          final parsed = parseShoppingQuantity(value ?? '');
                          if (parsed == null) {
                            return l10n.shoppingQuantityInvalid;
                          }
                          if (parsed <= 0) {
                            return l10n.shoppingQuantityMustBePositive;
                          }
                          return null;
                        },
                      );
                      final unitField = PantryUnitDropdown(
                        value: _unit,
                        decoration: InputDecoration(
                          labelText: l10n.shoppingUnitLabel,
                        ),
                        onChanged: (value) {
                          if (value != null) setState(() => _unit = value);
                        },
                      );

                      if (stack) {
                        return Column(
                          children: [
                            quantityField,
                            const SizedBox(height: HoomiSpacing.md),
                            unitField,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: quantityField),
                          const SizedBox(width: HoomiSpacing.md),
                          Expanded(child: unitField),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedCategory,
                    decoration: InputDecoration(
                      labelText: l10n.shoppingItemCategoryLabel,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'food',
                        child: Text(l10n.shoppingCategoryFood),
                      ),
                      DropdownMenuItem(
                        value: 'supplies',
                        child: Text(l10n.shoppingCategorySupplies),
                      ),
                    ],
                    onChanged: _submitting
                        ? null
                        : (value) {
                            if (value != null) {
                              setState(() => _selectedCategory = value);
                            }
                          },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _priceController,
                    focusNode: _priceFocus,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => _notesFocus.requestFocus(),
                    decoration: InputDecoration(
                      labelText: l10n.shoppingEstimatedPriceLabel,
                      helperText: l10n.shoppingMoneyInputHelper,
                    ),
                    validator: (value) {
                      final raw = value?.trim() ?? '';
                      if (raw.isEmpty) return null;
                      final parsed = parseShoppingMajorAmountToMinorUnits(
                        raw,
                        Localizations.localeOf(context),
                      );
                      if (parsed == null) return l10n.shoppingPriceInvalid;
                      if (parsed < 0) return l10n.shoppingPriceNonNegative;
                      return null;
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _notesController,
                    focusNode: _notesFocus,
                    minLines: 2,
                    maxLines: 4,
                    maxLength: 1000,
                    textInputAction: TextInputAction.newline,
                    decoration: InputDecoration(
                      labelText: l10n.shoppingNotesOptionalLabel,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    l10n.shoppingStoresOptionalLabel,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  stores.when(
                    data: (list) {
                      if (list.isEmpty) {
                        return Text(
                          l10n.shoppingNoStoresSaved,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        );
                      }
                      return Wrap(
                        spacing: HoomiSpacing.xs,
                        runSpacing: HoomiSpacing.xs,
                        children: [
                          for (final store in list)
                            FilterChip(
                              label: Text(store.name),
                              selected: _selectedStoreIds.contains(store.id),
                              onSelected: _submitting
                                  ? null
                                  : (selected) {
                                      setState(() {
                                        if (selected) {
                                          _selectedStoreIds.add(store.id);
                                        } else {
                                          _selectedStoreIds.remove(store.id);
                                        }
                                      });
                                    },
                            ),
                        ],
                      );
                    },
                    loading: () => const LinearProgressIndicator(),
                    error: (_, _) => Row(
                      children: [
                        Expanded(child: Text(l10n.shoppingStoresLoadFailure)),
                        TextButton(
                          onPressed: () =>
                              ref.invalidate(_addItemStoresProvider),
                          child: Text(l10n.shoppingRetry),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  OverflowBar(
                    alignment: MainAxisAlignment.end,
                    spacing: HoomiSpacing.sm,
                    overflowSpacing: HoomiSpacing.sm,
                    children: [
                      OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: Text(l10n.shoppingDismiss),
                      ),
                      FilledButton.icon(
                        onPressed: _submitting ? null : _submit,
                        icon: _submitting
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(
                                _isEditing ? Icons.save_outlined : Icons.add,
                              ),
                        label: Text(
                          _isEditing ? l10n.shoppingSave : l10n.shoppingAddItem,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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
