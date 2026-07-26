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
import 'widgets/shopping_fold_aware_pane.dart';
import 'widgets/shopping_store_form_sheet.dart';
import 'widgets/shopping_store_header_card.dart';
import 'widgets/store_aisle_category_map_sheet.dart';

class ShoppingStoreDetailScreen extends ConsumerStatefulWidget {
  const ShoppingStoreDetailScreen({super.key, required this.storeId, required this.showAppBar});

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

  Future<void> _loadStore() {
    return ref
        .read(shoppingStoresControllerProvider.notifier)
        .loadStoreDetail(widget.storeId);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final store = state.stores
        .where((candidate) => candidate.id == widget.storeId)
        .firstOrNull;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, l10n, state.status) : null,
      // appBar: AppBar(leading: const BackButton()),
      body: ShoppingFoldAwarePane(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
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
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context,
      AppLocalizations l10n,
      ShoppingStoresStatus state,
      ) {

    return AppBar(leading: const BackButton());
  }

  List<Widget> _buildSlivers(
      BuildContext context,
      ShoppingStoresStatus status,
      StoreOut? store,
      ) {
    final l10n = AppLocalizations.of(context)!;

    if (status == ShoppingStoresStatus.loading && store == null) {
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
      final failed = status == ShoppingStoresStatus.failure;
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
            message: failed
                ? l10n.shoppingStoresLoadFailure
                : l10n.shoppingStoreNotFound,
            onRetry: failed
                ? _loadStore
                : () => Navigator.of(context).maybePop(),
            retryLabel: failed
                ? l10n.shoppingRetry
                : l10n.shoppingGoBack,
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
          child: ShoppingStoreHeaderCard(
            store: store,
            // Future: showTitle: !showAppBar,
          ),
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
      if (status == ShoppingStoresStatus.loading)
        const SliverToBoxAdapter(
          child: LinearProgressIndicator(minHeight: 2),
        ),
      if (status == ShoppingStoresStatus.failure)
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: _InlineLoadFailure(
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
            onEditStore: () => _showEditSheet(context, store),
            onEditMapping: () => _openMappingEditor(context, store),
          ),
        ),
      ),
      const SliverToBoxAdapter(
        child: SizedBox(height: HoomiSpacing.xl2),
      ),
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

  List<StoreAisle> _renumberAisles(List<StoreAisle> aisles) {
    return <StoreAisle>[
      for (var i = 0; i < aisles.length; i++)
        aisles[i].copyWith(position: i),
    ];
  }

  Future<bool> _updateStore(
      StoreOut store, {
        required List<StoreAisle> aisles,
        required Map<String, List<String>> aisleCategoryMap,
      }) async {
    try {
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
          aisleCategoryMap: aisleCategoryMap,
        ),
      );
      if (!mounted) return false;
      return ref.read(shoppingStoresControllerProvider).mutationStatus ==
          ShoppingMutationStatus.success;
    } catch (_) {
      return false;
    }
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

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isStoreMutationInProgress = true);

    var succeeded = false;
    try {
      final stateBefore = ref.read(shoppingStoresControllerProvider);
      await ref
          .read(shoppingStoresControllerProvider.notifier)
          .deleteStore(store.id);
      if (!mounted) return;
      final stateAfter = ref.read(shoppingStoresControllerProvider);
      succeeded =
          stateAfter.mutationStatus == ShoppingMutationStatus.success ||
              (stateBefore.stores.any((candidate) => candidate.id == store.id) &&
                  !stateAfter.stores.any((candidate) => candidate.id == store.id));
    } catch (_) {
      succeeded = false;
    }

    if (!mounted) return;
    if (succeeded) {
      navigator.pop();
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
    required this.onEditStore,
    required this.onEditMapping,
  });

  final StoreOut store;
  final int mappedCategoryCount;
  final bool aisleMutationInProgress;
  final void Function(int oldIndex, int newIndex) onReorder;
  final ValueChanged<int> onDeleteAisle;
  final VoidCallback onEditStore;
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
          onEditStore: onEditStore,
        );
        final mapping = _MappingPanel(
          mappedCategoryCount: mappedCategoryCount,
          onEdit: onEditMapping,
        );

        if (constraints.maxWidth < 840) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              aisles,
              const SizedBox(height: HoomiSpacing.md),
              mapping,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: aisles),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: mapping),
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
    required this.onEditStore,
  });

  final StoreOut store;
  final bool mutationInProgress;
  final void Function(int oldIndex, int newIndex) onReorder;
  final ValueChanged<int> onDeleteAisle;
  final VoidCallback onEditStore;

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
                  onPressed: mutationInProgress ? null : onEditStore,
                  tooltip: l10n.shoppingEditStore,
                  icon: const Icon(Icons.edit_outlined),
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
                    TextButton.icon(
                      onPressed: onEditStore,
                      icon: const Icon(Icons.add),
                      label: Text(l10n.shoppingAdd),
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
                    key: ValueKey(aisle.id ?? 'aisle-$index'),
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

class _MappingPanel extends StatelessWidget {
  const _MappingPanel({
    required this.mappedCategoryCount,
    required this.onEdit,
  });

  final int mappedCategoryCount;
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
            Icon(
              Icons.account_tree_outlined,
              size: 32,
              color: colors.accent,
            ),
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
              l10n.shoppingMappedCategoriesCount(mappedCategoryCount),
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.tonalIcon(
              onPressed: onEdit,
              icon: const Icon(Icons.tune),
              label: Text(l10n.shoppingEdit),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineLoadFailure extends StatelessWidget {
  const _InlineLoadFailure({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.danger.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.danger.withValues(alpha: 0.24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(message)),
              ],
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(onPressed: onRetry, child: Text(retryLabel)),
            ),
          ],
        ),
      ),
    );
  }
}