import 'dart:io';
import 'dart:math' as math;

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
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../_shared/module_definitions.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../locations/ui/widgets/room_identity.dart';
import '../../../l10n/app_localizations.dart';
import '../data/item_tab_permissions.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/active_filter_chips.dart';
import 'widgets/item_card.dart';
import 'widgets/bulk_action_sheet.dart';
import 'widgets/bulk_selection_bar.dart';
import 'widgets/items_filter_sheet.dart';
import 'widgets/items_inline_error.dart';
import 'widgets/items_pagination_footer.dart';
import 'widgets/items_results_grid.dart';
import 'widgets/items_search_field.dart';
import 'widgets/items_search_tips_sheet.dart';
import 'widgets/items_table_view.dart';
import '../../../core/offline/ui/conflict_review_sheet.dart';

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

  /// List rows or grid tiles; the controller only knows grid vs table.
  bool _gridTiles = false;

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
    final perms = ref.watch(itemTabPermissionsProvider('items'));
    // Nothing to filter, sort or switch yet: keep the first-run card in view.
    final firstRun = state.status == ItemsStatus.empty && !state.hasActiveQuery;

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
            backgroundColor: Colors.transparent,
            // Hidden while selecting so it doesn't cover the bulk bar.
            floatingActionButton: perms.create && !state.isSelectionMode
                ? HFab(
                    label: l10n.itemsListAddItem,
                    onPressed: () => context.push(Routes.itemsNew_),
                  )
                : null,
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: controller.refresh,
                semanticsLabel: l10n.itemsRefreshing,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    // GlassScreen gutters: 16 on phones; 32+ and centred at
                    // 1120 on desktop.
                    final hPad = width >= 900
                        ? math.max(
                            32.0,
                            (width - GlassScreen.maxContentWidth) / 2,
                          )
                        : 16.0;
                    // Table is a third view only at >= 600 px; a persisted
                    // table choice shows the list on narrower screens.
                    final showTable = width - 2 * hPad >= 600;

                    return NotificationListener<ScrollNotification>(
                      onNotification: _onScrollNotification,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(hPad, 4, hPad, 0),
                            sliver: SliverToBoxAdapter(
                              child: _buildSearch(context, state, l10n),
                            ),
                          ),
                          if (!firstRun)
                            SliverToBoxAdapter(
                              child: _RoomChips(
                                padding: hPad,
                                selectedIds: state.query.locationIds,
                                onSelect: (ids) =>
                                    controller.applyFilters(locationIds: ids),
                              ),
                            ),
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(hPad, 12, hPad, 0),
                            sliver: SliverToBoxAdapter(
                              child: _buildHeader(
                                context,
                                state,
                                l10n,
                                controller,
                                perms,
                                showTable: showTable,
                                firstRun: firstRun,
                              ),
                            ),
                          ),
                          SliverPadding(
                            padding: EdgeInsets.symmetric(horizontal: hPad),
                            sliver: _buildMainContent(
                              state,
                              l10n,
                              controller,
                              perms,
                              showTable: showTable,
                            ),
                          ),
                          SliverPadding(
                            // Bottom inset keeps the footer and the last
                            // row clear of the FAB.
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

  int _activeFilterCount(ItemsQuery query) =>
      query.locationIds.length +
      query.tagIds.length +
      query.customFieldFilters.length +
      query.itemTypes.length +
      query.assignedModules.length +
      (query.includeArchived ? 1 : 0) +
      (query.photoFilter != PhotoFilter.any ? 1 : 0);

  /// Title, search field (tips / clear inside, filter + badge beside it).
  Widget _buildSearch(
    BuildContext context,
    ItemsState state,
    AppLocalizations l10n,
  ) {
    final query = state.query;
    final controller = ref.read(itemsControllerProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BigTitle(
          title: l10n.items,
          subtitle: l10n.itemsListSubtitle(state.total),
          module: HoomiModule.inventory,
        ),
        ItemsSearchField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          hintText: l10n.itemsListSearchHint,
          filterTooltip: l10n.itemsFilterTooltip,
          sortTooltip: l10n.itemsSortTooltip,
          onChanged: controller.updateSearch,
          onFilterTap: () => _showFilterSheet(context),
          onSortSelected: controller.applySort,
          selectedSort: query.sort,
          onInfoTap: () => _showSearchTipsSheet(context),
          onSubmitted: _onSearchSubmitted,
          showSort: false,
          activeFilterCount: _activeFilterCount(query),
        ),
        if (state.isRefreshing) ...[
          const SizedBox(height: 8),
          const LinearProgressIndicator(),
        ],
      ],
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ItemsState state,
    AppLocalizations l10n,
    ItemsController controller,
    ItemTabPermissions perms, {
    required bool showTable,
    required bool firstRun,
  }) {
    final query = state.query;
    final allLoadedSelected =
        state.items.isNotEmpty &&
        state.selectedItemIds.length >= state.items.length;
    final view = state.viewMode == ItemsViewMode.table && showTable
        ? _ItemsView.table
        : _gridTiles
        ? _ItemsView.grid
        : _ItemsView.list;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header or Bulk Selection Bar with smooth transition
        AnimatedSwitcher(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          child: firstRun
              ? const SizedBox.shrink()
              : state.isSelectionMode
              ? BulkSelectionBar(
                  key: const ValueKey('bulk_bar'),
                  selectedCount: state.selectedItemIds.length,
                  isBusy: state.bulkEditStatus == BulkEditStatus.submitting,
                  onClearSelection: controller.clearSelection,
                  onSelectAll: allLoadedSelected ? null : controller.selectAll,
                  onDelete: perms.delete ? _confirmBulkDelete : null,
                  onChooseAction: perms.edit
                      ? () => _showBulkActionSheet(context)
                      : null,
                  // Without edit rights there is no bulk sheet; keep its
                  // "Export selected" reachable from the bar.
                  onExport: perms.edit
                      ? null
                      : () => _onExportCsv(selectedOnly: true),
                )
              : _ItemsHeader(
                  key: const ValueKey('header_bar'),
                  resultCountLabel: l10n.itemsListShown(state.shownCount),
                  sort: query.sort,
                  onSortSelected: controller.applySort,
                  view: view,
                  showTable: showTable,
                  onViewChanged: (next) {
                    if (next == _ItemsView.table) {
                      controller.setViewMode(ItemsViewMode.table);
                      return;
                    }
                    setState(() => _gridTiles = next == _ItemsView.grid);
                    if (state.viewMode == ItemsViewMode.table && showTable) {
                      controller.setViewMode(ItemsViewMode.grid);
                    }
                  },
                  canImport: perms.create,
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
        const SizedBox(height: HoomiSpacing.sm),

        // CONFLICT-04: banner above the items list when at least one
        // conflict is unreviewed. Hidden when count is 0.
        const UnreviewedConflictBanner(),
      ],
    );
  }

  Widget _buildMainContent(
    ItemsState state,
    AppLocalizations l10n,
    ItemsController controller,
    ItemTabPermissions perms, {
    required bool showTable,
  }) {
    final canSelect = perms.edit || perms.delete;
    if (state.status == ItemsStatus.empty) {
      final hasQuery = state.hasActiveQuery;
      return SliverToBoxAdapter(
        child: GlassCard(
          key: const ValueKey('empty_state'),
          child: EmptyStateView(
            icon: Icons.inventory_2_outlined,
            title: hasQuery ? l10n.itemsNoResultsTitle : l10n.itemsEmptyTitle,
            subtitle: hasQuery ? l10n.itemsNoResultsBody : l10n.itemsEmptyBody,
            actionLabel: hasQuery
                ? l10n.itemsClearAllFilters
                : perms.create
                ? l10n.itemsListAddFirstItem
                : null,
            actionIcon: hasQuery
                ? Icons.filter_alt_off_outlined
                : Icons.add_rounded,
            onAction: hasQuery
                ? controller.clearFilters
                : () => context.push(Routes.itemsNew_),
          ),
        ),
      );
    }

    if (state.viewMode == ItemsViewMode.table && showTable) {
      return SliverToBoxAdapter(
        child: ItemsTableView(
          key: const ValueKey('table_view'),
          items: state.items,
          sort: state.query.sort,
          onSort: controller.applySort,
          onRowTap: (itemId) => context.go(Routes.itemsDetail_(id: itemId)),
          selectedItemIds: state.selectedItemIds,
          // Read-only users get no checkboxes.
          onToggleSelection: canSelect ? controller.toggleSelection : null,
          onSelectAll: canSelect
              ? (all) =>
                    all ? controller.selectAll() : controller.clearSelection()
              : null,
        ),
      );
    }

    return ItemsResultsGrid(
      key: const ValueKey('grid_view'),
      sliver: true,
      layout: _gridTiles ? ItemCardLayout.grid : ItemCardLayout.row,
      canSelect: canSelect,
      canCreate: perms.create,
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

enum _ItemsView { list, grid, table }

/// "All" plus the five top-level locations holding the most items
/// (`hoomi-screens1.jsx:23`), mapped to the server `locations` filter so
/// every page is filtered, not just the loaded one.
class _RoomChips extends ConsumerWidget {
  const _RoomChips({
    required this.padding,
    required this.selectedIds,
    required this.onSelect,
  });

  final double padding;
  final List<String> selectedIds;
  final ValueChanged<List<String>> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tree = ref.watch(
      taxonomyControllerProvider.select((s) => s.locationTree),
    );
    if (tree.isEmpty) return const SizedBox.shrink();
    final rooms = [...tree]
      ..sort((a, b) => b.recursiveItemCount.compareTo(a.recursiveItemCount));
    final l10n = AppLocalizations.of(context)!;
    final chips = <Widget>[
      HChip(
        label: l10n.itemsListFilterAll,
        selected: selectedIds.isEmpty,
        onTap: () => onSelect(const <String>[]),
      ),
      for (final room in rooms.take(5))
        HChip(
          label: room.name,
          icon: kRoomIcon,
          selected: selectedIds.length == 1 && selectedIds.first == room.id,
          onTap: () => onSelect(
            selectedIds.length == 1 && selectedIds.first == room.id
                ? const <String>[]
                : [room.id],
          ),
        ),
    ];
    // Full-bleed and 48 high: chips meet the tap-target guideline and
    // scroll under the screen edge like the design's `hm-hscroll`.
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: padding),
          itemCount: chips.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, i) => chips[i],
        ),
      ),
    );
  }
}

