// Wardrobe home screen — the module's single mobile entry point and its only
// item list (there is no separate `/wardrobe/items` route). Glass redesign
// (`hoomi-screens3.jsx:232-268`): BigTitle with piece/outfit counts, a
// Clothes | Outfits switch, today's outfit, type chips, clothing tiles and
// the "Add clothing" FAB. Every Wardrobe destination is in the top bar's
// tools menu. Search, saved views, sort, list/grid, the unknown-location
// queue and owner bulk selection (share / move / delete) are kept. The
// section widgets live in `widgets/wardrobe_home_sections.dart` and
// `home/wardrobe_home_today.dart`.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/wardrobe_dashboard_controller.dart';
import '../controllers/wardrobe_item_covers_provider.dart';
import '../controllers/wardrobe_items_controller.dart';
import '../controllers/wardrobe_looks_controller.dart';
import '../controllers/wardrobe_mutation_status.dart';
import '../controllers/wardrobe_unknown_locations_controller.dart';
import '../data/wardrobe_capabilities_provider.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'home/wardrobe_home_today.dart';
import 'items/widgets/wardrobe_dedup_settings_sheet.dart';
import 'items/widgets/wardrobe_item_card.dart';
import 'items/widgets/wardrobe_move_location_sheet.dart';
import 'items/widgets/wardrobe_saved_views_bar.dart';
import 'items/widgets/wardrobe_saved_views_sheet.dart';
import 'looks/wardrobe_rules_screen.dart';
import 'sharing/wardrobe_share_create_sheet.dart';
import 'transfer/wardrobe_export_action.dart';
import 'widgets/wardrobe_home_sections.dart';

const _module = HoomiModule.wardrobe;

enum _WardrobeMenuAction {
  today,
  lending,
  trips,
  wishlist,
  ai,
  import,
  sharedLinks,
  rules,
  reports,
  calendar,
  careSearch,
  savedViews,
  exportCsv,
  dedupSettings,
  rebuildStats,
  aiSettings,
}

enum _HomeTab { clothes, outfits }

class WardrobeHomeScreen extends ConsumerStatefulWidget {
  const WardrobeHomeScreen({super.key});

  @override
  ConsumerState<WardrobeHomeScreen> createState() => _WardrobeHomeScreenState();
}

class _WardrobeHomeScreenState extends ConsumerState<WardrobeHomeScreen> {
  late final TextEditingController _searchController;
  _HomeTab _tab = _HomeTab.clothes;
  WardrobeItemsViewMode _viewMode = WardrobeItemsViewMode.grid;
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

  /// Keeps other Wardrobe surfaces' "worn today" summary current.
  void _refreshDashboard() {
    if (ref.exists(wardrobeDashboardControllerProvider)) {
      ref.read(wardrobeDashboardControllerProvider.notifier).refresh();
    }
  }

