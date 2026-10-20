import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart' show HFab;
import '../../../core/widgets/loading_view.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/active_filter_chips.dart';
import 'widgets/bulk_action_sheet.dart';
import 'widgets/bulk_selection_bar.dart';
import 'widgets/items_filter_sheet.dart';
import 'widgets/items_inline_error.dart';
import 'widgets/items_pagination_footer.dart';
import 'widgets/items_results_grid.dart';
import 'widgets/items_search_field.dart';
import 'widgets/items_search_tips_sheet.dart';
import 'widgets/items_table_view.dart';
import 'conflict_review_sheet.dart';
import '../../shell/widgets/quick_add_sheet.dart';

enum _AppBarAction { importCsv, exportCsv, trash }

class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  String? _lastHandledStaleFilterKey;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// Sets up listeners for side-effects (snackbars, state syncing) outside of the build phase.
  void _setupListeners(BuildContext context, AppLocalizations l10n) {
    // 1. Sync Search Controller with State efficiently
    ref.listen<String>(
      itemsControllerProvider.select((state) => state.query.search),
      (previous, currentSearch) {
        if (_searchController.text != currentSearch) {
          _searchController.value = TextEditingValue(
            text: currentSearch,
            selection: TextSelection.collapsed(offset: currentSearch.length),
          );
        }
      },
    );

    // 2. Bulk edit outcome. The sheet closes on success/partial success, so
    // the result it rendered was never seen; report it here instead.
    ref.listen<BulkEditStatus>(
      itemsControllerProvider.select((state) => state.bulkEditStatus),
      (previous, status) {
        if (status != BulkEditStatus.success &&
            status != BulkEditStatus.partialSuccess) {
          return;
        }
        final notifier = ref.read(itemsControllerProvider.notifier);
        final result = ref.read(itemsControllerProvider).lastBulkEditResult;
        final updated = result?.updated ?? 0;
        final errors = result?.errors.length ?? 0;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              status == BulkEditStatus.success
                  ? l10n.itemsBulkSuccess(updated)
                  : '${l10n.itemsBulkPartialSuccess(updated)} '
                        '${l10n.itemsListBulkEditErrors(errors)}',
            ),
          ),
        );
        // Deferred: don't mutate the notifier from inside its own listener.
        Future.microtask(notifier.clearBulkEditFeedback);
      },
    );

    // 3. Handle Stale Filters Side-Effects
    ref.listen<TaxonomyState>(taxonomyControllerProvider, (previous, current) {
      final query = ref.read(itemsControllerProvider).query;
      final staleIds = current.lastStaleIds;

      final hasRelevantStaleIds =
          staleIds.locationIds.any(query.locationIds.contains) ||
          staleIds.tagIds.any(query.tagIds.contains);

      if (current.mutationNote?.type !=
              TaxonomyMutationNoteType.staleFiltersPruned ||
          !hasRelevantStaleIds) {
        return;
      }

      final staleKey = [
        ...staleIds.locationIds,
        '|',
        ...staleIds.tagIds,
      ].join(',');
      if (_lastHandledStaleFilterKey == staleKey) return;

      _lastHandledStaleFilterKey = staleKey;

      // Apply new filters removing the stale ones
      ref
          .read(itemsControllerProvider.notifier)
          .applyFilters(
            locationIds: query.locationIds
                .where((id) => !staleIds.locationIds.contains(id))
                .toList(growable: false),
            tagIds: query.tagIds
                .where((id) => !staleIds.tagIds.contains(id))
                .toList(growable: false),
          );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsTaxonomyFiltersUpdated)));
      ref.read(taxonomyControllerProvider.notifier).clearMutationNote();
    });
  }

  /// Infinite scroll: fetch the next page when the user nears the end. The
  /// "Load more" button in the footer stays as the fallback (first page
  /// shorter than the viewport, keyboard/switch access).
  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical ||
        notification.metrics.extentAfter > 600) {
      return false;
    }
    final state = ref.read(itemsControllerProvider);
    if (state.hasMore &&
        !state.isLoadingMore &&
        state.appendError == null &&
        state.status == ItemsStatus.loaded) {
      ref.read(itemsControllerProvider.notifier).loadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemsControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    // Attach side-effect listeners
    _setupListeners(context, l10n);

    if (state.status == ItemsStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.itemsLoading,
            semanticsLabel: l10n.itemsLoading,
          ),
        ),
      );
    }

    if (state.status == ItemsStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.itemsError,
            retryLabel: l10n.itemsRetry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    final isMac = defaultTargetPlatform == TargetPlatform.macOS;

    return CallbackShortcuts(
      bindings: {
        // `defaultTargetPlatform`, not dart:io `Platform`, which throws on
        // web and crashed this screen's first build there.
        SingleActivator(
          LogicalKeyboardKey.keyF,
          meta: isMac,
          control: !isMac,
        ): () =>
            _searchFocusNode.requestFocus(),
      },
      child: Focus(
        autofocus: true,
        child: GestureDetector(
          onTap: () {
            if (_searchFocusNode.hasFocus) {
              _searchFocusNode.unfocus();
            }
          },
          excludeFromSemantics: true,
          child: Scaffold(
            // Smoothly hide FAB when in Selection Mode to avoid UI clutter
            // ponytail: temporary quick add FAB; Wave 7 replaces it with the
            // items screen's own HFab.
            floatingActionButton: quickAddEntries(ref, l10n).isEmpty
                ? null
                : AnimatedScale(
                    scale: state.isSelectionMode ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    child: HFab(
                      label: l10n.shellAdd,
                      onPressed: () => showQuickAdd(context),
                    ),
                  ),
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: controller.refresh,
                semanticsLabel: l10n.itemsRefreshing,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final breakpoint = constraints.breakpoint;
                    final hPad = switch (breakpoint) {
                      LayoutBreakpoint.compact => HoomiSpacing.md,
                      LayoutBreakpoint.medium => HoomiSpacing.lg,
                      LayoutBreakpoint.expanded => HoomiSpacing.xl,
                    };

                    return NotificationListener<ScrollNotification>(
                      onNotification: _onScrollNotification,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              hPad,
                              HoomiSpacing.sm,
                              hPad,
                              0,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: _buildHeader(
                                context,
                                state,
                                l10n,
                                controller,
                              ),
                            ),
                          ),
                          SliverPadding(
                            padding: EdgeInsets.symmetric(horizontal: hPad),
                            sliver: _buildMainContent(state, l10n, controller),
                          ),
                          SliverPadding(
                            // Bottom inset keeps the footer and the last
                            // card clear of the FAB.
                            padding: EdgeInsets.fromLTRB(
                              hPad,
                              HoomiSpacing.md,
                              hPad,
                              HoomiSpacing.xl + 72,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: ItemsPaginationFooter(
                                hasMore: state.hasMore,
                                isLoadingMore: state.isLoadingMore,
                                appendError: state.appendError,
                                onLoadMore: controller.loadMore,
                                onRetryLoadMore: controller.retryLoadMore,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ItemsState state,
    AppLocalizations l10n,
    ItemsController controller,
  ) {
    final query = state.query;
    final activeFilterCount =
        query.locationIds.length +
        query.tagIds.length +
        query.customFieldFilters.length +
        query.itemTypes.length +
        query.assignedModules.length +
        (query.includeArchived ? 1 : 0) +
        (query.photoFilter != PhotoFilter.any ? 1 : 0);
    final allLoadedSelected =
        state.items.isNotEmpty &&
        state.selectedItemIds.length >= state.items.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Search + filter only: sort, view mode and import/export live in
        // the header row below so the field keeps a usable width at 320dp.
        ItemsSearchField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          hintText: l10n.itemsSearchHint,
          filterTooltip: l10n.itemsFilterTooltip,
          sortTooltip: l10n.itemsSortTooltip,
          onChanged: controller.updateSearch,
          onFilterTap: () => _showFilterSheet(context),
          onSortSelected: controller.applySort,
          selectedSort: query.sort,
          onInfoTap: () => _showSearchTipsSheet(context),
          onSubmitted: _onSearchSubmitted,
          showSort: false,
          activeFilterCount: activeFilterCount,
        ),
        const SizedBox(height: HoomiSpacing.md),
        if (state.isRefreshing) const LinearProgressIndicator(),

        // Header or Bulk Selection Bar with smooth transition
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: state.isSelectionMode
              ? BulkSelectionBar(
                  key: const ValueKey('bulk_bar'),
                  selectedCount: state.selectedItemIds.length,
                  isBusy: state.bulkEditStatus == BulkEditStatus.submitting,
                  onClearSelection: controller.clearSelection,
                  onSelectAll: allLoadedSelected ? null : controller.selectAll,
                  onDelete: () => _confirmBulkDelete(),
                  onChooseAction: () => _showBulkActionSheet(context),
                )
              : _ItemsHeader(
                  key: const ValueKey('header_bar'),
                  resultCountLabel: l10n.itemsShownCount(
                    state.shownCount,
                    state.total,
                  ),
                  sort: query.sort,
                  onSortSelected: controller.applySort,
                  viewMode: state.viewMode,
                  onViewModeChanged: controller.setViewMode,
                  onMenuAction: (action) => switch (action) {
                    _AppBarAction.importCsv => _onImportCsv(),
                    _AppBarAction.exportCsv => _onExportCsv(),
                    _AppBarAction.trash => context.go(Routes.trash_),
                  },
                ),
        ),
        const SizedBox(height: HoomiSpacing.sm),

        ActiveFilterChips(
          query: query,
          onRemoveLocation: (value) => controller.applyFilters(
            locationIds: query.locationIds
                .where((item) => item != value)
                .toList(),
          ),
          onRemoveTag: (value) => controller.applyFilters(
            tagIds: query.tagIds.where((item) => item != value).toList(),
          ),
          onClearAll: controller.clearFilters,
          onRemoveCustomFieldFilter: (filter) => controller.applyFilters(
            customFieldFilters: query.customFieldFilters
                .where((f) => f != filter)
                .toList(),
          ),
          onToggleNegateTags: () =>
              controller.applyFilters(negateTags: !query.negateTags),
          onClearArchived: () =>
              controller.applyFilters(includeArchived: false),
          onClearPhotoFilter: () =>
              controller.applyFilters(photoFilter: PhotoFilter.any),
          onResetPageSize: () => controller.applyFilters(pageSize: 25),
          onResetSort: () => controller.applySort(ItemsSort.newest),
          onRemoveItemType: (type) => controller.applyFilters(
            itemTypes: query.itemTypes.where((t) => t != type).toList(),
          ),
          onRemoveModule: (module) => controller.applyFilters(
            assignedModules: query.assignedModules
                .where((m) => m != module)
                .toList(),
          ),
        ),

        if (state.error != null && state.items.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          ItemsInlineError(
            message: l10n.itemsQueryError,
            retryLabel: l10n.itemsRetry,
            onRetry: controller.retry,
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),

        // CONFLICT-04: tappable banner above the items list when at least
        // one conflict is unreviewed. Hidden when count is 0.
        const UnreviewedConflictBanner(),
      ],
    );
  }

  Widget _buildMainContent(
    ItemsState state,
    AppLocalizations l10n,
    ItemsController controller,
  ) {
    if (state.status == ItemsStatus.empty) {
      final hasQuery = state.hasActiveQuery;
      return SliverToBoxAdapter(
        child: EmptyStateView(
          key: const ValueKey('empty_state'),
          icon: Icons.inventory_2_outlined,
          title: hasQuery ? l10n.itemsNoResultsTitle : l10n.itemsEmptyTitle,
          subtitle: hasQuery ? l10n.itemsNoResultsBody : l10n.itemsEmptyBody,
          action: hasQuery
              ? OutlinedButton.icon(
                  onPressed: controller.clearFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined),
                  label: Text(l10n.itemsClearAllFilters),
                )
              : FilledButton.icon(
                  onPressed: () => context.push(Routes.itemsNew_),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.itemsListAddFirstItem),
                ),
        ),
      );
    }

    if (state.viewMode == ItemsViewMode.table) {
      return SliverToBoxAdapter(
        child: ItemsTableView(
          key: const ValueKey('table_view'),
          items: state.items,
          sort: state.query.sort,
          onSort: controller.applySort,
          onRowTap: (itemId) => context.go(Routes.itemsDetail_(id: itemId)),
          selectedItemIds: state.selectedItemIds,
          onToggleSelection: controller.toggleSelection,
          onSelectAll: (all) =>
              all ? controller.selectAll() : controller.clearSelection(),
        ),
      );
    }

    return ItemsResultsGrid(
      key: const ValueKey('grid_view'),
      sliver: true,
      items: state.items,
      selectedItemIds: state.selectedItemIds,
      isSelectionMode: state.isSelectionMode,
      onLongPressItem: controller.enterSelection,
      onTapSelectedItem: controller.toggleSelection,
      onOpenItem: (itemId) => context.go(Routes.itemsDetail_(id: itemId)),
    );
  }

  Future<void> _confirmBulkDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final count = ref.read(itemsControllerProvider).selectedItemIds.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.itemsListBulkDeleteConfirmTitle(count)),
        content: Text(l10n.itemsListBulkDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.itemsListBulkDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final result = await ref
        .read(itemsControllerProvider.notifier)
        .deleteSelected();
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          result.failed == 0
              ? l10n.itemsListBulkDeleteSuccess(result.deleted)
              : l10n.itemsListBulkDeletePartial(result.deleted, result.failed),
        ),
      ),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(itemsControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) {
        return ItemsFilterSheet(
          initialQuery: state.query,
          onApply:
              ({
                required List<String> locationIds,
                required List<String> tagIds,
                required bool includeArchived,
                required PhotoFilter photoFilter,
                required int pageSize,
                required bool negateTags,
                required List<String> customFieldFilters,
                required List<String> itemTypes,
                required List<String> assignedModules,
              }) async {
                await controller.applyFilters(
                  locationIds: locationIds,
                  tagIds: tagIds,
                  includeArchived: includeArchived,
                  photoFilter: photoFilter,
                  pageSize: pageSize,
                  negateTags: negateTags,
                  customFieldFilters: customFieldFilters,
                  itemTypes: itemTypes,
                  assignedModules: assignedModules,
                );
              },
        );
      },
    );
  }

  Future<void> _showBulkActionSheet(BuildContext context) async {
    // Drop the previous run's result/error so the sheet opens clean.
    ref.read(itemsControllerProvider.notifier).clearBulkEditFeedback();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) =>
          BulkActionSheet(onExport: () => _onExportCsv(selectedOnly: true)),
    );
  }

  Future<void> _showSearchTipsSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const ItemsSearchTipsSheet(),
    );
  }

  Future<void> _onSearchSubmitted(String value) async {
    if (!value.startsWith('#')) return;
    if (!mounted) return;

    final assetId = value.substring(1).trim();
    if (assetId.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ItemSummary? item;
    try {
      item = await ref
          .read(itemsControllerProvider.notifier)
          .lookupByAssetId(assetId);
    } catch (e) {
      printLog('[ItemsListScreen] asset lookup: $e');
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.itemsListAssetLookupError)),
      );
      return;
    }

    if (!mounted) return;

    if (item != null) {
      context.go(Routes.itemsDetail_(id: item.id));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.itemsAssetIdNotFound(assetId))),
      );
    }
  }

  Future<void> _onImportCsv() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }

    const int maxCsvBytes = 5 * 1024 * 1024; // 5 MB
    if (result.files.single.size > maxCsvBytes) {
      if (!mounted) return;
      final l10nErr = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10nErr.fileTooLargeCsv)));
      return;
    }

    final file = File(result.files.single.path!);
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: Text(l10n.itemsImporting)),
          ],
        ),
      ),
    );
    // showDialog pushes on the root navigator; Navigator.of(context) from
    // inside the shell is the branch navigator and popped the wrong route.
    final dialogNavigator = Navigator.of(context, rootNavigator: true);

    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(itemsControllerProvider.notifier);

    try {
      final count = await notifier.importItems(file);
      dialogNavigator.pop(); // dismiss dialog even if this screen left
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.itemsImportCount(count))),
      );
      notifier.refresh();
    } catch (e) {
      printLog('[ItemsListScreen] _onImportCsv: $e');
      dialogNavigator.pop(); // dismiss dialog even if this screen left
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.itemsImportError)));
    }
  }

  Future<void> _onExportCsv({bool selectedOnly = false}) async {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(itemsControllerProvider.notifier);
    File? exportFile;
    try {
      final bytes = selectedOnly
          ? await notifier.exportSelected()
          : await notifier.exportItems();
      if (!mounted) return;

      final dir = await getTemporaryDirectory();
      exportFile = File('${dir.path}/hoomi-export.csv');
      await exportFile.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(exportFile.path)]);
    } catch (e) {
      printLog('[ItemsListScreen] _onExportCsv: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.itemsExportError)));
    } finally {
      try {
        await exportFile?.delete();
      } catch (e) {
        printLog('[ItemsListScreen] _onExportCsv cleanup: $e');
      }
    }
  }
}

