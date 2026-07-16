import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_aisle_row.dart';
import 'widgets/shopping_color_picker.dart';
import 'widgets/shopping_store_header_card.dart';
import 'widgets/store_aisle_category_map_sheet.dart';

class ShoppingStoreDetailScreen extends ConsumerStatefulWidget {
  const ShoppingStoreDetailScreen({super.key, required this.storeId});

  final String storeId;

  @override
  ConsumerState<ShoppingStoreDetailScreen> createState() =>
      _ShoppingStoreDetailScreenState();
}

class _ShoppingStoreDetailScreenState
    extends ConsumerState<ShoppingStoreDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(shoppingStoresControllerProvider.notifier)
          .loadStoreDetail(widget.storeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);

    final store =
        state.stores.where((s) => s.id == widget.storeId).firstOrNull;

    if (state.status == ShoppingStoresStatus.loading && store == null) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: AppBar(title: const Text('Store')),
        body: LoadingView(message: l10n.shoppingLoadingStore),
      );
    }

    if (store == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Store')),
        body: ErrorView(
          message: 'Store not found.',
          onRetry: () => Navigator.of(context).pop(),
          retryLabel: 'Go back',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(store.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit store',
            onPressed: () => _showEditSheet(context, store),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete store',
            onPressed: () => _showDeleteStoreConfirm(context, store),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref
              .read(shoppingStoresControllerProvider.notifier)
              .loadStoreDetail(widget.storeId);
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: ShoppingStoreHeaderCard(store: store),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
                child: SectionHeader(label: 'Aisles'),
              ),
            ),
            if (store.aisles.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Text(
                    'No aisles yet. Add one to group items by location.',
                  ),
                ),
              )
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => ShoppingAisleRow(
                    aisle: store.aisles[i],
                    onMoveUp: () => _moveAisle(store, i, -1),
                    onMoveDown: () => _moveAisle(store, i, 1),
                    onDelete: () => _deleteAisle(store, i),
                  ),
                  childCount: store.aisles.length,
                ),
              ),
            const SliverToBoxAdapter(
              child: SizedBox(height: HoomiSpacing.xl2),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
                child: Row(
                  children: [
                    const Expanded(
                      child: SectionHeader(
                        label: 'Category ↔ Aisle mapping',
                      ),
                    ),
                    TextButton(
                      onPressed: () => _openMappingEditor(context, store),
                      child: const Text('Edit'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _moveAisle(StoreOut store, int index, int delta) async {
    final next = index + delta;
    if (next < 0 || next >= store.aisles.length) return;
    final list = List<StoreAisle>.of(store.aisles);
    final tmp = list[index];
    list[index] = list[next];
    list[next] = tmp;
    final renumbered = [
      for (var i = 0; i < list.length; i++) list[i].copyWith(position: i),
    ];
    await _persistAisles(store, renumbered);
  }

  Future<void> _deleteAisle(StoreOut store, int index) async {
    final removed = store.aisles[index];
    final remaining = [
      for (var i = 0; i < store.aisles.length; i++)
        if (i != index) store.aisles[i],
    ];
    final renumbered = [
      for (var i = 0; i < remaining.length; i++) remaining[i].copyWith(position: i),
    ];
    final nextMap = Map<String, List<String>>.of(store.aisleCategoryMap)
      ..remove(removed.id ?? removed.name);
    await ref
        .read(shoppingStoresControllerProvider.notifier)
        .updateStore(
          store.id,
          StoreUpdate(
            name: store.name,
            description: store.description,
            address: store.address,
            color: store.color,
            aisles: renumbered,
            aisleCategoryMap: nextMap,
          ),
        );
  }

  Future<void> _persistAisles(StoreOut store, List<StoreAisle> aisles) async {
    await ref
        .read(shoppingStoresControllerProvider.notifier)
        .updateStore(
          store.id,
          StoreUpdate(
            name: store.name,
            description: store.description,
            address: store.address,
            color: store.color,
            aisles: aisles,
            aisleCategoryMap: store.aisleCategoryMap,
          ),
        );
  }

  void _openMappingEditor(BuildContext context, StoreOut store) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StoreAisleCategoryMapSheet(store: store),
    );
  }

  void _showEditSheet(BuildContext context, StoreOut store) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ShoppingStoreEditSheet(store: store),
    );
  }

  void _showDeleteStoreConfirm(BuildContext context, StoreOut store) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete "${store.name}"?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () async {
              Navigator.of(ctx).pop();
              final navigator = Navigator.of(context);
              final stateBefore =
                  ref.read(shoppingStoresControllerProvider);
              await ref
                  .read(shoppingStoresControllerProvider.notifier)
                  .deleteStore(store.id);
              if (!mounted) return;
              // ponytail: only pop on success.
              final stateAfter =
                  ref.read(shoppingStoresControllerProvider);
              if (stateAfter.mutationStatus == ShoppingMutationStatus.success ||
                  (stateBefore.stores.any((s) => s.id == store.id) &&
                      !stateAfter.stores.any((s) => s.id == store.id))) {
                navigator.pop();
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

// ─── Edit Store Sheet (full payload) ─────────────────────────────────────────

class _ShoppingStoreEditSheet extends ConsumerStatefulWidget {
  const _ShoppingStoreEditSheet({required this.store});

  final StoreOut store;

  @override
  ConsumerState<_ShoppingStoreEditSheet> createState() =>
      _ShoppingStoreEditSheetState();
}

class _ShoppingStoreEditSheetState
    extends ConsumerState<_ShoppingStoreEditSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _notesController;
  late String _color;
  late List<StoreAisle> _aisles;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.store.name);
    _addressController = TextEditingController(text: widget.store.address);
    _notesController = TextEditingController(text: widget.store.description);
    _color = widget.store.color.isEmpty ? '#FF7043' : widget.store.color;
    _aisles = List.of(widget.store.aisles);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _addAisle() {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    setState(() {
      _aisles = [
        ..._aisles,
        StoreAisle(id: id, name: 'New aisle', position: _aisles.length),
      ];
    });
  }

  void _renameAisle(int index, String name) {
    setState(() {
      _aisles = [
        for (var i = 0; i < _aisles.length; i++)
          if (i == index) _aisles[i].copyWith(name: name) else _aisles[i],
      ];
    });
  }

  void _removeAisle(int index) {
    setState(() {
      _aisles = [
        for (var i = 0; i < _aisles.length; i++)
          if (i != index) _aisles[i].copyWith(position: i),
      ];
    });
  }

  void _moveAisleLocal(int index, int delta) {
    final next = index + delta;
    if (next < 0 || next >= _aisles.length) return;
    setState(() {
      final list = List<StoreAisle>.of(_aisles);
      final tmp = list[index];
      list[index] = list[next];
      list[next] = tmp;
      _aisles = [
        for (var i = 0; i < list.length; i++)
          list[i].copyWith(position: i),
      ];
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(shoppingStoresControllerProvider.notifier).updateStore(
          widget.store.id,
          StoreUpdate(
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            description: _notesController.text.trim(),
            color: _color,
            aisles: _aisles,
            aisleCategoryMap: widget.store.aisleCategoryMap,
          ),
        );
    if (!mounted) return;
    final state = ref.read(shoppingStoresControllerProvider);
    if (state.mutationStatus == ShoppingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Store updated')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Could not update store. Try again.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final isSubmitting =
        state.mutationStatus == ShoppingMutationStatus.submitting;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .extension<HoomiColors>()!
                          .hairline,
                      borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusFull),
                    ),
                  ),
                ),
                const SectionHeader(label: 'Edit Store'),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Store name'),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Address'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(labelText: 'Notes'),
                  maxLines: 2,
                ),
                const SizedBox(height: HoomiSpacing.md),
                const SectionHeader(label: 'Color'),
                const SizedBox(height: HoomiSpacing.sm),
                ShoppingColorPicker(
                  value: _color,
                  onChanged: (c) => setState(() => _color = c),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    const Expanded(child: SectionHeader(label: 'Aisles')),
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                      onPressed: _addAisle,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                if (_aisles.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                    child: Text('No aisles. Tap "Add" to create one.'),
                  )
                else
                  ..._aisles.asMap().entries.map(
                        (entry) => Padding(
                          padding:
                              const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: entry.value.name,
                                  decoration: InputDecoration(
                                    labelText:
                                        'Aisle ${entry.value.position + 1}',
                                  ),
                                  onChanged: (v) => _renameAisle(entry.key, v),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.arrow_upward),
                                tooltip: 'Move up',
                                onPressed: entry.key == 0
                                    ? null
                                    : () => _moveAisleLocal(entry.key, -1),
                              ),
                              IconButton(
                                icon: const Icon(Icons.arrow_downward),
                                tooltip: 'Move down',
                                onPressed:
                                    entry.key == _aisles.length - 1
                                        ? null
                                        : () => _moveAisleLocal(entry.key, 1),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete',
                                onPressed: () => _removeAisle(entry.key),
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: const Text('Dismiss'),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: isSubmitting ? null : _submit,
                        child: isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2),
                              )
                            : const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}