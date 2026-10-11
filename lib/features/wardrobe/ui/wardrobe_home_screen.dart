// Wardrobe home screen (Phase 2 shell + Phase 3 core item journey). This is
// the module's single mobile entry point: status/quick actions (Phase 2),
// now enriched with real item-count/today-worn-count data from
// WardrobeDashboardController, plus the full item list/search/filter/create
// journey (Phase 3) — there is no separate `/wardrobe/items` list route in
// the manifest, so the list lives here. Looks/calendar/lending/reports stay
// Phase 4 placeholders.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/wardrobe_dashboard_controller.dart';
import '../controllers/wardrobe_items_controller.dart';
import '../controllers/wardrobe_mutation_status.dart';
import '../controllers/wardrobe_unknown_locations_controller.dart';
import '../data/wardrobe_capabilities_provider.dart';
import '../data/wardrobe_items_repository.dart';
import '../data/wardrobe_transfer_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'items/wardrobe_item_format.dart';
import 'items/widgets/wardrobe_dedup_settings_sheet.dart';
import 'items/widgets/wardrobe_item_card.dart';
import 'items/widgets/wardrobe_move_location_sheet.dart';
import 'items/widgets/wardrobe_saved_views_bar.dart';
import 'items/widgets/wardrobe_saved_views_sheet.dart';
import 'items/widgets/wardrobe_unknown_locations_sheet.dart';
import 'sharing/wardrobe_share_create_sheet.dart';
import '../../../core/routing/adaptive_shell.dart';

enum _WardrobeViewMode { list, grid }

enum _WardrobeMenuAction {
  savedViews,
  careSearch,
  import,
  exportCsv,
  sharedLinks,
  dedupSettings,
  rebuildStats,
  ai,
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
  _WardrobeViewMode _viewMode = _WardrobeViewMode.list;
  final Set<String> _pendingDeletes = <String>{};

