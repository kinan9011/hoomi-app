import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/pantry/widgets/pantry_glass.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../data/food_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_columns_sheet.dart';
import 'widgets/food_filter_sheet.dart';
import 'widgets/food_item_card.dart';
import 'widgets/food_item_grid_card.dart';
import 'widgets/food_list_enums.dart';
import 'widgets/food_quick_filter_chips.dart';
import 'widgets/food_sort_sheet.dart';
import 'widgets/food_table_view.dart';

/// Pantry food list. Shell-hosted (manifest `pantryFood`: the shell draws the
/// back AppBar), so this screen never builds its own AppBar.
///
/// Optional query parameters (from the by-location screen):
/// `locationId` + `locationName` filter by a location, `noLocation=true`
/// shows only items without a location (server filter `locationId=none`).
class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});

  @override
  ConsumerState<FoodItemsListScreen> createState() =>
      _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  static const double _desktopBreakpoint = 900;

  /// "Expiring soon" window — the same 7 days the expiry stats count.
  static const int _expiringWindowDays = 7;

  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  final Set<String> _pendingItemActions = <String>{};

  FoodViewMode _viewMode = FoodViewMode.list;
  bool _isApplyingFilter = false;
  bool _routeArgsHandled = false;

  /// Display name for the location filter when it came in via the route.
  String? _routeLocationName;

  Set<FoodTableColumn> _visibleColumns = <FoodTableColumn>{
    FoodTableColumn.name,
    FoodTableColumn.category,
    FoodTableColumn.quantity,
    FoodTableColumn.expiry,
  };

  FoodController get _controller => ref.read(foodControllerProvider.notifier);

  @override
  void initState() {
    super.initState();
    // The search term lives in the (app-lifetime) controller query; restore
    // it so a returning user sees why the list is narrowed.
    _searchController = TextEditingController(
      text: ref.read(foodControllerProvider).query.q ?? '',
    );
    _searchFocusNode = FocusNode()..addListener(_handleSearchFocusChanged);
    unawaited(_loadUiPreferences());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_routeArgsHandled) return;
    _routeArgsHandled = true;
    Map<String, String> params;
    try {
      params = GoRouterState.of(context).uri.queryParameters;
    } catch (_) {
      return; // Not hosted by GoRouter (e.g. embedded in a test harness).
    }
    final locationId = params['locationId'];
    final noLocation = params['noLocation'] == 'true';
    if (locationId == null && !noLocation) return;

    _routeLocationName = noLocation ? null : params['locationName'];
    // Opened for one location: show exactly that bucket, nothing else.
    _searchController.clear();
    final next = FoodItemQuery(
      locationId: noLocation ? kFoodNoLocationId : locationId,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if ((ref.read(foodControllerProvider).query.q ?? '').isNotEmpty) {
        _controller.setSearch('');
      }
      unawaited(_applyQuery(next));
    });
  }

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_handleSearchFocusChanged)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUiPreferences() async {
    try {
      final preferences = ref.read(serverPreferencesStoreProvider);
      final storedMode = await preferences.getString(Env.keyFoodViewMode);
      final storedColumns = await preferences.getString(
        Env.keyFoodVisibleColumns,
      );
      if (!mounted) return;
      setState(() {
        if (storedMode != null) {
          _viewMode = FoodViewMode.values.firstWhere(
            (value) => value.name == storedMode,
            orElse: () => FoodViewMode.list,
          );
        }
        if (storedColumns != null) {
          _visibleColumns = _decodeColumns(storedColumns);
        }
      });
    } catch (_) {
      // Non-critical preferences must not prevent the pantry from opening.
    }
  }

  Set<FoodTableColumn> _decodeColumns(String raw) {
    final names = raw.split(',').toSet();
    return <FoodTableColumn>{
      FoodTableColumn.name,
      ...FoodTableColumn.values.where((column) => names.contains(column.name)),
    };
  }

  void _persist(String key, String value) {
    try {
      unawaited(ref.read(serverPreferencesStoreProvider).setString(key, value));
    } catch (_) {
      // Preference writes are best-effort only.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final activeFilterCount = _activeFilterCount(state.query);
    final visibleItems = _locallyFilteredItems(state.items);

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyF, control: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.escape): _clearOrDismissSearch,
      },
      child: FocusTraversalGroup(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final sidePadding = pantryGutter(width);
            final gutter = EdgeInsets.fromLTRB(sidePadding, 0, sidePadding, 0);

            return Scaffold(
              backgroundColor: Colors.transparent,
              floatingActionButton: HFab(
                label: l10n.foodAddItem,
                onPressed: _openCreateItem,
              ),
              body: BackdropGroup(
                child: SafeArea(
                  top: false,
                  child: RefreshIndicator.adaptive(
                    onRefresh: _refresh,
                    child: CustomScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: <Widget>[
                        SliverPadding(
                          padding: gutter.copyWith(top: 4),
                          sliver: SliverToBoxAdapter(
                            child: BigTitle(
                              title: l10n.foodItemsTitle,
                              subtitle: _subtitle(
                                l10n,
                                state,
                                visibleItems.length,
                                activeFilterCount,
                              ),
                              module: HoomiModule.food,
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: gutter,
                          sliver: SliverToBoxAdapter(
                            child: _FoodItemsToolbar(
                              l10n: l10n,
                              searchController: _searchController,
                              searchFocusNode: _searchFocusNode,
                              activeFilterCount: activeFilterCount,
                              shownCount: visibleItems.length,
                              totalCount: math.max(
                                state.total,
                                state.items.length,
                              ),
                              viewMode: _viewMode,
                              quickFilter: _quickFilterFor(state.query),
                              sortKey: FoodSortKeyX.fromQuery(state.query),
                              sortAscending: state.query.order != 'desc',
                              showViewLabels: width >= _desktopBreakpoint,
                              isApplyingFilter: _isApplyingFilter,
                              activeFilterChips: _activeFilterChips(
                                l10n,
                                state,
                              ),
                              onSearchChanged: _onSearchChanged,
                              onClearSearch: _clearOrDismissSearch,
                              onFilterPressed: _showFilterSheet,
                              onSortPressed: _showSortSheet,
                              onManageCategoriesPressed: () =>
                                  context.push(Routes.pantryFoodCategories_),
                              onQuickFilterChanged: _applyQuickFilter,
                              onViewModeChanged: _changeViewMode,
                              onColumnsPressed: _showColumnsSheet,
                            ),
                          ),
                        ),
                        if (state.status == FoodStatus.failure &&
                            state.items.isNotEmpty)
                          SliverPadding(
                            padding: gutter.copyWith(top: 12),
                            sliver: SliverToBoxAdapter(
                              child: HoomiInlineErrorBanner(
                                message: l10n.foodItemsError,
                                retryLabel: l10n.retry,
                                onRetry: _refresh,
                              ),
                            ),
                          ),
                        SliverPadding(
                          padding: const EdgeInsets.only(top: 12),
                          sliver: SliverMainAxisGroup(
                            slivers: _buildContentSlivers(
                              l10n: l10n,
                              state: state,
                              visibleItems: visibleItems,
                              activeFilterCount: activeFilterCount,
                              sidePadding: sidePadding,
                              width: width,
                              height: constraints.maxHeight,
                            ),
                          ),
                        ),
                        if (state.items.isNotEmpty)
                          SliverPadding(
                            padding: gutter,
                            sliver: SliverToBoxAdapter(
                              child: ItemsPaginationFooter(
                                hasMore: state.hasMore,
                                isLoadingMore: state.isLoadingMore,
                                appendError: state.appendError,
                                onLoadMore: _controller.loadMore,
                                onRetryLoadMore: _controller.loadMore,
                              ),
                            ),
                          ),
                        // Room for the FAB over the last row.
                        const SliverToBoxAdapter(child: SizedBox(height: 96)),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Home total once loaded and unfiltered; "Showing x of y" under a
  /// filter / search; nothing while loading or failed (the total is not known
  /// yet and 0 would read "No foods at home").
  String? _subtitle(
    AppLocalizations l10n,
    FoodState state,
    int shown,
    int activeFilterCount,
  ) {
    if (state.status != FoodStatus.loaded && state.status != FoodStatus.empty) {
      return null;
    }
    final total = math.max(state.total, state.items.length);
    final filtered =
        activeFilterCount > 0 || _searchController.text.trim().isNotEmpty;
    return filtered
        ? l10n.foodItemsShowingCount(shown, total)
        : l10n.foodListSubtitle(total);
  }

  List<Widget> _buildContentSlivers({
    required AppLocalizations l10n,
    required FoodState state,
    required List<FoodItemOut> visibleItems,
    required int activeFilterCount,
    required double sidePadding,
    required double width,
    required double height,
  }) {
    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(
            message: l10n.foodItemsLoading,
            semanticsLabel: l10n.foodItemsLoading,
          ),
        ),
      ];
    }

    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.foodItemsError,
            retryLabel: l10n.retry,
            onRetry: _refresh,
          ),
        ),
      ];
    }

    if (visibleItems.isEmpty) {
      final isFiltered =
          _searchController.text.trim().isNotEmpty || activeFilterCount > 0;
      final emptyState = EmptyStateView(
        icon: isFiltered
            ? Icons.search_off_outlined
            : Icons.inventory_2_outlined,
        title: isFiltered ? l10n.foodItemsFilteredEmpty : l10n.foodItemsEmpty,
        subtitle: isFiltered
            ? l10n.foodItemsFilteredEmptyBody
            : l10n.foodItemsEmptyBody,
        action: HButton(
          onPressed: isFiltered ? _clearSearchAndFilters : _openCreateItem,
          icon: isFiltered ? Icons.filter_alt_off_rounded : Icons.add_rounded,
          label: isFiltered ? l10n.foodClearFilters : l10n.foodAddItem,
        ),
      );

      return <Widget>[
        SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: math.max(320, height * 0.5)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: Center(child: emptyState),
            ),
          ),
        ),
      ];
    }

    final padding = EdgeInsets.symmetric(horizontal: sidePadding);
    switch (_viewMode) {
      case FoodViewMode.grid:
        return <Widget>[
          SliverPadding(
            padding: padding,
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _gridColumnCount(width - sidePadding * 2),
                mainAxisExtent: _gridCardExtent(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = visibleItems[index];
                return FoodItemGridCard(
                  key: ValueKey<String>('food-grid-${item.id}'),
                  item: item,
                  isBusy: _pendingItemActions.contains(item.id),
                  onTap: () => _openItem(item.id),
                  onMarkConsumed: () => _markConsumed(item.id),
                  onDelete: () => _deleteItem(item.id),
                );
              }, childCount: visibleItems.length),
            ),
          ),
        ];
      case FoodViewMode.table:
        return <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: padding,
              child: FoodTableView(
                items: visibleItems,
                visibleColumns: _visibleColumns,
                busyItemIds: _pendingItemActions,
                onTap: _openItem,
                onMarkConsumed: _markConsumed,
                onDelete: _deleteItem,
              ),
            ),
          ),
        ];
      case FoodViewMode.list:
        return <Widget>[
          GlassBlurBudget(
            itemCount: visibleItems.length,
            child: SliverPadding(
              padding: padding,
              sliver: SliverList.separated(
                itemCount: visibleItems.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = visibleItems[index];
                  return FoodItemCard(
                    key: ValueKey<String>('food-list-${item.id}'),
                    item: item,
                    isBusy: _pendingItemActions.contains(item.id),
                    onTap: () => _openItem(item.id),
                    onMarkConsumed: () => _markConsumed(item.id),
                    onDelete: () => _deleteItem(item.id),
                  );
                },
              ),
            ),
          ),
        ];
    }
  }

  double _gridCardExtent() {
    final scaledBodyHeight = MediaQuery.textScalerOf(context).scale(16);
    return 278 + math.max(0, scaledBodyHeight - 16) * 5;
  }

  /// Columns from the space actually available (not the window), so the grid
  /// stays readable next to a navigation rail.
  int _gridColumnCount(double width) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return (width / (260 * math.max(1, textScale * 0.8))).floor().clamp(1, 4);
  }

  int _activeFilterCount(FoodItemQuery query) {
    return <bool>[
      query.categoryId != null,
      query.locationId != null,
      query.expired == true,
      query.expiringSoon == true || query.expiresWithinDays != null,
      query.lowStock == true,
    ].where((active) => active).length;
  }

  FoodQuickFilter _quickFilterFor(FoodItemQuery query) {
    if (query.expired == true) return FoodQuickFilter.expired;
    if (query.expiresWithinDays != null || query.expiringSoon == true) {
      return FoodQuickFilter.expiring;
    }
    if (query.lowStock == true) return FoodQuickFilter.lowStock;
    return FoodQuickFilter.all;
  }

  /// Removable chips for the filters the quick chips don't already show.
  List<Widget> _activeFilterChips(AppLocalizations l10n, FoodState state) {
    final query = state.query;
    String? nameFrom(String? Function(FoodItemOut item) pick) {
      for (final item in state.items) {
        final name = pick(item);
        if (name != null) return name;
      }
      return null;
    }

    Widget chip({
      required IconData icon,
      required String label,
      required VoidCallback onDeleted,
    }) {
      return _ActiveFilterChip(
        icon: icon,
        label: label,
        removeTooltip: l10n.foodRemoveFilterTooltip,
        onRemove: _isApplyingFilter ? null : onDeleted,
      );
    }

    final locationId = query.locationId;
    final categoryId = query.categoryId;
    return <Widget>[
      if (locationId == kFoodNoLocationId)
        chip(
          icon: Icons.location_off_rounded,
          label: l10n.foodByLocationNoLocation,
          onDeleted: () =>
              unawaited(_applyQuery(query.copyWith(locationId: null))),
        )
      else if (locationId != null)
        chip(
          icon: Icons.place_rounded,
          label:
              _routeLocationName ??
              nameFrom(
                (item) => item.location?.id == locationId
                    ? item.location?.name
                    : null,
              ) ??
              l10n.foodFilterLocation,
          onDeleted: () {
            _routeLocationName = null;
            unawaited(_applyQuery(query.copyWith(locationId: null)));
          },
        ),
      if (categoryId != null)
        chip(
          icon: Icons.category_rounded,
          label:
              nameFrom(
                (item) => item.category?.id == categoryId
                    ? item.category?.name
                    : null,
              ) ??
              l10n.foodFilterCategory,
          onDeleted: () =>
              unawaited(_applyQuery(query.copyWith(categoryId: null))),
        ),
    ];
  }

  /// Applies every server-side filter of [query] (search term untouched).
  Future<void> _applyQuery(FoodItemQuery query) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isApplyingFilter = true);
    try {
      await _sendFilters(query);
    } catch (_) {
      if (mounted) _showSnackBar(l10n.foodFilterApplyError, isError: true);
    } finally {
      if (mounted) setState(() => _isApplyingFilter = false);
    }
  }

  /// One logical filter change. `applyFilters` updates the query
  /// synchronously before fetching, so a follow-up `setExpiresWithinDays`
  /// builds on it and supersedes that request (the controller drops stale
  /// responses) — one effective round-trip.
  Future<void> _sendFilters(FoodItemQuery query) {
    final filters = _controller.applyFilters(
      categoryId: query.categoryId,
      locationId: query.locationId,
      expired: query.expired,
      expiringSoon: null, // superseded by expiresWithinDays (stats window)
      lowStock: query.lowStock,
    );
    if (ref.read(foodControllerProvider).query.expiresWithinDays ==
        query.expiresWithinDays) {
      return filters;
    }
    unawaited(filters);
    return _controller.setExpiresWithinDays(query.expiresWithinDays);
  }

  Future<void> _applyQuickFilter(FoodQuickFilter filter) async {
    if (_isApplyingFilter) return;
    final query = ref.read(foodControllerProvider).query;
    await _applyQuery(
      query.copyWith(
        expired: filter == FoodQuickFilter.expired ? true : null,
        expiresWithinDays: filter == FoodQuickFilter.expiring
            ? _expiringWindowDays
            : null,
        lowStock: filter == FoodQuickFilter.lowStock ? true : null,
      ),
    );
  }

  void _onSearchChanged(String value) {
    setState(() {}); // instant local narrowing of the loaded page
    _controller.setSearch(value); // debounced server search across pages
  }

  void _focusSearch() => _searchFocusNode.requestFocus();

  void _clearOrDismissSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      _onSearchChanged('');
      return;
    }
    _searchFocusNode.unfocus();
  }

  Future<void> _clearSearchAndFilters() async {
    final l10n = AppLocalizations.of(context)!;
    _searchController.clear();
    setState(() {
      _routeLocationName = null;
      _isApplyingFilter = true;
    });
    try {
      await _controller.clearFilters();
    } catch (_) {
      if (mounted) _showSnackBar(l10n.foodFilterClearError, isError: true);
    } finally {
      if (mounted) setState(() => _isApplyingFilter = false);
    }
  }

  void _changeViewMode(FoodViewMode mode) {
    if (_viewMode == mode) return;
    setState(() => _viewMode = mode);
    _persist(Env.keyFoodViewMode, mode.name);
  }

  List<FoodItemOut> _locallyFilteredItems(List<FoodItemOut> items) {
    final term = _searchController.text.trim().toLowerCase();
    if (term.isEmpty) return items;

    return items
        .where((item) {
          return item.name.toLowerCase().contains(term) ||
              (item.category?.name.toLowerCase().contains(term) ?? false) ||
              (item.location?.name.toLowerCase().contains(term) ?? false);
        })
        .toList(growable: false);
  }

  Future<void> _refresh() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _controller.refresh();
    } catch (_) {
      if (mounted) _showSnackBar(l10n.foodRefreshError, isError: true);
    }
  }

  void _openCreateItem() => context.push(Routes.pantryFoodNew_);

  void _openItem(String id) => context.push(Routes.pantryFoodDetail_(id: id));

  Future<void> _runItemAction(
    String id, {
    required Future<void> Function(String id) action,
    required String success,
    required String failure,
    String? conflict,
  }) async {
    setState(() => _pendingItemActions.add(id));
    String? error;
    try {
      await action(id); // rethrows on failure
    } catch (e) {
      error = conflict != null && e is ConflictException ? conflict : failure;
    } finally {
      if (mounted) {
        setState(() => _pendingItemActions.remove(id));
        _showSnackBar(error ?? success, isError: error != null);
      }
    }
  }

  Future<void> _markConsumed(String id) async {
    if (_pendingItemActions.contains(id)) return;
    final l10n = AppLocalizations.of(context)!;
    await _runItemAction(
      id,
      action: _controller.markConsumed,
      success: l10n.foodMarkConsumedSuccess,
      failure: l10n.foodMarkConsumedError,
      conflict: l10n.foodMarkConsumedNothingLeft,
    );
  }

  Future<void> _deleteItem(String id) async {
    if (_pendingItemActions.contains(id)) return;

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_outline, color: colorScheme.error),
        title: Text(l10n.foodDeleteItemTitle),
        content: Text(l10n.foodDeleteItemDescription),
        actions: <Widget>[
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

    if (confirmed != true || !mounted) return;
    await _runItemAction(
      id,
      action: _controller.deleteItem,
      success: l10n.foodDeleteSuccess,
      failure: l10n.foodDeleteError,
    );
  }

  void _showSnackBar(String message, {bool isError = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: isError ? TextStyle(color: colorScheme.onError) : null,
          ),
          backgroundColor: isError ? colorScheme.error : null,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _showFilterSheet() async {
    final currentQuery = ref.read(foodControllerProvider).query;
    final l10n = AppLocalizations.of(context)!;

    // True while Apply / Reset is in flight: the sheet then ignores dismissal.
    final busy = ValueNotifier<bool>(false);
    final dismissible = _Inverse(busy);
    try {
      await showGlassSheet<void>(
        context,
        title: l10n.foodFilterTitle,
        tall: true,
        dismissible: dismissible,
        builder: (sheetContext) => FoodFilterSheet(
          busy: busy,
          initialQuery: currentQuery,
          onApply:
              ({
                required String? categoryId,
                bool? expired,
                bool? expiringSoon,
                bool? lowStock,
                String? locationId,
              }) {
                if (locationId != currentQuery.locationId) {
                  _routeLocationName = null;
                }
                return _sendFilters(
                  FoodItemQuery(
                    categoryId: categoryId,
                    locationId: locationId,
                    expired: expired,
                    lowStock: lowStock,
                    expiresWithinDays: expiringSoon == true
                        ? _expiringWindowDays
                        : null,
                  ),
                );
              },
        ),
      );
    } finally {
      dismissible.dispose();
      busy.dispose();
    }
  }

  Future<void> _showSortSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final query = ref.read(foodControllerProvider).query;
    final selection = await showGlassSheet<({FoodSortKey key, bool asc})>(
      context,
      title: l10n.foodSortTitle,
      builder: (sheetContext) => FoodSortSheet(
        currentKey: FoodSortKeyX.fromQuery(query),
        currentAsc: query.order != 'desc',
      ),
    );

    if (selection == null || !mounted) return;
    setState(() => _isApplyingFilter = true);
    try {
      // Server-side, so the order holds across every page.
      await _controller.setSort(
        selection.key.wireSort,
        order: selection.asc ? 'asc' : 'desc',
      );
    } catch (_) {
      if (mounted) _showSnackBar(l10n.foodFilterApplyError, isError: true);
    } finally {
      if (mounted) setState(() => _isApplyingFilter = false);
    }
  }

  Future<void> _showColumnsSheet() async {
    final l10n = AppLocalizations.of(context)!;
    await showGlassSheet<void>(
      context,
      title: l10n.foodColumnsTitle,
      builder: (sheetContext) => FoodColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          if (!mounted) return;
          setState(() => _visibleColumns = columns);
          _persist(
            Env.keyFoodVisibleColumns,
            columns.map((column) => column.name).join(','),
          );
        },
      ),
    );
  }
}

