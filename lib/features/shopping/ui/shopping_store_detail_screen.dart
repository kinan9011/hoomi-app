import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_aisle_row.dart';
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
    // Load aisles for this store on entry
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(shoppingStoresControllerProvider.notifier)
          .loadAisles(widget.storeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);

    final store =
        state.stores.where((s) => s.id == widget.storeId).firstOrNull;
    final aisles = state.aislesCache[widget.storeId] ?? const <AisleOut>[];

    if (state.status == ShoppingStoresStatus.loading && store == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Store')),
        body: const LoadingView(message: 'Loading store...'),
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
        onRefresh: () =>
            ref.read(shoppingStoresControllerProvider.notifier).load(),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: ShoppingStoreHeaderCard(
                  store: store,
                  aisleCount: aisles.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      child: SectionHeader(
                        label: 'Aisles',
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      tooltip: 'Add aisle',
                      onPressed: () =>
                          _showCreateAisleSheet(context, store.id, aisles),
                    ),
                  ],
                ),
              ),
            ),
            if (aisles.isEmpty)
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
                    aisle: aisles[i],
                    onEdit: () =>
                        _showEditAisleSheet(context, store.id, aisles[i]),
                    onDelete: () =>
                        _showDeleteAisleConfirm(context, store.id, aisles[i]),
                  ),
                  childCount: aisles.length,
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
                      onPressed: () => _openMappingEditor(context, aisles),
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

  Future<void> _openMappingEditor(
    BuildContext context,
    List<AisleOut> aisles,
  ) async {
    await ref
        .read(shoppingStoresControllerProvider.notifier)
        .loadAisleMapping(widget.storeId);
    if (!mounted) return;
    final mapping = ref
        .read(shoppingStoresControllerProvider)
        .aisleMappingCache[widget.storeId];
    if (mapping == null) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load mapping.')),
      );
      return;
    }
    if (!context.mounted) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StoreAisleCategoryMapSheet(
        storeId: widget.storeId,
        aisles: aisles,
        mapping: mapping,
      ),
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
              await ref
                  .read(shoppingStoresControllerProvider.notifier)
                  .deleteStore(store.id);
              if (mounted) Navigator.of(context).pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showCreateAisleSheet(
      BuildContext context, String storeId, List<AisleOut> aisles) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) =>
          _ShoppingAisleCreateSheet(storeId: storeId, currentCount: aisles.length),
    );
  }

  void _showEditAisleSheet(
      BuildContext context, String storeId, AisleOut aisle) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ShoppingAisleEditSheet(storeId: storeId, aisle: aisle),
    );
  }

  void _showDeleteAisleConfirm(
      BuildContext context, String storeId, AisleOut aisle) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete aisle "${aisle.name}"?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () {
              Navigator.of(ctx).pop();
              ref
                  .read(shoppingStoresControllerProvider.notifier)
                  .deleteAisle(storeId, aisle.id);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

// ─── Create Aisle Sheet ───────────────────────────────────────────────────────

class _ShoppingAisleCreateSheet extends ConsumerStatefulWidget {
  const _ShoppingAisleCreateSheet({
    required this.storeId,
    required this.currentCount,
  });

  final String storeId;
  final int currentCount;

  @override
  ConsumerState<_ShoppingAisleCreateSheet> createState() =>
      _ShoppingAisleCreateSheetState();
}

class _ShoppingAisleCreateSheetState
    extends ConsumerState<_ShoppingAisleCreateSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(shoppingStoresControllerProvider.notifier).createAisle(
          widget.storeId,
          AisleCreate(
            name: _nameController.text.trim(),
            order: widget.currentCount,
          ),
        );
    if (!mounted) return;
    final state = ref.read(shoppingStoresControllerProvider);
    if (state.mutationStatus == ShoppingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Aisle added')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not add aisle. Try again.')));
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
          child: Padding(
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
                const SectionHeader(label: 'New Aisle'),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Aisle name',
                    hintText: 'e.g. Produce',
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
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

// ─── Edit Aisle Sheet ─────────────────────────────────────────────────────────

class _ShoppingAisleEditSheet extends ConsumerStatefulWidget {
  const _ShoppingAisleEditSheet({
    required this.storeId,
    required this.aisle,
  });

  final String storeId;
  final AisleOut aisle;

  @override
  ConsumerState<_ShoppingAisleEditSheet> createState() =>
      _ShoppingAisleEditSheetState();
}

class _ShoppingAisleEditSheetState
    extends ConsumerState<_ShoppingAisleEditSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.aisle.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(shoppingStoresControllerProvider.notifier).updateAisle(
          widget.storeId,
          widget.aisle.id,
          AisleUpdate(
            name: _nameController.text.trim(),
            order: widget.aisle.order,
          ),
        );
    if (!mounted) return;
    final state = ref.read(shoppingStoresControllerProvider);
    if (state.mutationStatus == ShoppingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Aisle updated')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Could not update aisle. Try again.')));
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
          child: Padding(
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
                const SectionHeader(label: 'Edit Aisle'),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Aisle name'),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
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

// ─── Edit Store Sheet ─────────────────────────────────────────────────────────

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

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.store.name);
    _addressController = TextEditingController(text: widget.store.address);
    _notesController = TextEditingController(text: widget.store.description);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(shoppingStoresControllerProvider.notifier).updateStore(
          widget.store.id,
          StoreUpdate(
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            description: _notesController.text.trim(),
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
          child: Padding(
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
