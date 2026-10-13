import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../data/shopping_repository.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_aisle_row.dart';
import 'widgets/shopping_store_form_sheet.dart';
import 'widgets/shopping_store_header_card.dart';
import 'widgets/store_aisle_category_map_sheet.dart';

class ShoppingStoreDetailScreen extends ConsumerStatefulWidget {
  const ShoppingStoreDetailScreen({
    super.key,
    required this.storeId,
    required this.showAppBar,
  });

  final bool showAppBar;
  final String storeId;

  @override
  ConsumerState<ShoppingStoreDetailScreen> createState() =>
      _ShoppingStoreDetailScreenState();
}

class _ShoppingStoreDetailScreenState
    extends ConsumerState<ShoppingStoreDetailScreen> {
  bool _isAisleMutationInProgress = false;
  bool _isStoreMutationInProgress = false;
  bool _isLoadingDetail = true;
  StoreDetailLoadResult? _detailResult;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadStore();
    });
  }

  @override
  void didUpdateWidget(covariant ShoppingStoreDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.storeId != widget.storeId) {
      _loadStore();
    }
  }

  Future<void> _loadStore() async {
    final storeId = widget.storeId;
    if (mounted) setState(() => _isLoadingDetail = true);
    final result = await ref
        .read(shoppingStoresControllerProvider.notifier)
        .loadStoreDetail(storeId);
    // Ignore a late answer for a store this screen no longer shows.
    if (!mounted || storeId != widget.storeId) return;
    setState(() {
      _isLoadingDetail = false;
      _detailResult = result;
    });
  }

  /// Back to wherever the user came from, or the store list after a deep link.
  void _leave() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.shoppingStores_);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final store = state.stores
        .where((candidate) => candidate.id == widget.storeId)
        .firstOrNull;

    return Scaffold(
      appBar: widget.showAppBar ? AppBar(leading: shellLeading(context)) : null,
      body: HoomiFoldAwarePane(
        child: SafeArea(
          top: !widget.showAppBar,
          child: HoomiOneUiResponsiveContent(
            maxWidth: 1200,
            child: RefreshIndicator(
              onRefresh: _loadStore,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: _buildSlivers(context, state.status, store),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSlivers(
    BuildContext context,
    ShoppingStoresStatus status,
    StoreOut? store,
  ) {
    final l10n = AppLocalizations.of(context)!;

    final notFound =
        store == null && _detailResult == StoreDetailLoadResult.notFound;
    final detailFailed =
        !_isLoadingDetail && _detailResult == StoreDetailLoadResult.failed;
    final failed = detailFailed || status == ShoppingStoresStatus.failure;

    if (store == null && !notFound && (_isLoadingDetail || !failed)) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xl,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: _FallbackPageHeader(title: l10n.shoppingStoreTitle),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(message: l10n.shoppingLoadingStore),
        ),
      ];
    }

    if (store == null) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xl,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: _FallbackPageHeader(title: l10n.shoppingStoreTitle),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: notFound
                ? l10n.shoppingStoreNotFound
                : l10n.shoppingStoresLoadFailure,
            onRetry: notFound ? _leave : _loadStore,
            retryLabel: notFound ? l10n.shoppingGoBack : l10n.shoppingRetry,
          ),
        ),
      ];
    }

    final mappedCategoryCount = store.aisleCategoryMap.values
        .expand((ids) => ids)
        .toSet()
        .length;
    final actionsDisabled =
        _isAisleMutationInProgress || _isStoreMutationInProgress;

    return <Widget>[
      SliverPadding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.xl,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        sliver: SliverToBoxAdapter(
          child: ShoppingStoreHeaderCard(store: store),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        sliver: SliverToBoxAdapter(
          child: _StoreActionBar(
            disabled: actionsDisabled,
            onEdit: () => _showEditSheet(context, store),
            onDelete: () => _deleteStore(store),
          ),
        ),
      ),
      if (status == ShoppingStoresStatus.loading || _isLoadingDetail)
        const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
      // Only the detail fetch matters once the store is on screen; a failed
      // list refresh elsewhere must not flag this page.
      if (detailFailed)
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: HoomiInlineErrorBanner(
              message: l10n.shoppingStoresLoadFailure,
              retryLabel: l10n.shoppingRetry,
              onRetry: _loadStore,
            ),
          ),
        ),
      SliverPadding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.md,
        ),
        sliver: SliverToBoxAdapter(
          child: _StoreDetailContent(
            store: store,
            mappedCategoryCount: mappedCategoryCount,
            aisleMutationInProgress: _isAisleMutationInProgress,
            onReorder: (oldIndex, newIndex) =>
                _reorderAisles(store, oldIndex, newIndex),
            onDeleteAisle: (index) => _deleteAisle(store, index),
            onAddAisle: actionsDisabled ? null : () => _addAisle(store),
            onEditMapping: () => _openMappingEditor(context, store),
          ),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2)),
    ];
  }

  Future<void> _reorderAisles(
    StoreOut store,
    int oldIndex,
    int newIndex,
  ) async {
    if (_isAisleMutationInProgress) return;
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (oldIndex == newIndex) return;

    final reordered = List<StoreAisle>.of(store.aisles);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);
    final renumbered = _renumberAisles(reordered);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;

    // The controller applies the new order optimistically, so the list does
    // not snap back while saving; it rolls back if the save fails.
    setState(() => _isAisleMutationInProgress = true);
    final succeeded = await _updateStore(
      store,
      aisles: renumbered,
      aisleCategoryMap: store.aisleCategoryMap,
    );
    if (!mounted) return;
    setState(() => _isAisleMutationInProgress = false);

    if (!succeeded) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingAisleReorderFailed)),
      );
    }
  }

  Future<void> _deleteAisle(StoreOut store, int index) async {
    if (_isAisleMutationInProgress) return;
    final aisle = store.aisles[index];
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingDeleteAisleTitle(aisle.name)),
        content: Text(l10n.shoppingDeleteAisleContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(
                dialogContext,
              ).extension<HoomiColors>()!.danger,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final remaining = List<StoreAisle>.of(store.aisles)..removeAt(index);
    final renumbered = _renumberAisles(remaining);
    final nextMap = Map<String, List<String>>.of(store.aisleCategoryMap)
      ..remove(aisle.id ?? aisle.name);
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _isAisleMutationInProgress = true);
    final succeeded = await _updateStore(
      store,
      aisles: renumbered,
      aisleCategoryMap: nextMap,
    );
    if (!mounted) return;
    setState(() => _isAisleMutationInProgress = false);

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          succeeded
              ? l10n.shoppingAisleDeleted
              : l10n.shoppingAisleDeleteFailed,
        ),
      ),
    );
  }

  Future<void> _addAisle(StoreOut store) async {
    if (_isAisleMutationInProgress) return;
    final l10n = AppLocalizations.of(context)!;
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _AddAisleDialog(
        defaultName: l10n.shoppingStoreAisleNumber(store.aisles.length + 1),
      ),
    );
    if (name == null || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final normalized = normalizeStoreAisles(
      store.aisles,
      store.aisleCategoryMap,
    );
    final aisles = _renumberAisles([
      ...normalized.aisles,
      StoreAisle(id: newStoreAisleId(), name: name, position: 0),
    ]);

    setState(() => _isAisleMutationInProgress = true);
    final succeeded = await _updateStore(
      store,
      aisles: aisles,
      aisleCategoryMap: normalized.categoryMap,
    );
    if (!mounted) return;
    setState(() => _isAisleMutationInProgress = false);
    if (!succeeded) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingStoreAddAisleFailed)),
      );
    }
  }

  List<StoreAisle> _renumberAisles(List<StoreAisle> aisles) {
    return <StoreAisle>[
      for (var i = 0; i < aisles.length; i++) aisles[i].copyWith(position: i),
    ];
  }

  Future<bool> _updateStore(
    StoreOut store, {
    required List<StoreAisle> aisles,
    required Map<String, List<String>> aisleCategoryMap,
  }) {
    return ref
        .read(shoppingStoresControllerProvider.notifier)
        .updateStore(
          store.id,
          StoreUpdate(
            name: store.name,
            description: store.description,
            address: store.address,
            color: store.color,
            aisles: aisles,
            aisleCategoryMap: aisleCategoryMap,
          ),
        );
  }

  void _openMappingEditor(BuildContext context, StoreOut store) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (_) => StoreAisleCategoryMapSheet(store: store),
    );
  }

  void _showEditSheet(BuildContext context, StoreOut store) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (_) => ShoppingStoreFormSheet.edit(store: store),
    );
  }

  Future<void> _deleteStore(StoreOut store) async {
    if (_isStoreMutationInProgress) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingDeleteStoreTitle(store.name)),
        content: Text(l10n.shoppingDeleteStoreContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(
                dialogContext,
              ).extension<HoomiColors>()!.danger,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isStoreMutationInProgress = true);

    final succeeded = await ref
        .read(shoppingStoresControllerProvider.notifier)
        .deleteStore(store.id);

    if (!mounted) return;
    if (succeeded) {
      _leave();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shoppingStoreDeleted)),
      );
      return;
    }

    setState(() => _isStoreMutationInProgress = false);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.shoppingStoreDeleteFailed)),
    );
  }
}

