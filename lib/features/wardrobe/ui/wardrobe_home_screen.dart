// Wardrobe home screen — the module's single mobile entry point and its only
// item list (there is no separate `/wardrobe/items` route): overview card,
// quick actions to every Wardrobe destination, the unknown-location banner,
// then the searchable/filterable/sortable item list with owner bulk
// selection. The section widgets live in `widgets/wardrobe_home_sections.dart`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/wardrobe_dashboard_controller.dart';
import '../controllers/wardrobe_items_controller.dart';
import '../controllers/wardrobe_mutation_status.dart';
import '../controllers/wardrobe_unknown_locations_controller.dart';
import '../data/wardrobe_capabilities_provider.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'items/widgets/wardrobe_dedup_settings_sheet.dart';
import 'items/widgets/wardrobe_item_card.dart';
import 'items/widgets/wardrobe_move_location_sheet.dart';
import 'items/widgets/wardrobe_saved_views_bar.dart';
import 'items/widgets/wardrobe_saved_views_sheet.dart';
import 'sharing/wardrobe_share_create_sheet.dart';
import 'transfer/wardrobe_export_action.dart';
import 'widgets/wardrobe_home_sections.dart';

enum _WardrobeMenuAction {
  savedViews,
  careSearch,
  import,
  exportCsv,
  sharedLinks,
  dedupSettings,
  rebuildStats,
  aiSettings,
}

class WardrobeHomeScreen extends ConsumerStatefulWidget {
  const WardrobeHomeScreen({super.key});

  @override
  ConsumerState<WardrobeHomeScreen> createState() => _WardrobeHomeScreenState();
}

class _WardrobeHomeScreenState extends ConsumerState<WardrobeHomeScreen> {
  static const double _maxContentWidth = 1440;

  late final TextEditingController _searchController;
  WardrobeItemsViewMode _viewMode = WardrobeItemsViewMode.list;
  final Set<String> _pendingDeletes = <String>{};

