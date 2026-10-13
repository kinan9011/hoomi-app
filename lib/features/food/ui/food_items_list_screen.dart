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
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../data/food_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_columns_sheet.dart';
import 'widgets/food_filter_sheet.dart';
import 'widgets/food_item_card.dart';
import 'widgets/food_item_grid_card.dart';
import 'widgets/food_item_visuals.dart';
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
  static const double _headerActionBreakpoint = 700;
  static const double _maxContentWidth = 1320;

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
            final showHeaderAction = width >= _headerActionBreakpoint;
            final sidePadding = HoomiOneUi.horizontalInset(
              context,
              maxWidth: _maxContentWidth,
            );

            return Scaffold(
              floatingActionButton: showHeaderAction
                  ? null
                  : FloatingActionButton(
                      tooltip: l10n.addFoodItemTooltip,
                      onPressed: _openCreateItem,
                      child: const Icon(Icons.add),
                    ),
              body: SafeArea(
                top: false,
                child: RefreshIndicator.adaptive(
                  onRefresh: _refresh,
                  child: CustomScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: <Widget>[
                      SliverToBoxAdapter(
                        child: HoomiOneUiSliverContent(
                          maxWidth: _maxContentWidth,
                          padding: const EdgeInsets.fromLTRB(
                            HoomiSpacing.md,
                            HoomiSpacing.lg,
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                          ),
                          child: _FoodPageHeader(
                            l10n: l10n,
                            showAction: showHeaderAction,
                            onAddPressed: _openCreateItem,
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: HoomiOneUiSliverContent(
                          maxWidth: _maxContentWidth,
                          padding: const EdgeInsets.fromLTRB(
                            HoomiSpacing.md,
                            0,
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                          ),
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
                            activeFilterChips: _activeFilterChips(l10n, state),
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
                        SliverToBoxAdapter(
                          child: HoomiOneUiSliverContent(
                            maxWidth: _maxContentWidth,
                            padding: const EdgeInsets.fromLTRB(
                              HoomiSpacing.md,
                              0,
                              HoomiSpacing.md,
                              HoomiSpacing.md,
                            ),
                            child: HoomiInlineErrorBanner(
                              message: l10n.foodItemsError,
                              retryLabel: l10n.retry,
                              onRetry: _refresh,
                            ),
                          ),
                        ),
                      ..._buildContentSlivers(
                        l10n: l10n,
                        state: state,
                        visibleItems: visibleItems,
                        activeFilterCount: activeFilterCount,
                        sidePadding: sidePadding,
                        width: width,
                        height: constraints.maxHeight,
                      ),
                      if (state.items.isNotEmpty)
                        SliverToBoxAdapter(
                          child: HoomiOneUiSliverContent(
                            maxWidth: _maxContentWidth,
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.md,
                            ),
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
                      const SliverToBoxAdapter(
                        child: SizedBox(height: HoomiSpacing.md * 6),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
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
        action: FilledButton.icon(
          onPressed: isFiltered ? _clearSearchAndFilters : _openCreateItem,
          icon: Icon(isFiltered ? Icons.filter_alt_off_outlined : Icons.add),
          label: Text(
            isFiltered ? l10n.foodClearFilters : l10n.foodAddItem,
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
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
                crossAxisSpacing: HoomiSpacing.sm,
                mainAxisSpacing: HoomiSpacing.sm,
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
          SliverPadding(
            padding: padding,
            sliver: SliverList.separated(
              itemCount: visibleItems.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: HoomiSpacing.sm),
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
      return InputChip(
        avatar: Icon(icon, size: 18),
        label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        deleteButtonTooltipMessage: l10n.foodRemoveFilterTooltip,
        onDeleted: _isApplyingFilter ? null : onDeleted,
      );
    }

    final locationId = query.locationId;
    final categoryId = query.categoryId;
    return <Widget>[
      if (locationId == kFoodNoLocationId)
        chip(
          icon: Icons.location_off_outlined,
          label: l10n.foodByLocationNoLocation,
          onDeleted: () =>
              unawaited(_applyQuery(query.copyWith(locationId: null))),
        )
      else if (locationId != null)
        chip(
          icon: Icons.place_outlined,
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
          icon: Icons.category_outlined,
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

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (sheetContext) => FoodFilterSheet(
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
  }

  Future<void> _showSortSheet() async {
    final selection = await showModalBottomSheet<({FoodSortKey key, bool asc})>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (sheetContext) {
        final query = ref.read(foodControllerProvider).query;
        return FoodSortSheet(
          currentKey: FoodSortKeyX.fromQuery(query),
          currentAsc: query.order != 'desc',
        );
      },
    );

    if (selection == null || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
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
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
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

class _FoodPageHeader extends StatelessWidget {
  const _FoodPageHeader({
    required this.l10n,
    required this.showAction,
    required this.onAddPressed,
  });

  final AppLocalizations l10n;
  final bool showAction;
  final VoidCallback onAddPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FoodHeading(
                l10n.foodItemsTitle,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.foodItemsSubtitle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (showAction) ...<Widget>[
          const SizedBox(width: HoomiSpacing.md),
          Flexible(
            child: FilledButton.icon(
              onPressed: onAddPressed,
              icon: const Icon(Icons.add),
              label: Text(
                l10n.foodAddItem,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Buttons keep their natural width and wrap onto a new run when the row
    // is too narrow (phones, German, 2x text); labels ellipsize instead of
    // being squeezed into one letter per line.
    final actions = <Widget>[
      FilledButton.tonalIcon(
        onPressed: onFilterPressed,
        icon: Badge(
          isLabelVisible: activeFilterCount > 0,
          label: Text('$activeFilterCount'),
          child: const Icon(Icons.tune_outlined),
        ),
        label: Text(
          activeFilterCount > 0
              ? l10n.foodActiveFiltersCount(activeFilterCount)
              : l10n.foodFilterTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      OutlinedButton.icon(
        onPressed: onSortPressed,
        icon: Icon(sortAscending ? Icons.arrow_upward : Icons.arrow_downward),
        label: Text(
          sortKey.label(l10n),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      IconButton.outlined(
        tooltip: l10n.foodCategoriesManage,
        onPressed: onManageCategoriesPressed,
        icon: const Icon(Icons.category_outlined),
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Side-by-side needs room for the search field next to three
            // buttons whose labels grow with the text scale.
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final stacked =
                constraints.maxWidth < 680 * math.max(1, textScale * 0.8);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (stacked) ...<Widget>[
                  _buildSearchField(context),
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: actions,
                  ),
                ] else
                  Row(
                    children: <Widget>[
                      Expanded(child: _buildSearchField(context)),
                      for (final action in actions) ...<Widget>[
                        const SizedBox(width: HoomiSpacing.sm),
                        action,
                      ],
                    ],
                  ),
                const SizedBox(height: HoomiSpacing.md),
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
                      duration: const Duration(milliseconds: 180),
                      child: isApplyingFilter
                          ? Padding(
                              key: const ValueKey<String>('filter-loading'),
                              padding: const EdgeInsetsDirectional.only(
                                start: HoomiSpacing.sm,
                              ),
                              child: SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  semanticsLabel: l10n.foodItemsLoading,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(
                              key: ValueKey<String>('filter-idle'),
                            ),
                    ),
                  ],
                ),
                if (activeFilterChips.isNotEmpty) ...<Widget>[
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.sm,
                    children: activeFilterChips,
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                Divider(height: 1, color: colorScheme.outlineVariant),
                const SizedBox(height: HoomiSpacing.md),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: <Widget>[
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        l10n.foodItemsShowingCount(shownCount, totalCount),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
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
                          ActionChip(
                            tooltip: l10n.columns,
                            avatar: const Icon(
                              Icons.view_column_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.columns),
                            onPressed: onColumnsPressed,
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final showClearButton =
        searchFocusNode.hasFocus || searchController.text.isNotEmpty;

    return TextField(
      controller: searchController,
      focusNode: searchFocusNode,
      textInputAction: TextInputAction.search,
      autocorrect: false,
      enableSuggestions: false,
      decoration: InputDecoration(
        labelText: l10n.foodItemsSearchLabel,
        hintText: l10n.foodItemsSearchHint,
        prefixIcon: const Icon(Icons.search_outlined),
        suffixIcon: showClearButton
            ? IconButton(
                tooltip: l10n.foodSearchClearTooltip,
                onPressed: onClearSearch,
                icon: const Icon(Icons.clear),
              )
            : null,
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      onChanged: onSearchChanged,
    );
  }
}