class _FallbackPageHeader extends StatelessWidget {
  const _FallbackPageHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _StoreActionBar extends StatelessWidget {
  const _StoreActionBar({
    required this.disabled,
    required this.onEdit,
    required this.onDelete,
  });

  final bool disabled;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        FilledButton.tonalIcon(
          onPressed: disabled ? null : onEdit,
          icon: const Icon(Icons.edit_outlined),
          label: Text(l10n.shoppingEditStore),
        ),
        OutlinedButton.icon(
          onPressed: disabled ? null : onDelete,
          style: OutlinedButton.styleFrom(foregroundColor: colors.danger),
          icon: const Icon(Icons.delete_outline),
          label: Text(l10n.shoppingDeleteStore),
        ),
      ],
    );
  }
}

class _StoreDetailContent extends StatelessWidget {
  const _StoreDetailContent({
    required this.store,
    required this.mappedCategoryCount,
    required this.aisleMutationInProgress,
    required this.onReorder,
    required this.onDeleteAisle,
    required this.onAddAisle,
    required this.onEditMapping,
  });

  final StoreOut store;
  final int mappedCategoryCount;
  final bool aisleMutationInProgress;
  final void Function(int oldIndex, int newIndex) onReorder;
  final ValueChanged<int> onDeleteAisle;
  final VoidCallback? onAddAisle;
  final VoidCallback onEditMapping;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final aisles = _AislesPanel(
          store: store,
          mutationInProgress: aisleMutationInProgress,
          onReorder: onReorder,
          onDeleteAisle: onDeleteAisle,
          onAddAisle: onAddAisle,
        );
        final mapping = _MappingPanel(
          mappedCategoryCount: mappedCategoryCount,
          hasAisles: store.aisles.isNotEmpty,
          onEdit: onEditMapping,
        );