  Future<void> _refreshAll() {
    _refreshDashboard();
    return Future.wait([
      ref.read(wardrobeItemsControllerProvider.notifier).refresh(),
      ref.read(wardrobeLooksControllerProvider.notifier).refresh(),
      ref
          .refresh(wardrobeHomeTodayProvider.future)
          .then<void>((_) {}, onError: (_) {}),
      ref
          .refresh(wardrobeItemCoversProvider.future)
          .then<void>((_) {}, onError: (_) {}),
      ref
          .refresh(wardrobeUnknownLocationCountProvider.future)
          .then<void>((_) {}, onError: (_) {}),
    ]);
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
          ref.invalidate(wardrobeUnknownLocationCountProvider);
          await _showBulkResultSnackbar(context, result, wasDelete: false);
          return result != null;
        },
      ),
    );
    if (applied == true && mounted) _exitSelection();
  }

  Future<bool?> _confirmDestructive(
    BuildContext context, {
    required String title,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_outline, color: g.danger.fg),
        title: Text(title),
        content: Text(l10n.wardrobeDeleteItemBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          HButton.danger(
            small: true,
            label: l10n.delete,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmBulkDelete(BuildContext context) async {
    if (_selectedIds.isEmpty || _bulkBusy) return;
    final ids = _selectedIds.toList(growable: false);
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmDestructive(
      context,
      title: l10n.wardrobeBulkDeleteTitle(ids.length),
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
      ref.invalidate(wardrobeHomeTodayProvider);
      _refreshDashboard();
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
          HButton(
            small: true,
            label: l10n.wardrobeStatsRebuildAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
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
      await ref.read(wardrobeItemsControllerProvider.notifier).refresh();
      ref.invalidate(wardrobeHomeTodayProvider);
      _refreshDashboard();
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
    // Sub-screens can log wears (Today, Calendar…): reload on return.
    void open(String location) => pushFromWardrobeHome(context, ref, location);
    switch (action) {
      case _WardrobeMenuAction.today:
        open(Routes.wardrobeToday_);
      case _WardrobeMenuAction.lending:
        open(Routes.wardrobeLending_);
      case _WardrobeMenuAction.trips:
        open(Routes.wardrobeTrips_);
      case _WardrobeMenuAction.wishlist:
        open(Routes.wardrobeWishlist_);
      case _WardrobeMenuAction.ai:
        open(Routes.wardrobeAi_);
      case _WardrobeMenuAction.import:
        open(Routes.wardrobeImport_);
      case _WardrobeMenuAction.sharedLinks:
        open(Routes.wardrobeShares_);
      case _WardrobeMenuAction.rules:
        // Rules have no manifest route; the Looks screen pushes them too.
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const WardrobeRulesScreen()),
        );
      case _WardrobeMenuAction.reports:
        open(Routes.wardrobeReports_);
      case _WardrobeMenuAction.calendar:
        open(Routes.wardrobeCalendar_);
      case _WardrobeMenuAction.careSearch:
        open(Routes.wardrobeCareSearch_);
      case _WardrobeMenuAction.savedViews:
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const WardrobeSavedViewsSheet(),
        );
      case _WardrobeMenuAction.exportCsv:
        _exportCsv(context);
      case _WardrobeMenuAction.dedupSettings:
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const WardrobeDedupSettingsSheet(),
        );
      case _WardrobeMenuAction.rebuildStats:
        _confirmRebuildStats(context);
      case _WardrobeMenuAction.aiSettings:
        open(Routes.wardrobeAiSettings_);
    }
  }

  PreferredSizeWidget _buildTopBar(
    BuildContext context,
    WardrobeCapabilities capabilities,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (_selecting) {
      void Function()? busyGuard(void Function() action) =>
          _bulkBusy ? null : action;
      return GlassTopBar(
        leading: TopBarLeading.close,
        onLeading: () {
          if (!_bulkBusy) _exitSelection();
        },
        title: Semantics(
          liveRegion: true,
          child: Text(l10n.itemsSelectedCount(_selectedIds.length)),
        ),
        actions: [
          if (capabilities.canManageSharing)
            HIconButton(
              icon: Icons.ios_share_outlined,
              label: l10n.wardrobeShareAction,
              onPressed: busyGuard(() => _shareSelected(context)),
            ),
          HIconButton(
            icon: Icons.drive_file_move_outline,
            label: l10n.wardrobeBulkMoveAction,
            onPressed: busyGuard(() => _confirmBulkMove(context)),
          ),
          HIconButton(
            icon: Icons.delete_outline,
            label: l10n.wardrobeBulkDeleteAction,
            onPressed: busyGuard(() => _confirmBulkDelete(context)),
          ),
        ],
      );
    }

    return shellTopBar(
      context,
      actions: [
        PopupMenuButton<_WardrobeMenuAction>(
          tooltip: l10n.wardrobeToolsMenuTooltip,
          icon: Icon(Icons.more_horiz_rounded, color: context.glass.ink),
          onSelected: (action) => _handleMenuAction(context, action),
          itemBuilder: (context) => [
            _menuItem(
              _WardrobeMenuAction.today,
              Icons.today_outlined,
              l10n.wardrobeTodayAction,
            ),
            _menuItem(
              _WardrobeMenuAction.lending,
              Icons.swap_horiz_outlined,
              l10n.wardrobeLendingAction,
            ),
            _menuItem(
              _WardrobeMenuAction.trips,
              Icons.luggage_outlined,
              l10n.wardrobeTripsAction,
            ),
            _menuItem(
              _WardrobeMenuAction.wishlist,
              Icons.favorite_border_rounded,
              l10n.wardrobeWishlistAction,
            ),
            // The AI area is owner-only (WR52).
            if (capabilities.canManageAI)
              _menuItem(
                _WardrobeMenuAction.ai,
                Icons.auto_awesome_outlined,
                l10n.wardrobeHomeAiStylist,
              ),
            if (capabilities.canManageItems)
              _menuItem(
                _WardrobeMenuAction.import,
                Icons.file_download_outlined,
                l10n.wardrobeImportTitle,
              ),
            if (capabilities.canManageSharing)
              _menuItem(
                _WardrobeMenuAction.sharedLinks,
                Icons.link_outlined,
                l10n.wardrobeSharesTitle,
              ),
            _menuItem(
              _WardrobeMenuAction.rules,
              Icons.rule_outlined,
              l10n.wardrobeRulesAction,
            ),
            _menuItem(
              _WardrobeMenuAction.reports,
              Icons.summarize_outlined,
              l10n.wardrobeReportsAction,
            ),
            _menuItem(
              _WardrobeMenuAction.calendar,
              Icons.calendar_month_outlined,
              l10n.wardrobeCalendarAction,
            ),
            _menuItem(
              _WardrobeMenuAction.careSearch,
              Icons.local_laundry_service_outlined,
              l10n.wardrobeCareSearchTitle,
            ),
            const PopupMenuDivider(),
            _menuItem(
              _WardrobeMenuAction.savedViews,
              Icons.bookmarks_outlined,
              l10n.wardrobeSavedViewsHeading,
            ),
            if (capabilities.canManageItems) ...[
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
          const SizedBox(width: 12),
          Flexible(child: Text(label)),
        ],
      ),
    );
  }

  /// "{n} pieces · {m} outfits"; each part only once its list has loaded.
  String? _subtitle(AppLocalizations l10n, WardrobeItemsState items) {
    final pieces =
        items.status == WardrobeItemsStatus.loaded ||
            items.status == WardrobeItemsStatus.empty
        ? items.items.length
        : ref.watch(wardrobeHomeTodayProvider).valueOrNull?.itemsTotal;
    final looks = ref.watch(wardrobeLooksControllerProvider);
    final outfits =
        looks.status == WardrobeLooksListStatus.loaded ||
            looks.status == WardrobeLooksListStatus.empty
        ? looks.looks.length
        : null;
    final parts = [
      if (pieces != null) l10n.wardrobeHomePieces(pieces),
      if (outfits != null) l10n.wardrobeHomeOutfits(outfits),
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  Widget _tabs(BuildContext context, AppLocalizations l10n) {
    final options = [
      HoomiViewOption(
        value: _HomeTab.clothes,
        icon: Icons.checkroom_rounded,
        label: l10n.wardrobeHomeClothesTab,
      ),
      HoomiViewOption(
        value: _HomeTab.outfits,
        icon: Icons.style_rounded,
        label: l10n.wardrobeHomeOutfitsTab,
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: HoomiViewToggle<_HomeTab>(
          // Icons + tooltips when the labels won't fit (320 px, 2x text).
          showLabels: _labelsFit(context, options, c.maxWidth),
          selected: _tab,
          onChanged: (tab) {
            _exitSelection();
            setState(() => _tab = tab);
          },
          options: options,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final itemsState = ref.watch(wardrobeItemsControllerProvider);
    final clothes = _tab == _HomeTab.clothes;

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
        backgroundColor: Colors.transparent,
        appBar: _buildTopBar(context, capabilities),
        floatingActionButton:
            (capabilities.canManageItems && !_selecting && clothes)
            ? HFab(
                label: l10n.wardrobeHomeAddClothing,
                onPressed: () => context.push(Routes.wardrobeItemNew_),
              )
            : null,
        // One BackdropGroup for every glass tile in the (lazy) grid.
        body: BackdropGroup(
          child: SafeArea(
            top: false,
            child: RefreshIndicator(
              onRefresh: _refreshAll,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final side = width >= 900
                      ? math.max(
                          32.0,
                          (width - GlassScreen.maxContentWidth) / 2,
                        )
                      : 16.0;
                  final gutter = EdgeInsetsDirectional.only(
                    start: side,
                    end: side,
                  );

                  return CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      if (_bulkBusy)
                        const SliverToBoxAdapter(
                          child: LinearProgressIndicator(minHeight: 3),
                        ),
                      SliverPadding(
                        padding: gutter.add(const EdgeInsets.only(top: 4)),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              BigTitle(
                                title: l10n.wardrobeModule,
                                subtitle: _subtitle(l10n, itemsState),
                                module: _module,
                              ),
                              if (!capabilities.canManageItems)
                                const WardrobeReadOnlyNotice(),
                              _tabs(context, l10n),
                              if (clothes) ...[
                                const WardrobeTodayOutfitSection(),
                                const WardrobeUnknownLocationBanner(),
                                const SizedBox(height: 20),
                                const WardrobeSavedViewsBar(),
                                WardrobeItemsToolbar(
                                  searchController: _searchController,
                                  viewMode: _viewMode,
                                  onViewModeChanged: (mode) =>
                                      setState(() => _viewMode = mode),
                                ),
                                const SizedBox(height: 12),
                              ] else
                                const WardrobeHomeOutfits(),
                            ],
                          ),
                        ),
                      ),
                      if (clothes)
                        ...(itemsState.isSearching
                            ? _buildSearchSlivers(
                                context: context,
                                gutter: gutter,
                                width: width,
                                itemsState: itemsState,
                              )
                            : _buildItemSlivers(
                                context: context,
                                gutter: gutter,
                                width: width,
                                itemsState: itemsState,
                                canManage: capabilities.canManageItems,
                              )),
                      // Room for the FAB so it never covers the last card.
                      const SliverToBoxAdapter(child: SizedBox(height: 112)),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// List or grid of [count] cards, depending on the view mode. The grid is
  /// the design's 3 (phone) / 4 (tablet) / 6 (desktop) column tiles.
  Widget _cardsSliver({
    required BuildContext context,
    required EdgeInsetsGeometry gutter,
    required double width,
    required int count,
    required Widget Function(BuildContext context, int index, bool grid)
    builder,
  }) {
    final textScale =
        MediaQuery.textScalerOf(context).scale(10) /
        10 *
        context.glass.textScale;
    // Large grids drop the per-card backdrop blur (Wave 12 blur budget).
    return GlassBlurBudget(
      itemCount: count,
      child: SliverPadding(
        padding: gutter,
        sliver: _viewMode == WardrobeItemsViewMode.grid
            ? SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: width >= 900
                      ? 6
                      : width >= 600
                      ? 4
                      : 3,
                  mainAxisExtent: WardrobeItemGridCard.extentFor(textScale),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => builder(context, index, true),
                  childCount: count,
                ),
              )
            : SliverList.separated(
                itemCount: count,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => builder(context, index, false),
              ),
      ),
    );
  }

  List<Widget> _buildItemSlivers({
    required BuildContext context,
    required EdgeInsetsGeometry gutter,
    required double width,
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
            padding: const EdgeInsets.symmetric(vertical: 32),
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
        SliverPadding(
          padding: gutter,
          sliver: SliverToBoxAdapter(
            child: isFiltered
                ? EmptyStateView(
                    icon: Icons.filter_alt_off_outlined,
                    title: l10n.wardrobeItemsFilteredEmptyTitle,
                    subtitle: l10n.wardrobeItemsFilteredEmptyBody,
                    actionLabel: l10n.wardrobeFilterAllTypes,
                    onAction: () => controller.setTypeFilter(null),
                  )
                : EmptyStateView(
                    icon: Icons.checkroom_outlined,
                    title: l10n.wardrobeItemsEmptyTitle,
                    subtitle: l10n.wardrobeItemsEmptyBody,
                    actionLabel: canManage ? l10n.wardrobeAddItemAction : null,
                    actionIcon: canManage ? Icons.add_rounded : null,
                    onAction: canManage
                        ? () => context.push(Routes.wardrobeItemNew_)
                        : null,
                  ),
          ),
        ),
      ];
    }

    final timesWorn = {
      for (final item
          in ref.watch(wardrobeHomeTodayProvider).valueOrNull?.items ??
              const <WardrobeTodayItem>[])
        item.itemId: item.timesWorn,
    };
    final covers =
        ref.watch(wardrobeItemCoversProvider).valueOrNull ??
        const <String, String>{};

    return [
      _cardsSliver(
        context: context,
        gutter: gutter,
        width: width,
        count: visible.length,
        builder: (context, index, grid) => _buildItemCard(
          context,
          visible[index],
          canManage,
          grid: grid,
          timesWorn: timesWorn[visible[index].id],
          coverUrl: covers[visible[index].id],
        ),
      ),
    ];
  }

  List<Widget> _buildSearchSlivers({
    required BuildContext context,
    required EdgeInsetsGeometry gutter,
    required double width,
    required WardrobeItemsState itemsState,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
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
            padding: const EdgeInsets.symmetric(vertical: 32),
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
        SliverPadding(
          padding: gutter,
          sliver: SliverToBoxAdapter(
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
    final covers =
        ref.watch(wardrobeItemCoversProvider).valueOrNull ??
        const <String, String>{};

    return [
      _cardsSliver(
        context: context,
        gutter: gutter,
        width: width,
        count: hits.length,
        builder: (context, index, grid) {
          final hit = hits[index];
          final data = WardrobeItemCardData(
            id: hit.itemId,
            name: hit.name,
            wardrobeType: hit.wardrobeType,
            category: hit.category,
            primaryColor: hit.primaryColor,
            coverUrl: covers[hit.itemId],
          );
          void open() => pushFromWardrobeHome(
            context,
            ref,
            Routes.wardrobeItemDetail_(id: hit.itemId),
          );
          return grid
              ? WardrobeItemGridCard(data: data, onTap: open)
              : WardrobeItemCard(data: data, onTap: open);
        },
      ),
      if (itemsState.hasMoreSearchResults)
        SliverPadding(
          padding: gutter.add(const EdgeInsets.symmetric(vertical: 16)),
          sliver: SliverToBoxAdapter(
            child: Center(
              child: itemsState.isSearchingMore
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (loadMoreFailed)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              l10n.wardrobeHomeLoadMoreError,
                              textAlign: TextAlign.center,
                              style: hText(context, 14, color: g.danger.fg),
                            ),
                          ),
                        HButton.glass(
                          label: loadMoreFailed
                              ? l10n.retry
                              : l10n.wardrobeSearchLoadMore,
                          onPressed: controller.loadMoreSearchResults,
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
    int? timesWorn,
    String? coverUrl,
  }) {
    final data = WardrobeItemCardData(
      id: item.id,
      name: item.name,
      wardrobeType: item.attributes.wardrobeType,
      category: item.attributes.category,
      primaryColor: item.attributes.primaryColor,
      coverUrl: coverUrl,
    );
    final isBusy = _pendingDeletes.contains(item.id);
    final selected = _selectedIds.contains(item.id);
    void onTap() {
      if (_selecting) {
        _toggleSelected(item.id);
      } else {
        pushFromWardrobeHome(
          context,
          ref,
          Routes.wardrobeItemDetail_(id: item.id),
        );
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
        // Design tiles carry no delete button (it covered the swatch on
        // 3-column phones): delete from the list view or via long-press.
        ? WardrobeItemGridCard(
            data: data,
            onTap: onTap,
            isBusy: isBusy,
            onLongPress: canManage ? onLongPress : null,
            selectionMode: _selecting,
            selected: selected,
            timesWorn: timesWorn,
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
    final confirmed = await _confirmDestructive(
      context,
      title: l10n.wardrobeDeleteItemTitle,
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
      ref.invalidate(wardrobeHomeTodayProvider);
      _refreshDashboard();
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

/// Whether [HoomiViewToggle] with labels fits in [maxWidth] (same sum as
/// `reports_screen.dart`: per segment 2×14 padding + 20 icon + 6 gap, plus
/// the pill's padding, gap and border).
bool _labelsFit(
  BuildContext context,
  List<HoomiViewOption<Object?>> options,
  double maxWidth,
) {
  final style = hText(context, 13.5, weight: FontWeight.w700);
  var need = 2.0 * 2 + 2 * (options.length - 1) + 2;
  for (final o in options) {
    final painter = TextPainter(
      text: TextSpan(text: o.label, style: style),
      textScaler: MediaQuery.textScalerOf(context),
      textDirection: Directionality.of(context),
      maxLines: 1,
    )..layout();
    need += 54 + painter.width;
    painter.dispose();
  }
  return need <= maxWidth;
}