  // Bulk selection (owner-only) — mirrors the pattern in
  // printing_dashboard_screen.dart.
  final Set<String> _selectedIds = <String>{};
  bool _selecting = false;
  bool _bulkBusy = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(wardrobeItemsControllerProvider.notifier).loadSavedViews();
    });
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
    _exitSelection();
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
  Future<void> _exportCsv(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final dir = await getTemporaryDirectory();
      final date = DateTime.now().toUtc().toIso8601String().split('T').first;
      final path = '${dir.path}/wardrobe-export-$date.csv';
      final file = await ref
          .read(wardrobeTransferRepositoryProvider)
          .exportCsvToFile(path);
      if (!context.mounted) return;
      await Share.shareXFiles([XFile(file.path, mimeType: 'text/csv')]);
    } catch (error) {
      if (!context.mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(userErrorMessage(error, l10n.wardrobeExportCsvError)),
        ),
      );
    }
  }

  Future<void> _shareSelected(BuildContext context) async {
    if (_selectedIds.isEmpty) return;
    final token = await showWardrobeShareCreateSheet(
      context,
      itemIds: _selectedIds.toList(growable: false),
    );
    if (!context.mounted || token == null) return;
    _exitSelection();
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    final link = '$baseUrl/wardrobe/share/$token';
    await Share.share(link);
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
      case _WardrobeMenuAction.ai:
        context.push(Routes.wardrobeAi_);
      case _WardrobeMenuAction.aiSettings:
        context.push(Routes.wardrobeAiSettings_);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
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

    return PopScope(
      canPop: !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exitSelection();
      },
      child: Scaffold(
        appBar: _selecting
            ? AppBar(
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
                      onPressed: _bulkBusy
                          ? null
                          : () => _shareSelected(context),
                    ),
                  IconButton(
                    tooltip: l10n.wardrobeBulkMoveAction,
                    icon: const Icon(Icons.drive_file_move_outline),
                    onPressed: _bulkBusy
                        ? null
                        : () => _confirmBulkMove(context),
                  ),
                  IconButton(
                    tooltip: l10n.wardrobeBulkDeleteAction,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _bulkBusy
                        ? null
                        : () => _confirmBulkDelete(context),
                  ),
                ],
              )
            : AppBar(
                leading: shellLeading(context),
                title: Text(l10n.wardrobeModule),
                actions: [
                  PopupMenuButton<_WardrobeMenuAction>(
                    tooltip: l10n.wardrobeToolsMenuTooltip,
                    onSelected: (action) => _handleMenuAction(context, action),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: _WardrobeMenuAction.savedViews,
                        child: Text(l10n.wardrobeSavedViewsHeading),
                      ),
                      PopupMenuItem(
                        value: _WardrobeMenuAction.careSearch,
                        child: Text(l10n.wardrobeCareSearchTitle),
                      ),
                      if (capabilities.canManageItems)
                        PopupMenuItem(
                          value: _WardrobeMenuAction.import,
                          child: Text(l10n.wardrobeImportTitle),
                        ),
                      if (capabilities.canManageItems)
                        PopupMenuItem(
                          value: _WardrobeMenuAction.exportCsv,
                          child: Text(l10n.wardrobeExportCsvAction),
                        ),
                      PopupMenuItem(
                        value: _WardrobeMenuAction.sharedLinks,
                        child: Text(l10n.wardrobeSharesTitle),
                      ),
                      if (capabilities.canManageItems)
                        PopupMenuItem(
                          value: _WardrobeMenuAction.dedupSettings,
                          child: Text(l10n.wardrobeDedupSettingsHeading),
                        ),
                      if (capabilities.canManageItems)
                        PopupMenuItem(
                          value: _WardrobeMenuAction.rebuildStats,
                          child: Text(l10n.wardrobeStatsRebuildAction),
                        ),
                      PopupMenuItem(
                        value: _WardrobeMenuAction.ai,
                        child: Text(l10n.wardrobeAiTitle),
                      ),
                      if (capabilities.canManageAI)
                        PopupMenuItem(
                          value: _WardrobeMenuAction.aiSettings,
                          child: Text(l10n.wardrobeAiSettingsTitle),
                        ),
                    ],
                  ),
                ],
              ),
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
                onRefresh: () => Future.wait([
                  ref
                      .read(wardrobeDashboardControllerProvider.notifier)
                      .refresh(),
                  ref.read(wardrobeItemsControllerProvider.notifier).refresh(),
                ]),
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
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              HoomiSpacing.md,
                              horizontalPadding,
                              0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const _StatusCard(),
                                SizedBox(height: HoomiSpacing.lg),
                                Text(
                                  l10n.quickActionsTitle,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                                _QuickActions(
                                  breakpoint: breakpoint,
                                  colors: colors,
                                  canManageItems: capabilities.canManageItems,
                                ),
                                SizedBox(height: HoomiSpacing.lg),
                                const _UnknownLocationBanner(),
                                SizedBox(height: HoomiSpacing.lg),
                                SectionHeader(
                                  label: l10n.wardrobeYourItemsHeading,
                                ),
                                const WardrobeSavedViewsBar(),
                                _ItemsToolbar(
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
                        ..._buildItemSlivers(
                          context: context,
                          horizontalPadding: horizontalPadding,
                          breakpoint: breakpoint,
                          itemsState: itemsState,
                          canManage: capabilities.canManageItems,
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              HoomiSpacing.lg,
                              horizontalPadding,
                              HoomiSpacing.xl2,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SectionHeader(
                                  label: l10n.wardrobeDestinationsHeading,
                                ),
                                const _DestinationList(),
                              ],
                            ),
                          ),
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

  List<Widget> _buildItemSlivers({
    required BuildContext context,
    required double horizontalPadding,
    required LayoutBreakpoint breakpoint,
    required WardrobeItemsState itemsState,
    required bool canManage,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);

    if (itemsState.isSearching) {
      return _buildSearchSlivers(
        context: context,
        horizontalPadding: horizontalPadding,
        breakpoint: breakpoint,
        itemsState: itemsState,
        canManage: canManage,
      );
    }

    if (itemsState.status == WardrobeItemsStatus.loading &&
        itemsState.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(message: l10n.wardrobeItemsLoadError),
        ),
      ];
    }

    if (itemsState.status == WardrobeItemsStatus.failure &&
        itemsState.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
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
      if (itemsState.deleteError != null)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: HoomiInlineErrorBanner(
              message: l10n.wardrobeDeleteItemError,
              retryLabel: l10n.retry,
              onRetry: controller.clearDeleteFeedback,
            ),
          ),
        ),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        sliver: _viewMode == _WardrobeViewMode.grid
            ? SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: switch (breakpoint) {
                    LayoutBreakpoint.compact => 1,
                    LayoutBreakpoint.medium => 2,
                    LayoutBreakpoint.expanded => 3,
                  },
                  mainAxisExtent: 200,
                  crossAxisSpacing: HoomiSpacing.sm,
                  mainAxisSpacing: HoomiSpacing.sm,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildItemCard(
                    context,
                    visible[index],
                    canManage,
                    grid: true,
                  ),
                  childCount: visible.length,
                ),
              )
            : SliverList.separated(
                itemCount: visible.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
                itemBuilder: (context, index) =>
                    _buildItemCard(context, visible[index], canManage),
              ),
      ),
    ];
  }

  List<Widget> _buildSearchSlivers({
    required BuildContext context,
    required double horizontalPadding,
    required LayoutBreakpoint breakpoint,
    required WardrobeItemsState itemsState,
    required bool canManage,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);

    if (itemsState.searchStatus == WardrobeSearchStatus.loading &&
        itemsState.searchHits.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(message: l10n.wardrobeSearchLabel),
        ),
      ];
    }

    if (itemsState.searchStatus == WardrobeSearchStatus.failure) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.wardrobeSearchLoadError,
            retryLabel: l10n.retry,
            onRetry: () => controller.setSearchQuery(itemsState.searchQuery),
          ),
        ),
      ];
    }

    if (itemsState.searchHits.isEmpty) {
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

    return [
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        sliver: SliverList.separated(
          itemCount: itemsState.searchHits.length,
          separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
          itemBuilder: (context, index) {
            final hit = itemsState.searchHits[index];
            return WardrobeItemCard(
              data: WardrobeItemCardData(
                id: hit.itemId,
                name: hit.name,
                wardrobeType: hit.wardrobeType,
                category: hit.category,
                primaryColor: hit.primaryColor,
              ),
              onTap: () =>
                  context.push(Routes.wardrobeItemDetail_(id: hit.itemId)),
            );
          },
        ),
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
                  : OutlinedButton(
                      onPressed: controller.loadMoreSearchResults,
                      child: Text(l10n.wardrobeSearchLoadMore),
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
    final ok = await ref
        .read(wardrobeItemsControllerProvider.notifier)
        .deleteItem(item.id);
    if (!context.mounted) return;
    setState(() => _pendingDeletes.remove(item.id));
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

class _StatusCard extends ConsumerWidget {
  const _StatusCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final dashboard = ref.watch(wardrobeDashboardControllerProvider);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.checkroom_outlined, color: colors.accent, size: 32),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  l10n.wardrobeHomeStatusHeading,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeHomeSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          switch (dashboard.status) {
            WardrobeDashboardStatus.loading ||
            WardrobeDashboardStatus.initial => const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            WardrobeDashboardStatus.failure => Text(
              l10n.wardrobeDashboardLoadError,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.danger),
            ),
            WardrobeDashboardStatus.loaded => Wrap(
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.xs,
              children: [
                Text(
                  l10n.wardrobeItemCountLabel(dashboard.itemCount),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.wardrobeTodayWornCountLabel(dashboard.todayWornCount),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          },
          if (!capabilities.canManageItems) ...[
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              container: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Row(
                    children: [
                      Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.wardrobeReadOnlyNotice,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _UnknownLocationBanner extends ConsumerWidget {
  const _UnknownLocationBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final countAsync = ref.watch(wardrobeUnknownLocationCountProvider);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);

    return countAsync.maybeWhen(
      data: (count) {
        if (count <= 0) return const SizedBox.shrink();
        return HoomiCard(
          onTap: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(HoomiSpacing.radiusXl),
              ),
            ),
            builder: (_) => WardrobeUnknownLocationsSheet(
              canManage: capabilities.canManageItems,
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.help_outline),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.wardrobeUnknownLocationBannerTitle(count),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.wardrobeUnknownLocationBannerBody,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (_) => WardrobeUnknownLocationsSheet(
                    canManage: capabilities.canManageItems,
                  ),
                ),
                child: Text(l10n.wardrobeUnknownLocationResolveAction),
              ),
            ],
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _ItemsToolbar extends ConsumerWidget {
  const _ItemsToolbar({
    required this.searchController,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final TextEditingController searchController;
  final _WardrobeViewMode viewMode;
  final ValueChanged<_WardrobeViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final itemsState = ref.watch(wardrobeItemsControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: searchController,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            labelText: l10n.wardrobeSearchLabel,
            hintText: l10n.wardrobeSearchHint,
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: searchController.text.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.wardrobeSearchClearTooltip,
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      controller.clearSearch();
                    },
                  ),
          ),
          onChanged: controller.setSearchQuery,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ChoiceChip(
              label: Text(l10n.wardrobeFilterAllTypes),
              selected: itemsState.typeFilter == null,
              onSelected: (_) => controller.setTypeFilter(null),
            ),
            for (final type in kWardrobeTypes)
              ChoiceChip(
                label: Text(wardrobeTypeLabel(l10n, type)),
                selected: itemsState.typeFilter == type,
                onSelected: (_) => controller.setTypeFilter(type),
              ),
            const SizedBox(width: HoomiSpacing.sm),
            IconButton(
              tooltip: l10n.wardrobeViewList,
              isSelected: viewMode == _WardrobeViewMode.list,
              icon: const Icon(Icons.view_agenda_outlined),
              onPressed: () => onViewModeChanged(_WardrobeViewMode.list),
            ),
            IconButton(
              tooltip: l10n.wardrobeViewGrid,
              isSelected: viewMode == _WardrobeViewMode.grid,
              icon: const Icon(Icons.grid_view_outlined),
              onPressed: () => onViewModeChanged(_WardrobeViewMode.grid),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.breakpoint,
    required this.colors,
    required this.canManageItems,
  });

  final LayoutBreakpoint breakpoint;
  final HoomiColors colors;
  final bool canManageItems;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = <_QuickAction>[
      if (canManageItems)
        _QuickAction(
          icon: Icons.add_circle_outline,
          label: l10n.wardrobeAddItemAction,
          color: colors.primary,
          onTap: () => context.push(Routes.wardrobeItemNew_),
        ),
      _QuickAction(
        icon: Icons.today_outlined,
        label: l10n.wardrobeTodayAction,
        color: colors.info,
        onTap: () => context.push(Routes.wardrobeToday_),
      ),
      _QuickAction(
        icon: Icons.style_outlined,
        label: l10n.wardrobeLooksAction,
        color: colors.success,
        onTap: () => context.push(Routes.wardrobeLooks_),
      ),
      _QuickAction(
        icon: Icons.calendar_month_outlined,
        label: l10n.wardrobeCalendarAction,
        color: colors.warning,
        onTap: () => context.push(Routes.wardrobeCalendar_),
      ),
      _QuickAction(
        icon: Icons.swap_horiz_outlined,
        label: l10n.wardrobeLendingAction,
        color: colors.accent,
        onTap: () => context.push(Routes.wardrobeLending_),
      ),
      _QuickAction(
        icon: Icons.summarize_outlined,
        label: l10n.wardrobeReportsAction,
        color: colors.info,
        onTap: () => context.push(Routes.wardrobeReports_),
      ),
      _QuickAction(
        icon: Icons.luggage_outlined,
        label: l10n.wardrobeTripsAction,
        color: colors.primary,
        onTap: () => context.push(Routes.wardrobeTrips_),
      ),
      _QuickAction(
        icon: Icons.favorite_border_rounded,
        label: l10n.wardrobeWishlistAction,
        color: colors.accent,
        onTap: () => context.push(Routes.wardrobeWishlist_),
      ),
    ];

    final columnCount = switch (breakpoint) {
      LayoutBreakpoint.compact => 2,
      LayoutBreakpoint.medium => 3,
      LayoutBreakpoint.expanded => actions.length,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = HoomiSpacing.md * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final action in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: action.onTap,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _QuickAction {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _DestinationList extends StatelessWidget {
  const _DestinationList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final destinations = [
      _Destination(
        icon: Icons.style_outlined,
        label: l10n.wardrobeLooksAction,
        subtitle: l10n.wardrobeLooksDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeLooks_),
      ),
      _Destination(
        icon: Icons.calendar_month_outlined,
        label: l10n.wardrobeCalendarAction,
        subtitle: l10n.wardrobeCalendarDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeCalendar_),
      ),
      _Destination(
        icon: Icons.swap_horiz_outlined,
        label: l10n.wardrobeLendingAction,
        subtitle: l10n.wardrobeLendingDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeLending_),
      ),
      _Destination(
        icon: Icons.summarize_outlined,
        label: l10n.wardrobeReportsAction,
        subtitle: l10n.wardrobeReportsDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeReports_),
      ),
      _Destination(
        icon: Icons.luggage_outlined,
        label: l10n.wardrobeTripsAction,
        subtitle: l10n.wardrobeTripsDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeTrips_),
      ),
      _Destination(
        icon: Icons.favorite_border_rounded,
        label: l10n.wardrobeWishlistAction,
        subtitle: l10n.wardrobeWishlistDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeWishlist_),
      ),
    ];

    return Column(
      children: [
        for (final destination in destinations) ...[
          _DestinationTile(destination: destination),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ],
    );
  }
}

class _Destination {
  const _Destination({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({required this.destination});

  final _Destination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HoomiCard(
      onTap: destination.onTap,
      child: Row(
        children: [
          Icon(destination.icon, color: theme.colorScheme.primary),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destination.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  destination.subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