  // Bulk selection (owner-only) — mirrors the pattern in
  // printing_dashboard_screen.dart.
  final Set<String> _selectedIds = <String>{};
  bool _selecting = false;
  bool _bulkBusy = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(wardrobeItemsControllerProvider).searchQuery,
    );
    // The list provider outlives this screen; if it already holds data
    // (returning to the module), refresh it quietly instead of showing a
    // possibly stale snapshot until the next pull-to-refresh.
    if (ref.read(wardrobeItemsControllerProvider).items.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(wardrobeItemsControllerProvider.notifier)
            .scheduleQuietReload(delay: Duration.zero);
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _enterSelection(String id) {
    setState(() {
      _selecting = true;
      _selectedIds
        ..clear()
        ..add(id);
    });
  }

  void _toggleSelected(String id) {
    setState(() {
      if (_selectedIds.remove(id)) {
        if (_selectedIds.isEmpty) _selecting = false;
        return;
      }
      _selectedIds.add(id);
    });
  }

  void _exitSelection() {
    if (!_selecting && _selectedIds.isEmpty) return;
    setState(() {
      _selectedIds.clear();
      _selecting = false;
    });
  }

  Future<void> _refreshAll() => Future.wait([
    ref.read(wardrobeDashboardControllerProvider.notifier).refresh(),
    ref.read(wardrobeItemsControllerProvider.notifier).refresh(),
    ref
        .refresh(wardrobeUnknownLocationCountProvider.future)
        .then<void>((_) {}, onError: (_) {}),
  ]);

  Future<void> _showBulkResultSnackbar(
    BuildContext context,
    WardrobeBulkResult? result, {
    required bool wasDelete,
  }) async {
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    if (result == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.wardrobeBulkActionError)),
      );
      return;
    }
    final applied = result.applied.length;
    final skipped = result.skipped.length + result.errors.length;
    final message = skipped == 0
        ? l10n.wardrobeBulkActionSuccess(applied)
        : l10n.wardrobeBulkActionPartial(applied, skipped);
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: (!wasDelete && result.hasUndo)
            ? SnackBarAction(
                label: l10n.wardrobeBulkUndoAction,
                onPressed: () => _handleBulkUndo(result.undoId!),
              )
            : null,
        duration: const Duration(seconds: 10),
      ),
    );
  }

  Future<void> _handleBulkUndo(String undoId) async {
    final result = await ref
        .read(wardrobeItemsControllerProvider.notifier)
        .undoBulk(undoId);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            result != null
                ? l10n.wardrobeBulkUndoSuccess
                : l10n.wardrobeBulkActionError,
          ),
        ),
      );
  }

  Future<void> _confirmBulkMove(BuildContext context) async {
    if (_selectedIds.isEmpty || _bulkBusy) return;
    final ids = _selectedIds.toList(growable: false);
    final l10n = AppLocalizations.of(context)!;

    final applied = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => WardrobeMoveLocationSheet(
        current: null,
        title: l10n.wardrobeBulkMoveTitle(ids.length),
        onSubmit: (request) async {
          setState(() => _bulkBusy = true);
          final result = await ref
              .read(wardrobeItemsControllerProvider.notifier)
              .bulkApply('move', ids, move: request);
          if (!context.mounted) return result != null;
          setState(() => _bulkBusy = false);
          ref.invalidate(wardrobeUnknownLocationCountProvider);
          await _showBulkResultSnackbar(context, result, wasDelete: false);
          return result != null;
        },
      ),
    );
    if (applied == true && mounted) _exitSelection();
  }

  Future<void> _confirmBulkDelete(BuildContext context) async {
    if (_selectedIds.isEmpty || _bulkBusy) return;
    final ids = _selectedIds.toList(growable: false);
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_outline, color: colorScheme.error),
        title: Text(l10n.wardrobeBulkDeleteTitle(ids.length)),
        content: Text(l10n.wardrobeDeleteItemBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _bulkBusy = true);
    final result = await ref
        .read(wardrobeItemsControllerProvider.notifier)
        .bulkApply('soft_delete', ids);
    if (!context.mounted) return;
    setState(() => _bulkBusy = false);
    await _showBulkResultSnackbar(context, result, wasDelete: true);
    // Keep the selection when nothing was deleted so the user can retry.
    if (result != null) {
      _exitSelection();
      ref.invalidate(wardrobeUnknownLocationCountProvider);
      ref.read(wardrobeDashboardControllerProvider.notifier).refresh();
    }
  }

  Future<void> _confirmRebuildStats(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.wardrobeStatsRebuildConfirmTitle),
        content: Text(l10n.wardrobeStatsRebuildConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeStatsRebuildAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      final result = await ref
          .read(wardrobeItemsRepositoryProvider)
          .rebuildStats();
      await Future.wait([
        ref.read(wardrobeItemsControllerProvider.notifier).refresh(),
        ref.read(wardrobeDashboardControllerProvider.notifier).refresh(),
      ]);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.wardrobeStatsRebuildSuccess(result.stats.length)),
        ),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.wardrobeStatsRebuildError)),
      );
    }
  }

  /// Streams `POST /export` to a temp file, then hands it to the platform
  /// share sheet. Cells are already formula-escaped server-side (export.md)
  /// — the file is shared byte-for-byte, never re-encoded.
  // Save dialog on desktop, share sheet on mobile — see
  // transfer/wardrobe_export_action.dart (owned by the transfer area).
  Future<void> _exportCsv(BuildContext context) =>
      exportWardrobeCsv(context, ref);

  Future<void> _shareSelected(BuildContext context) async {
    if (_selectedIds.isEmpty) return;
    final token = await showWardrobeShareCreateSheet(
      context,
      itemIds: _selectedIds.toList(growable: false),
    );
    if (!context.mounted || token == null) return;
    // The create sheet already offered Copy/Share for the new link.
    _exitSelection();
  }

  void _handleMenuAction(BuildContext context, _WardrobeMenuAction action) {
    switch (action) {
      case _WardrobeMenuAction.savedViews:
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const WardrobeSavedViewsSheet(),
        );
      case _WardrobeMenuAction.careSearch:
        context.push(Routes.wardrobeCareSearch_);
      case _WardrobeMenuAction.import:
        context.push(Routes.wardrobeImport_);
      case _WardrobeMenuAction.exportCsv:
        _exportCsv(context);
      case _WardrobeMenuAction.sharedLinks:
        context.push(Routes.wardrobeShares_);
      case _WardrobeMenuAction.dedupSettings:
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const WardrobeDedupSettingsSheet(),
        );
      case _WardrobeMenuAction.rebuildStats:
        _confirmRebuildStats(context);
      case _WardrobeMenuAction.aiSettings:
        context.push(Routes.wardrobeAiSettings_);
    }
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    WardrobeCapabilities capabilities,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (_selecting) {
      return AppBar(
        leading: IconButton(
          tooltip: l10n.cancel,
          onPressed: _bulkBusy ? null : _exitSelection,
          icon: const Icon(Icons.close),
        ),
        title: Semantics(
          liveRegion: true,
          child: Text(l10n.itemsSelectedCount(_selectedIds.length)),
        ),
        bottom: _bulkBusy
            ? const PreferredSize(
                preferredSize: Size.fromHeight(3),
                child: LinearProgressIndicator(minHeight: 3),
              )
            : null,
        actions: [
          if (capabilities.canManageSharing)
            IconButton(
              tooltip: l10n.wardrobeShareAction,
              icon: const Icon(Icons.ios_share_outlined),
              onPressed: _bulkBusy ? null : () => _shareSelected(context),
            ),
          IconButton(
            tooltip: l10n.wardrobeBulkMoveAction,
            icon: const Icon(Icons.drive_file_move_outline),
            onPressed: _bulkBusy ? null : () => _confirmBulkMove(context),
          ),
          IconButton(
            tooltip: l10n.wardrobeBulkDeleteAction,
            icon: const Icon(Icons.delete_outline),
            onPressed: _bulkBusy ? null : () => _confirmBulkDelete(context),
          ),
        ],
      );
    }

    return AppBar(
      leading: shellLeading(context),
      title: Text(l10n.wardrobeModule),
      actions: [
        PopupMenuButton<_WardrobeMenuAction>(
          tooltip: l10n.wardrobeToolsMenuTooltip,
          onSelected: (action) => _handleMenuAction(context, action),
          itemBuilder: (context) => [
            _menuItem(
              _WardrobeMenuAction.savedViews,
              Icons.bookmarks_outlined,
              l10n.wardrobeSavedViewsHeading,
            ),
            _menuItem(
              _WardrobeMenuAction.careSearch,
              Icons.local_laundry_service_outlined,
              l10n.wardrobeCareSearchTitle,
            ),
            if (capabilities.canManageSharing)
              _menuItem(
                _WardrobeMenuAction.sharedLinks,
                Icons.link_outlined,
                l10n.wardrobeSharesTitle,
              ),
            if (capabilities.canManageItems) ...[
              const PopupMenuDivider(),
              _menuItem(
                _WardrobeMenuAction.import,
                Icons.file_download_outlined,
                l10n.wardrobeImportTitle,
              ),
              _menuItem(
                _WardrobeMenuAction.exportCsv,
                Icons.file_upload_outlined,
                l10n.wardrobeExportCsvAction,
              ),
              _menuItem(
                _WardrobeMenuAction.dedupSettings,
                Icons.difference_outlined,
                l10n.wardrobeDedupSettingsHeading,
              ),
              _menuItem(
                _WardrobeMenuAction.rebuildStats,
                Icons.restart_alt_outlined,
                l10n.wardrobeStatsRebuildAction,
              ),
            ],
            if (capabilities.canManageAI)
              _menuItem(
                _WardrobeMenuAction.aiSettings,
                Icons.tune_outlined,
                l10n.wardrobeAiSettingsTitle,
              ),
          ],
        ),
      ],
    );
  }

  PopupMenuItem<_WardrobeMenuAction> _menuItem(
    _WardrobeMenuAction value,
    IconData icon,
    String label,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(child: Text(label)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final itemsState = ref.watch(wardrobeItemsControllerProvider);

    ref.listen(wardrobeItemsControllerProvider.select((s) => s.createStatus), (
      previous,
      next,
    ) {
      if (next == WardrobeMutationStatus.success) {
        ref
            .read(wardrobeItemsControllerProvider.notifier)
            .clearCreateFeedback();
      }
    });
    // Keep the field in sync when the query is reset elsewhere (provider
    // rebuilt after an edit/group switch, saved view applied).
    ref.listen(wardrobeItemsControllerProvider.select((s) => s.searchQuery), (
      previous,
      next,
    ) {
      if (_searchController.text != next) _searchController.text = next;
    });

    return PopScope(
      canPop: !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exitSelection();
      },
      child: Scaffold(
        appBar: _buildAppBar(context, capabilities),
        floatingActionButton: (capabilities.canManageItems && !_selecting)
            ? FloatingActionButton(
                tooltip: l10n.wardrobeAddItemAction,
                onPressed: () => context.push(Routes.wardrobeItemNew_),
                child: const Icon(Icons.add),
              )
            : null,
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxContentWidth),
              child: RefreshIndicator(
                onRefresh: _refreshAll,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final breakpoint = constraints.breakpoint;
                    final horizontalPadding = switch (breakpoint) {
                      LayoutBreakpoint.compact => HoomiSpacing.md,
                      LayoutBreakpoint.medium => HoomiSpacing.lg,
                      LayoutBreakpoint.expanded => HoomiSpacing.xl,
                    };

                    return CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            HoomiSpacing.md,
                            horizontalPadding,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const WardrobeHomeStatusCard(),
                                const SizedBox(height: HoomiSpacing.lg),
                                SectionHeader(label: l10n.quickActionsTitle),
                                const WardrobeHomeQuickActions(),
                                const WardrobeUnknownLocationBanner(),
                                const SizedBox(height: HoomiSpacing.lg),
                                SectionHeader(
                                  label: l10n.wardrobeYourItemsHeading,
                                ),
                                const WardrobeSavedViewsBar(),
                                WardrobeItemsToolbar(
                                  searchController: _searchController,
                                  viewMode: _viewMode,
                                  onViewModeChanged: (mode) =>
                                      setState(() => _viewMode = mode),
                                ),
                                const SizedBox(height: HoomiSpacing.sm),
                              ],
                            ),
                          ),
                        ),
                        ...(itemsState.isSearching
                            ? _buildSearchSlivers(
                                context: context,
                                horizontalPadding: horizontalPadding,
                                itemsState: itemsState,
                              )
                            : _buildItemSlivers(
                                context: context,
                                horizontalPadding: horizontalPadding,
                                itemsState: itemsState,
                                canManage: capabilities.canManageItems,
                              )),
                        // Room for the FAB so it never covers the last card.
                        const SliverToBoxAdapter(
                          child: SizedBox(height: HoomiSpacing.xl2 * 2),
                        ),
                      ],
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

  /// List or grid of [count] cards, depending on the view mode.
  Widget _cardsSliver({
    required BuildContext context,
    required double horizontalPadding,
    required int count,
    required Widget Function(BuildContext context, int index, bool grid)
    builder,
  }) {
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      sliver: _viewMode == WardrobeItemsViewMode.grid
          ? SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                // Grid cards are a fixed-height cell: avatar row + 2-line
                // name + 1-line meta — grow the cell with the text scale.
                mainAxisExtent: 96 + 76 * textScale,
                crossAxisSpacing: HoomiSpacing.sm,
                mainAxisSpacing: HoomiSpacing.sm,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => builder(context, index, true),
                childCount: count,
              ),
            )
          : SliverList.separated(
              itemCount: count,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, index) => builder(context, index, false),
            ),
    );
  }

  List<Widget> _buildItemSlivers({
    required BuildContext context,
    required double horizontalPadding,
    required WardrobeItemsState itemsState,
    required bool canManage,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);

    if (itemsState.items.isEmpty &&
        (itemsState.status == WardrobeItemsStatus.loading ||
            itemsState.status == WardrobeItemsStatus.initial)) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
            child: LoadingView(message: l10n.wardrobeHomeLoadingItems),
          ),
        ),
      ];
    }

    if (itemsState.status == WardrobeItemsStatus.failure &&
        itemsState.items.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: ErrorView(
            message: l10n.wardrobeItemsLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      ];
    }

    final visible = itemsState.visibleItems;
    final isFiltered = itemsState.typeFilter != null;

    if (visible.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: EmptyStateView(
              icon: isFiltered
                  ? Icons.filter_alt_off_outlined
                  : Icons.checkroom_outlined,
              title: isFiltered
                  ? l10n.wardrobeItemsFilteredEmptyTitle
                  : l10n.wardrobeItemsEmptyTitle,
              subtitle: isFiltered
                  ? l10n.wardrobeItemsFilteredEmptyBody
                  : l10n.wardrobeItemsEmptyBody,
              action: isFiltered
                  ? OutlinedButton(
                      onPressed: () => controller.setTypeFilter(null),
                      child: Text(l10n.wardrobeFilterAllTypes),
                    )
                  : (canManage
                        ? FilledButton.icon(
                            onPressed: () =>
                                context.push(Routes.wardrobeItemNew_),
                            icon: const Icon(Icons.add),
                            label: Text(l10n.wardrobeAddItemAction),
                          )
                        : null),
            ),
          ),
        ),
      ];
    }

    return [
      _cardsSliver(
        context: context,
        horizontalPadding: horizontalPadding,
        count: visible.length,
        builder: (context, index, grid) =>
            _buildItemCard(context, visible[index], canManage, grid: grid),
      ),
    ];
  }

  List<Widget> _buildSearchSlivers({
    required BuildContext context,
    required double horizontalPadding,
    required WardrobeItemsState itemsState,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final hits = itemsState.visibleSearchHits;
    final appliedViewId = itemsState.appliedSavedViewId;

    void retry() {
      if (appliedViewId != null) {
        controller.applySavedView(appliedViewId);
      } else {
        controller.setSearchQuery(itemsState.searchQuery);
      }
    }

    if (itemsState.searchStatus == WardrobeSearchStatus.loading &&
        hits.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
            child: LoadingView(message: l10n.wardrobeSearchLabel),
          ),
        ),
      ];
    }

    if (itemsState.searchStatus == WardrobeSearchStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: ErrorView(
            message: switch ((appliedViewId, itemsState.searchError)) {
              (null, _) => l10n.wardrobeSearchLoadError,
              (_, ValidationException()) =>
                l10n.wardrobeSavedViewInvalidFilterError,
              (_, NotFoundException()) => l10n.wardrobeSavedViewNotFoundError,
              _ => l10n.wardrobeSavedViewApplyError,
            },
            retryLabel: l10n.retry,
            onRetry: retry,
          ),
        ),
      ];
    }

    if (hits.isEmpty && !itemsState.hasMoreSearchResults) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: EmptyStateView(
              icon: Icons.search_off_outlined,
              title: l10n.wardrobeSearchNoResultsTitle,
              subtitle: l10n.wardrobeSearchNoResultsBody,
            ),
          ),
        ),
      ];
    }

    final loadMoreFailed =
        itemsState.searchError != null && !itemsState.isSearchingMore;

    return [
      _cardsSliver(
        context: context,
        horizontalPadding: horizontalPadding,
        count: hits.length,
        builder: (context, index, grid) {
          final hit = hits[index];
          final data = WardrobeItemCardData(
            id: hit.itemId,
            name: hit.name,
            wardrobeType: hit.wardrobeType,
            category: hit.category,
            primaryColor: hit.primaryColor,
          );
          void open() =>
              context.push(Routes.wardrobeItemDetail_(id: hit.itemId));
          return grid
              ? WardrobeItemGridCard(data: data, onTap: open)
              : WardrobeItemCard(data: data, onTap: open);
        },
      ),
      if (itemsState.hasMoreSearchResults)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: HoomiSpacing.md,
            ),
            child: Center(
              child: itemsState.isSearchingMore
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (loadMoreFailed)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: HoomiSpacing.sm,
                            ),
                            child: Text(
                              l10n.wardrobeHomeLoadMoreError,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        OutlinedButton(
                          onPressed: controller.loadMoreSearchResults,
                          child: Text(
                            loadMoreFailed
                                ? l10n.retry
                                : l10n.wardrobeSearchLoadMore,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
    ];
  }

  Widget _buildItemCard(
    BuildContext context,
    WardrobeItem item,
    bool canManage, {
    bool grid = false,
  }) {
    final data = WardrobeItemCardData(
      id: item.id,
      name: item.name,
      wardrobeType: item.attributes.wardrobeType,
      category: item.attributes.category,
      primaryColor: item.attributes.primaryColor,
    );
    final isBusy = _pendingDeletes.contains(item.id);
    final selected = _selectedIds.contains(item.id);
    void onTap() {
      if (_selecting) {
        _toggleSelected(item.id);
      } else {
        context.push(Routes.wardrobeItemDetail_(id: item.id));
      }
    }

    void onDelete() => _confirmDelete(context, item);
    void onLongPress() {
      if (_selecting) {
        _toggleSelected(item.id);
      } else {
        _enterSelection(item.id);
      }
    }

    return grid
        ? WardrobeItemGridCard(
            data: data,
            onTap: onTap,
            onDelete: canManage ? onDelete : null,
            isBusy: isBusy,
            onLongPress: canManage ? onLongPress : null,
            selectionMode: _selecting,
            selected: selected,
          )
        : WardrobeItemCard(
            data: data,
            onTap: onTap,
            onDelete: canManage ? onDelete : null,
            isBusy: isBusy,
            onLongPress: canManage ? onLongPress : null,
            selectionMode: _selecting,
            selected: selected,
          );
  }

  Future<void> _confirmDelete(BuildContext context, WardrobeItem item) async {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_outline, color: colorScheme.error),
        title: Text(l10n.wardrobeDeleteItemTitle),
        content: Text(l10n.wardrobeDeleteItemBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    setState(() => _pendingDeletes.add(item.id));
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final ok = await controller.deleteItem(item.id);
    if (!context.mounted) return;
    setState(() => _pendingDeletes.remove(item.id));
    // The snackbar is the only error surface; drop the stored error so it
    // does not linger in state.
    controller.clearDeleteFeedback();
    if (ok) {
      ref.invalidate(wardrobeUnknownLocationCountProvider);
      ref.read(wardrobeDashboardControllerProvider.notifier).refresh();
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.wardrobeDeleteItemSuccess : l10n.wardrobeDeleteItemError,
          ),
        ),
      );
  }
}