class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({
    super.key,
    required this.resultCountLabel,
    required this.sort,
    required this.onSortSelected,
    required this.viewMode,
    required this.onViewModeChanged,
    required this.onMenuAction,
  });

  final String resultCountLabel;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSortSelected;
  final ItemsViewMode viewMode;
  final ValueChanged<ItemsViewMode> onViewModeChanged;
  final ValueChanged<_AppBarAction> onMenuAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final nextMode = viewMode == ItemsViewMode.grid
        ? ItemsViewMode.table
        : ItemsViewMode.grid;

    // Count text is the only flexible child; the three 48dp icon buttons
    // keep their size, and secondary actions sit in the overflow menu.
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            resultCountLabel,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        PopupMenuButton<ItemsSort>(
          tooltip: l10n.itemsSortTooltip,
          initialValue: sort,
          icon: const Icon(Icons.sort),
          onSelected: onSortSelected,
          itemBuilder: (context) => [
            for (final (value, label) in [
              (ItemsSort.newest, l10n.itemsSortNewest),
              (ItemsSort.updated, l10n.itemsSortUpdated),
              (ItemsSort.name, l10n.itemsSortName),
              (ItemsSort.valueHigh, l10n.itemsSortValueHigh),
              (ItemsSort.valueLow, l10n.itemsSortValueLow),
            ])
              CheckedPopupMenuItem(
                value: value,
                checked: value == sort,
                child: Text(label),
              ),
          ],
        ),
        IconButton(
          icon: Icon(
            nextMode == ItemsViewMode.table
                ? Icons.table_rows_outlined
                : Icons.grid_view,
          ),
          tooltip: nextMode == ItemsViewMode.table
              ? l10n.itemsViewToggleTable
              : l10n.itemsViewToggleGrid,
          onPressed: () => onViewModeChanged(nextMode),
        ),
        PopupMenuButton<_AppBarAction>(
          tooltip: l10n.commonMore,
          icon: const Icon(Icons.more_vert),
          onSelected: onMenuAction,
          itemBuilder: (_) => [
            PopupMenuItem(
              value: _AppBarAction.importCsv,
              child: Text(l10n.itemsImportCsv),
            ),
            PopupMenuItem(
              value: _AppBarAction.exportCsv,
              child: Text(l10n.itemsExportCsv),
            ),
            PopupMenuItem(
              value: _AppBarAction.trash,
              child: Text(l10n.trashTitle),
            ),
          ],
        ),
      ],
    );
  }
}