class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({
    super.key,
    required this.resultCountLabel,
    required this.sort,
    required this.onSortSelected,
    required this.view,
    required this.showTable,
    required this.onViewChanged,
    required this.canImport,
    required this.onMenuAction,
  });

  final String resultCountLabel;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSortSelected;
  final _ItemsView view;
  final bool showTable;
  final ValueChanged<_ItemsView> onViewChanged;
  final bool canImport;
  final ValueChanged<_AppBarAction> onMenuAction;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    // Wrap: at 320dp / 2x text the controls drop below the count instead
    // of squeezing it to a sliver. Full width: the AnimatedSwitcher above
    // loosens the constraints, which centred the shrink-wrapped Wrap.
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 4,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(
              resultCountLabel,
              style: hText(
                context,
                14,
                weight: FontWeight.w700,
                color: g.inkSoft,
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ItemsSortButton(
                tooltip: l10n.itemsSortTooltip,
                sort: sort,
                onSelected: onSortSelected,
              ),
              HoomiViewToggle<_ItemsView>(
                showLabels: false,
                selected: view,
                onChanged: onViewChanged,
                options: [
                  HoomiViewOption(
                    value: _ItemsView.list,
                    icon: Icons.view_list_rounded,
                    label: l10n.itemsListViewList,
                  ),
                  HoomiViewOption(
                    value: _ItemsView.grid,
                    icon: Icons.grid_view_rounded,
                    label: l10n.itemsViewToggleGrid,
                  ),
                  if (showTable)
                    HoomiViewOption(
                      value: _ItemsView.table,
                      icon: Icons.table_rows_rounded,
                      label: l10n.itemsViewToggleTable,
                    ),
                ],
              ),
              PopupMenuButton<_AppBarAction>(
                tooltip: l10n.commonMore,
                icon: Icon(Icons.more_vert_rounded, color: g.ink),
                onSelected: onMenuAction,
                itemBuilder: (_) => [
                  if (canImport)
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
          ),
        ],
      ),
    );
  }
}