        if (constraints.maxWidth < 840) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              aisles,
              const SizedBox(height: HoomiSpacing.md),
              mapping,
              const SizedBox(height: HoomiSpacing.md),
              _StoreListsPanel(storeId: store.id),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: aisles),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  mapping,
                  const SizedBox(height: HoomiSpacing.md),
                  _StoreListsPanel(storeId: store.id),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AislesPanel extends StatelessWidget {
  const _AislesPanel({
    required this.store,
    required this.mutationInProgress,
    required this.onReorder,
    required this.onDeleteAisle,
    required this.onAddAisle,
  });

  final StoreOut store;
  final bool mutationInProgress;
  final void Function(int oldIndex, int newIndex) onReorder;
  final ValueChanged<int> onDeleteAisle;
  final VoidCallback? onAddAisle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(label: l10n.shoppingAislesTitle),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        l10n.shoppingStoreManageDescription,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                IconButton(
                  onPressed: onAddAisle,
                  tooltip: l10n.shoppingStoreAddAisleTitle,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (mutationInProgress)
              const Padding(
                padding: EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            if (store.aisles.isEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: HoomiSpacing.lg,
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.view_agenda_outlined,
                      size: 40,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.shoppingNoAislesMessage,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    FilledButton.tonalIcon(
                      onPressed: onAddAisle,
                      icon: const Icon(Icons.add),
                      label: Text(l10n.shoppingStoreAddAisleTitle),
                    ),
                  ],
                ),
              )
            else
              ReorderableListView.builder(
                buildDefaultDragHandles: false,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: store.aisles.length,
                onReorder: mutationInProgress ? (_, _) {} : onReorder,
                itemBuilder: (context, index) {
                  final aisle = store.aisles[index];
                  return ShoppingAisleRow(
                    // Index-qualified: legacy aisles may share an empty id.
                    key: ValueKey('${aisle.id}-$index'),
                    aisle: aisle,
                    reorderIndex: index,
                    reorderEnabled: !mutationInProgress,
                    deleteEnabled: !mutationInProgress,
                    onDelete: () => onDeleteAisle(index),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Non-template lists tied to a store (`GET /shopping/lists?storeId=`),
/// archived ones left out.
final _storeListsProvider = FutureProvider.autoDispose
    .family<List<ShoppingListOut>, String>((ref, storeId) async {
      final lists = await ref
          .read(shoppingRepositoryProvider)
          .fetchLists(ShoppingListQuery(storeId: storeId, isTemplate: false));
      return lists
          .where(
            (l) =>
                !l.isTemplate &&
                l.storeId == storeId &&
                l.status != ShoppingListStatus.archived,
          )
          .toList(growable: false);
    });

class _StoreListsPanel extends ConsumerWidget {
  const _StoreListsPanel({required this.storeId});

  final String storeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final lists = ref.watch(_storeListsProvider(storeId));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(label: l10n.shoppingStoreListsTitle),
            const SizedBox(height: HoomiSpacing.xs),
            lists.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => HoomiInlineErrorBanner(
                message: l10n.shoppingListsLoadFailure,
                retryLabel: l10n.shoppingRetry,
                onRetry: () => ref.invalidate(_storeListsProvider(storeId)),
              ),
              data: (items) => items.isEmpty
                  ? Text(
                      l10n.shoppingStoreListsEmpty,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.inkMuted,
                      ),
                    )
                  : Column(
                      children: [
                        for (final list in items)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.checklist_outlined),
                            title: Text(
                              list.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              l10n.shoppingHeaderCheckedCount(
                                list.checkedCount,
                                list.itemCount,
                              ),
                            ),
                            onTap: () => context.push(
                              Routes.shoppingListDetail_(id: list.id),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MappingPanel extends StatelessWidget {
  const _MappingPanel({
    required this.mappedCategoryCount,
    required this.hasAisles,
    required this.onEdit,
  });

  final int mappedCategoryCount;
  final bool hasAisles;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.account_tree_outlined, size: 32, color: colors.accent),
            const SizedBox(height: HoomiSpacing.md),
            SectionHeader(label: l10n.shoppingAisleMappingTitle),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.shoppingAisleMappingDescription,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              hasAisles
                  ? l10n.shoppingMappedCategoriesCount(mappedCategoryCount)
                  : l10n.shoppingNoAislesToMap,
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.tonalIcon(
              onPressed: hasAisles ? onEdit : null,
              icon: const Icon(Icons.tune),
              label: Text(l10n.shoppingEdit),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddAisleDialog extends StatefulWidget {
  const _AddAisleDialog({required this.defaultName});

  final String defaultName;

  @override
  State<_AddAisleDialog> createState() => _AddAisleDialogState();
}

class _AddAisleDialogState extends State<_AddAisleDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _controller.text.trim();
    Navigator.of(context).pop(name.isEmpty ? widget.defaultName : name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.shoppingStoreAddAisleTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(hintText: widget.defaultName),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.shoppingCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.shoppingStoreAddAisle),
        ),
      ],
    );
  }
}
