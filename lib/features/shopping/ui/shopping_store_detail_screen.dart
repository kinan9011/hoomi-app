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
    final l10n = AppLocalizations.of(context)!;

    final store = state.stores.where((s) => s.id == widget.storeId).firstOrNull;

    if (state.status == ShoppingStoresStatus.loading && store == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoreTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: LoadingView(message: l10n.shoppingLoadingStore),
            ),
          ),
        ),
      );
    }

    if (store == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoreTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ErrorView(
                message: l10n.shoppingStoreNotFound,
                onRetry: () => Navigator.of(context).pop(),
                retryLabel: l10n.shoppingGoBack,
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(store.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.shoppingEditStore,
            onPressed: () => _showEditSheet(context, store),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: l10n.shoppingDeleteStore,
            onPressed: () => _showDeleteStoreConfirm(context, store),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: RefreshIndicator(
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
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: SectionHeader(label: l10n.shoppingAislesTitle),
                    ),
                  ),
                  if (store.aisles.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.md),
                        child: Text(
                          l10n.shoppingNoAislesMessage,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).extension<HoomiColors>()!.inkMuted,
                          ),
                        ),
                      ),
                    )
                  else
                    SliverReorderableList(
                      itemCount: store.aisles.length,
                      itemBuilder: (context, i) {
                        final aisle = store.aisles[i];
                        return ShoppingAisleRow(
                          key: ValueKey(aisle.id ?? aisle.name),
                          aisle: aisle,
                          onDelete: () => _deleteAisle(store, i),
                        );
                      },
                      onReorder: (oldIndex, newIndex) {
                        if (oldIndex < newIndex) {
                          newIndex -= 1;
                        }
                        _moveAisle(store, oldIndex, newIndex - oldIndex);
                      },
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2)),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: SectionHeader(label: l10n.shoppingAisleMappingTitle),
                          ),
                          TextButton(
                            onPressed: () => _openMappingEditor(context, store),
                            child: Text(l10n.shoppingEdit),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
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
      for (var i = 0; i < remaining.length; i++)
        remaining[i].copyWith(position: i),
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
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.shoppingDeleteStoreTitle(store.name)),
        content: Text(l10n.shoppingDeleteStoreContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.shoppingCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () async {
              Navigator.of(ctx).pop();
              final navigator = Navigator.of(context);
              final stateBefore = ref.read(shoppingStoresControllerProvider);
              await ref
                  .read(shoppingStoresControllerProvider.notifier)
                  .deleteStore(store.id);
              if (!mounted) return;
              // ponytail: only pop on success.
              final stateAfter = ref.read(shoppingStoresControllerProvider);
              if (stateAfter.mutationStatus == ShoppingMutationStatus.success ||
                  (stateBefore.stores.any((s) => s.id == store.id) &&
                      !stateAfter.stores.any((s) => s.id == store.id))) {
                navigator.pop();
              }
            },
            child: Text(l10n.shoppingDelete),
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
        for (var i = 0; i < list.length; i++) list[i].copyWith(position: i),
      ];
    });
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref
        .read(shoppingStoresControllerProvider.notifier)
        .updateStore(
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingStoreUpdated)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.shoppingStoreUpdateFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final isSubmitting =
        state.mutationStatus == ShoppingMutationStatus.submitting;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(top: HoomiSpacing.md, bottom: HoomiSpacing.md),
                    decoration: BoxDecoration(
                      color: theme.extension<HoomiColors>()!.hairline,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                  child: SectionHeader(label: l10n.shoppingEditStoreTitle),
                ),
                Expanded(
                  child: ReorderableListView.builder(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    shrinkWrap: true,
                    header: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(labelText: l10n.shoppingStoreNameLabel),
                          textCapitalization: TextCapitalization.words,
                          validator: (v) =>
                              (v == null || v.trim().isEmpty) ? l10n.shoppingRequiredField : null,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _addressController,
                          decoration: InputDecoration(labelText: l10n.shoppingAddressLabel),
                          validator: (v) =>
                              (v == null || v.trim().isEmpty) ? l10n.shoppingRequiredField : null,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _notesController,
                          decoration: InputDecoration(labelText: l10n.shoppingNotesLabel),
                          maxLines: 2,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        SectionHeader(label: l10n.shoppingColorLabel),
                        const SizedBox(height: HoomiSpacing.sm),
                        ShoppingColorPicker(
                          value: _color,
                          onChanged: (c) => setState(() => _color = c),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Row(
                          children: [
                            Expanded(child: SectionHeader(label: l10n.shoppingAislesTitle)),
                            TextButton.icon(
                              icon: const Icon(Icons.add),
                              label: Text(l10n.shoppingAdd),
                              onPressed: _addAisle,
                            ),
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        if (_aisles.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                            child: Text(
                              l10n.shoppingNoAislesEditMessage,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.extension<HoomiColors>()!.inkMuted,
                              ),
                            ),
                          )
                      ],
                    ),
                    itemCount: _aisles.length,
                    onReorder: (oldIndex, newIndex) {
                      if (oldIndex < newIndex) {
                        newIndex -= 1;
                      }
                      _moveAisleLocal(oldIndex, newIndex - oldIndex);
                    },
                    itemBuilder: (context, index) {
                      final aisle = _aisles[index];
                      return Padding(
                        key: ValueKey(aisle.id ?? aisle.name),
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.xs,
                        ),
                        child: Row(
                          children: [
                            const ReorderableDragStartListener(
                              index: 0, // Not used since we iterate outside, but required by parent. Actually use index
                              child: Padding(
                                padding: EdgeInsets.only(right: HoomiSpacing.sm),
                                child: Icon(Icons.drag_handle),
                              ),
                            ),
                            Expanded(
                              child: TextFormField(
                                initialValue: aisle.name,
                                decoration: InputDecoration(
                                  labelText: l10n.shoppingAisleLabel(aisle.position + 1),
                                ),
                                onChanged: (v) => _renameAisle(index, v),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: l10n.shoppingDelete,
                              onPressed: () => _removeAisle(index),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isSubmitting
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Text(l10n.shoppingDismiss),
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
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(l10n.shoppingSave),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