/// An active-filter pill with a remove affordance (the design's removable
/// chip); 48 px high so the whole pill is one tap target.
class _ActiveFilterChip extends StatelessWidget {
  const _ActiveFilterChip({
    required this.icon,
    required this.label,
    required this.removeTooltip,
    required this.onRemove,
  });

  final IconData icon;
  final String label;
  final String removeTooltip;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    return Tooltip(
      message: removeTooltip,
      child: Semantics(
        button: true,
        label: '$label, $removeTooltip',
        excludeSemantics: true,
        onTap: onRemove,
        child: Pressable(
          onTap: onRemove,
          borderRadius: pill,
          // Faded while a filter change is applying (onRemove is null).
          child: Opacity(
            opacity: onRemove == null ? 0.5 : 1,
            child: Container(
              constraints: const BoxConstraints(minHeight: 48, maxWidth: 260),
              padding: const EdgeInsetsDirectional.fromSTEB(14, 0, 10, 0),
              decoration: BoxDecoration(
                color: g.accentSoft,
                borderRadius: pill,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(icon, size: 18, color: g.accentText),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        14,
                        weight: FontWeight.w700,
                        color: g.accentText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.close_rounded, size: 18, color: g.accentText),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Search + filter, quick-filter chips, active filters, count and the
/// sort / categories / view controls.
class _FoodItemsToolbar extends StatelessWidget {
  const _FoodItemsToolbar({
    required this.l10n,
    required this.searchController,
    required this.searchFocusNode,
    required this.activeFilterCount,
    required this.shownCount,
    required this.totalCount,
    required this.viewMode,
    required this.quickFilter,
    required this.sortKey,
    required this.sortAscending,
    required this.showViewLabels,
    required this.isApplyingFilter,
    required this.activeFilterChips,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onFilterPressed,
    required this.onSortPressed,
    required this.onManageCategoriesPressed,
    required this.onQuickFilterChanged,
    required this.onViewModeChanged,
    required this.onColumnsPressed,
  });

  final AppLocalizations l10n;
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final int activeFilterCount;
  final int shownCount;
  final int totalCount;
  final FoodViewMode viewMode;
  final FoodQuickFilter quickFilter;
  final FoodSortKey sortKey;
  final bool sortAscending;
  final bool showViewLabels;
  final bool isApplyingFilter;
  final List<Widget> activeFilterChips;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onFilterPressed;
  final VoidCallback onSortPressed;
  final VoidCallback onManageCategoriesPressed;
  final ValueChanged<FoodQuickFilter> onQuickFilterChanged;
  final ValueChanged<FoodViewMode> onViewModeChanged;
  final VoidCallback onColumnsPressed;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: PantrySearchField(
                controller: searchController,
                focusNode: searchFocusNode,
                hint: l10n.foodItemsSearchHint,
                label: l10n.foodItemsSearchLabel,
                clearTooltip: l10n.foodSearchClearTooltip,
                onChanged: onSearchChanged,
                onClear: onClearSearch,
              ),
            ),
            const SizedBox(width: 8),
            HIconButton(
              icon: Icons.tune_rounded,
              label: l10n.foodFilterTitle,
              badgeCount: activeFilterCount,
              size: 48,
              onPressed: onFilterPressed,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: FoodQuickFilterChips(
                selected: quickFilter,
                enabled: !isApplyingFilter,
                onSelected: onQuickFilterChanged,
              ),
            ),
            AnimatedSwitcher(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              child: isApplyingFilter
                  ? Padding(
                      key: const ValueKey<String>('filter-loading'),
                      padding: const EdgeInsetsDirectional.only(start: 8),
                      child: SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          semanticsLabel: l10n.foodItemsLoading,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey<String>('filter-idle')),
            ),
          ],
        ),
        if (activeFilterChips.isNotEmpty) ...<Widget>[
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: activeFilterChips),
        ],
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: <Widget>[
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.foodItemsShowingCount(shownCount, totalCount),
                style: hText(
                  context,
                  14,
                  weight: FontWeight.w600,
                  color: g.inkSoft,
                ),
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                // The active key shows on the button when there is room,
                // otherwise in its tooltip.
                if (showViewLabels)
                  HButton.glass(
                    icon: sortAscending
                        ? Icons.arrow_upward_rounded
                        : Icons.arrow_downward_rounded,
                    label: sortKey.label(l10n),
                    tooltip: l10n.foodSortTitle,
                    onPressed: onSortPressed,
                  )
                else
                  HIconButton(
                    icon: sortAscending
                        ? Icons.arrow_upward_rounded
                        : Icons.arrow_downward_rounded,
                    label: '${l10n.foodSortTitle}: ${sortKey.label(l10n)}',
                    size: 48,
                    onPressed: onSortPressed,
                  ),
                HIconButton(
                  icon: Icons.category_rounded,
                  label: l10n.foodCategoriesManage,
                  size: 48,
                  onPressed: onManageCategoriesPressed,
                ),
                HoomiViewToggle<FoodViewMode>(
                  options: <HoomiViewOption<FoodViewMode>>[
                    HoomiViewOption<FoodViewMode>(
                      value: FoodViewMode.list,
                      icon: Icons.view_agenda_outlined,
                      label: l10n.foodViewList,
                    ),
                    HoomiViewOption<FoodViewMode>(
                      value: FoodViewMode.grid,
                      icon: Icons.grid_view_outlined,
                      label: l10n.foodViewGrid,
                    ),
                    HoomiViewOption<FoodViewMode>(
                      value: FoodViewMode.table,
                      icon: Icons.table_rows_outlined,
                      label: l10n.foodViewTable,
                    ),
                  ],
                  selected: viewMode,
                  showLabels: showViewLabels,
                  onChanged: onViewModeChanged,
                ),
                if (viewMode == FoodViewMode.table)
                  HButton.tonal(
                    icon: Icons.view_column_outlined,
                    label: l10n.columns,
                    onPressed: onColumnsPressed,
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// [ValueListenable] that holds the negation of [source].
class _Inverse extends ValueNotifier<bool> {
  _Inverse(this._source) : super(!_source.value) {
    _source.addListener(_sync);
  }

  final ValueNotifier<bool> _source;

  void _sync() => value = !_source.value;

  @override
  void dispose() {
    _source.removeListener(_sync);
    super.dispose();
  }
}
