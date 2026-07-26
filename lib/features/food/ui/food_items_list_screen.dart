import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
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

class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({
    super.key,
    this.showAppBar = false,
  });

  /// Keeps the screen embeddable in shells that already provide navigation.
  final bool showAppBar;

  @override
  ConsumerState<FoodItemsListScreen> createState() =>
      _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _headerActionBreakpoint = 700;
  static const double _maxContentWidth = 1320;

  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  final Set<String> _pendingItemActions = <String>{};

  FoodViewMode _viewMode = FoodViewMode.list;
  FoodSortKey _sortKey = FoodSortKey.name;
  bool _sortAscending = true;
  bool _isApplyingQuickFilter = false;
  Set<FoodTableColumn> _visibleColumns = <FoodTableColumn>{
    FoodTableColumn.name,
    FoodTableColumn.category,
    FoodTableColumn.quantity,
    FoodTableColumn.expiry,
  };

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_handleSearchFocusChanged);
    unawaited(_loadUiPreferences());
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
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _loadUiPreferences() async {
    try {
      final preferences = ref.read(serverPreferencesStoreProvider);
      final storedMode = await preferences.getString(Env.keyFoodViewMode);
      final storedColumns = await preferences.getString(
        Env.keyFoodVisibleColumns,
      );

      if (!mounted) {
        return;
      }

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
    final columns = <FoodTableColumn>{FoodTableColumn.name};
    for (final name in raw.split(',')) {
      for (final column in FoodTableColumn.values) {
        if (column.name == name) {
          columns.add(column);
          break;
        }
      }
    }
    return columns;
  }

  void _persistViewMode(FoodViewMode mode) {
    try {
      ref
          .read(serverPreferencesStoreProvider)
          .setString(Env.keyFoodViewMode, mode.name);
    } catch (_) {
      // Preference writes are best-effort only.
    }
  }

  void _persistVisibleColumns(Set<FoodTableColumn> columns) {
    try {
      ref.read(serverPreferencesStoreProvider).setString(
        Env.keyFoodVisibleColumns,
        columns.map((column) => column.name).join(','),
      );
    } catch (_) {
      // Preference writes are best-effort only.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final viewport = MediaQuery.sizeOf(context);
    final isDesktop = viewport.width >= _desktopBreakpoint;
    final showHeaderAction = viewport.width >= _headerActionBreakpoint;
    final showInlineHeaderAction = !widget.showAppBar && showHeaderAction;
    final activeFilterCount = _activeFilterCount(state);
    final visibleItems = _sortedItems(_locallyFilteredItems(state.items));
    final sidePadding = math.max(
      HoomiSpacing.md,
      (viewport.width - _maxContentWidth) / 2,
    );

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyF, control: true):
        _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true):
        _focusSearch,
        const SingleActivator(LogicalKeyboardKey.escape):
        _clearOrDismissSearch,
      },
      child: FocusTraversalGroup(
        child: Scaffold(
          appBar: widget.showAppBar ? _buildAppBar(l10n) : null,
          floatingActionButton: showInlineHeaderAction
              ? null
              : showHeaderAction
              ? FloatingActionButton.extended(
            tooltip: l10n.addFoodItemTooltip,
            onPressed: _openCreateItem,
            icon: const Icon(Icons.add),
            label: Text(l10n.foodAddItem),
          )
              : FloatingActionButton(
            tooltip: l10n.addFoodItemTooltip,
            onPressed: _openCreateItem,
            child: const Icon(Icons.add),
          ),
          body: SafeArea(
            top: !widget.showAppBar,
            child: RefreshIndicator.adaptive(
              onRefresh: _refresh,
              child: CustomScrollView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: <Widget>[
                  if (!widget.showAppBar)
                    SliverToBoxAdapter(
                      child: _CenteredContent(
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
                    child: _CenteredContent(
                      maxWidth: _maxContentWidth,
                      padding: EdgeInsets.fromLTRB(
                        HoomiSpacing.md,
                        widget.showAppBar ? HoomiSpacing.md : 0,
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                      ),
                      child: _FoodItemsToolbar(
                        l10n: l10n,
                        searchController: _searchController,
                        searchFocusNode: _searchFocusNode,
                        activeFilterCount: activeFilterCount,
                        visibleItemCount: visibleItems.length,
                        viewMode: _viewMode,
                        quickFilter: _quickFilterFor(state),
                        sortKey: _sortKey,
                        sortAscending: _sortAscending,
                        showViewLabels: isDesktop,
                        isApplyingQuickFilter: _isApplyingQuickFilter,
                        onSearchChanged: (_) => setState(() {}),
                        onClearSearch: _clearOrDismissSearch,
                        onFilterPressed: _showFilterSheet,
                        onSortPressed: _showSortSheet,
                        onManageCategoriesPressed: () => context.push(
                          Routes.pantryFoodCategories_,
                        ),
                        onQuickFilterChanged: _applyQuickFilter,
                        onViewModeChanged: _changeViewMode,
                        onColumnsPressed: _showColumnsSheet,
                      ),
                    ),
                  ),
                  if (state.status == FoodStatus.loading &&
                      state.items.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Semantics(
                        label: l10n.foodItemsLoading,
                        child: const LinearProgressIndicator(minHeight: 2),
                      ),
                    ),
                  if (state.status == FoodStatus.failure &&
                      state.items.isNotEmpty)
                    SliverToBoxAdapter(
                      child: _CenteredContent(
                        maxWidth: _maxContentWidth,
                        padding: const EdgeInsets.fromLTRB(
                          HoomiSpacing.md,
                          0,
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                        ),
                        child: _InlineErrorBanner(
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
                    viewportHeight: viewport.height,
                    viewportWidth: viewport.width,
                  ),
                  if (state.items.isNotEmpty)
                    SliverToBoxAdapter(
                      child: _CenteredContent(
                        maxWidth: _maxContentWidth,
                        padding: const EdgeInsets.symmetric(
                          horizontal: HoomiSpacing.md,
                        ),
                        child: ItemsPaginationFooter(
                          hasMore: state.hasMore,
                          isLoadingMore: state.isLoadingMore,
                          appendError: state.appendError,
                          onLoadMore: ref
                              .read(foodControllerProvider.notifier)
                              .loadMore,
                          onRetryLoadMore: ref
                              .read(foodControllerProvider.notifier)
                              .loadMore,
                        ),
                      ),
                    ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: HoomiSpacing.md * 6),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(AppLocalizations l10n) {
    return AppBar(title: Text(l10n.foodItemsTitle));
  }

  List<Widget> _buildContentSlivers({
    required AppLocalizations l10n,
    required FoodState state,
    required List<FoodItemOut> visibleItems,
    required int activeFilterCount,
    required double sidePadding,
    required double viewportHeight,
    required double viewportWidth,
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

    final hasSearch = _searchController.text.trim().isNotEmpty;
    final hasActiveFilters = activeFilterCount > 0;
    final isFiltered = hasSearch || hasActiveFilters;

    if (visibleItems.isEmpty) {
      final emptyState = EmptyStateView(
        icon: isFiltered
            ? Icons.search_off_outlined
            : Icons.inventory_2_outlined,
        title: isFiltered
            ? l10n.foodItemsFilteredEmpty
            : l10n.foodItemsEmpty,
        subtitle: isFiltered
            ? l10n.foodItemsFilteredEmptyBody
            : l10n.foodItemsEmptyBody,
        action: FilledButton.icon(
          onPressed: isFiltered
              ? () => _clearSearchAndFilters(hasActiveFilters)
              : _openCreateItem,
          icon: Icon(
            isFiltered ? Icons.filter_alt_off_outlined : Icons.add,
          ),
          label: Text(
            isFiltered ? l10n.foodClearFilters : l10n.foodAddItem,
          ),
        ),
      );

      if (state.items.isEmpty) {
        return <Widget>[
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: emptyState,
            ),
          ),
        ];
      }

      return <Widget>[
        SliverToBoxAdapter(
          child: SizedBox(
            height: math.max(360, viewportHeight * 0.5),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: emptyState,
            ),
          ),
        ),
      ];
    }

    switch (_viewMode) {
      case FoodViewMode.grid:
        return <Widget>[
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _gridColumnCount(viewportWidth),
                mainAxisExtent: _gridCardExtent(),
                crossAxisSpacing: HoomiSpacing.sm,
                mainAxisSpacing: HoomiSpacing.sm,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = visibleItems[index];
                  return FoodItemGridCard(
                    key: ValueKey<String>('food-grid-${item.id}'),
                    item: item,
                    isBusy: _pendingItemActions.contains(item.id),
                    onTap: () => _openItem(item.id),
                    onMarkConsumed: () => _markConsumed(item.id),
                    onDelete: () => _deleteItem(item.id),
                  );
                },
                childCount: visibleItems.length,
              ),
            ),
          ),
        ];
      case FoodViewMode.table:
        return <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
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
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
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

  int _gridColumnCount(double width) {
    if (width < 600) {
      return 1;
    }
    if (width < 900) {
      return 2;
    }
    if (width < 1200) {
      return 3;
    }
    return 4;
  }

  int _activeFilterCount(FoodState state) {
    return <bool>[
      state.query.categoryId != null,
      state.query.locationId != null,
      state.query.expired == true,
      state.query.expiringSoon == true,
      state.query.lowStock == true,
    ].where((active) => active).length;
  }

  FoodQuickFilter _quickFilterFor(FoodState state) {
    if (state.query.expired == true) {
      return FoodQuickFilter.expired;
    }
    if (state.query.expiringSoon == true) {
      return FoodQuickFilter.expiring;
    }
    if (state.query.lowStock == true) {
      return FoodQuickFilter.lowStock;
    }
    return FoodQuickFilter.all;
  }

  Future<void> _applyQuickFilter(FoodQuickFilter filter) async {
    if (_isApplyingQuickFilter) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final query = ref.read(foodControllerProvider).query;
    setState(() => _isApplyingQuickFilter = true);

    try {
      await ref.read(foodControllerProvider.notifier).applyFilters(
        categoryId: query.categoryId,
        locationId: query.locationId,
        expired: filter == FoodQuickFilter.expired ? true : null,
        expiringSoon: filter == FoodQuickFilter.expiring ? true : null,
        lowStock: filter == FoodQuickFilter.lowStock ? true : null,
      );
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodFilterApplyError, isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _isApplyingQuickFilter = false);
      }
    }
  }

  void _focusSearch() {
    _searchFocusNode.requestFocus();
  }

  void _clearOrDismissSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      setState(() {});
      return;
    }
    _searchFocusNode.unfocus();
  }

  Future<void> _clearSearchAndFilters(bool hasActiveFilters) async {
    final l10n = AppLocalizations.of(context)!;

    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      setState(() {});
    }

    if (!hasActiveFilters) {
      return;
    }

    try {
      await ref.read(foodControllerProvider.notifier).applyFilters(
        categoryId: null,
        locationId: null,
        expired: null,
        expiringSoon: null,
        lowStock: null,
      );
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodFilterClearError, isError: true);
      }
    }
  }

  void _changeViewMode(FoodViewMode mode) {
    if (_viewMode == mode) {
      return;
    }
    setState(() => _viewMode = mode);
    _persistViewMode(mode);
  }

  List<FoodItemOut> _locallyFilteredItems(List<FoodItemOut> items) {
    final term = _searchController.text.trim().toLowerCase();
    if (term.isEmpty) {
      return items;
    }

    return items.where((item) {
      return item.name.toLowerCase().contains(term) ||
          (item.category?.name.toLowerCase().contains(term) ?? false) ||
          (item.location?.name.toLowerCase().contains(term) ?? false);
    }).toList(growable: false);
  }

  List<FoodItemOut> _sortedItems(List<FoodItemOut> items) {
    if (items.length < 2) {
      return items;
    }

    final result = <FoodItemOut>[...items];
    final direction = _sortAscending ? 1 : -1;

    int compareNullable<T>(
        T? first,
        T? second,
        int Function(T first, T second) compare,
        ) {
      if (first == null && second == null) {
        return 0;
      }
      if (first == null) {
        return 1;
      }
      if (second == null) {
        return -1;
      }
      return compare(first, second) * direction;
    }

    int compareItems(FoodItemOut first, FoodItemOut second) {
      final comparison = switch (_sortKey) {
        FoodSortKey.name => first.name.toLowerCase().compareTo(
          second.name.toLowerCase(),
        ) *
            direction,
        FoodSortKey.category => compareNullable<String>(
          first.category?.name,
          second.category?.name,
              (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
        ),
        FoodSortKey.quantity =>
        first.quantity.compareTo(second.quantity) * direction,
        FoodSortKey.price => compareNullable<num>(
          first.price,
          second.price,
              (a, b) => a.compareTo(b),
        ),
        FoodSortKey.expiry => compareNullable<DateTime>(
          first.expiryDate,
          second.expiryDate,
              (a, b) => a.compareTo(b),
        ),
        FoodSortKey.location => compareNullable<String>(
          first.location?.name,
          second.location?.name,
              (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
        ),
      };

      if (comparison != 0) {
        return comparison;
      }
      return first.id.compareTo(second.id);
    }

    result.sort(compareItems);
    return result;
  }

  Future<void> _refresh() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(foodControllerProvider.notifier).refresh();
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodRefreshError, isError: true);
      }
    }
  }

  void _openCreateItem() {
    context.push(Routes.pantryFoodNew_);
  }

  void _openItem(String id) {
    context.push(Routes.pantryFoodDetail_(id: id));
  }

  Future<void> _markConsumed(String id) async {
    if (_pendingItemActions.contains(id)) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    setState(() => _pendingItemActions.add(id));

    try {
      await ref.read(foodControllerProvider.notifier).markConsumed(id);
      if (mounted) {
        _showSnackBar(l10n.foodMarkConsumedSuccess);
      }
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodMarkConsumedError, isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _pendingItemActions.remove(id));
      }
    }
  }

  Future<void> _deleteItem(String id) async {
    if (_pendingItemActions.contains(id)) {
      return;
    }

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

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _pendingItemActions.add(id));

    try {
      await ref.read(foodControllerProvider.notifier).deleteItem(id);
      if (mounted) {
        _showSnackBar(l10n.foodDeleteSuccess);
      }
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodDeleteError, isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _pendingItemActions.remove(id));
      }
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    final messenger = ScaffoldMessenger.of(context);

    messenger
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
    final currentState = ref.read(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (sheetContext) => FoodFilterSheet(
        initialQuery: currentState.query,
        onApply: ({
          required String? categoryId,
          bool? expired,
          bool? expiringSoon,
          bool? lowStock,
          String? locationId,
        }) {
          return controller.applyFilters(
            categoryId: categoryId,
            expired: expired,
            expiringSoon: expiringSoon,
            lowStock: lowStock,
            locationId: locationId,
          );
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final selection =
    await showModalBottomSheet<({FoodSortKey key, bool asc})>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (sheetContext) => FoodSortSheet(
        currentKey: _sortKey,
        currentAsc: _sortAscending,
      ),
    );

    if (selection == null || !mounted) {
      return;
    }

    setState(() {
      _sortKey = selection.key;
      _sortAscending = selection.asc;
    });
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
          if (!mounted) {
            return;
          }
          setState(() => _visibleColumns = columns);
          _persistVisibleColumns(columns);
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
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.foodItemsTitle,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.foodItemsSubtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (showAction) ...<Widget>[
          const SizedBox(width: HoomiSpacing.md),
          FilledButton.icon(
            onPressed: onAddPressed,
            icon: const Icon(Icons.add),
            label: Text(l10n.foodAddItem),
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
    required this.visibleItemCount,
    required this.viewMode,
    required this.quickFilter,
    required this.sortKey,
    required this.sortAscending,
    required this.showViewLabels,
    required this.isApplyingQuickFilter,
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
  final int visibleItemCount;
  final FoodViewMode viewMode;
  final FoodQuickFilter quickFilter;
  final FoodSortKey sortKey;
  final bool sortAscending;
  final bool showViewLabels;
  final bool isApplyingQuickFilter;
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
            final compactActions = constraints.maxWidth < 680;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (compactActions) ...<Widget>[
                  _buildSearchField(context),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _FilterButton(
                          l10n: l10n,
                          activeFilterCount: activeFilterCount,
                          onPressed: onFilterPressed,
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onSortPressed,
                          icon: Icon(
                            sortAscending
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                          ),
                          label: Text(_sortLabel(l10n, sortKey)),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      IconButton.outlined(
                        tooltip: l10n.foodCategoriesManage,
                        onPressed: onManageCategoriesPressed,
                        icon: const Icon(Icons.category_outlined),
                      ),
                    ],
                  ),
                ] else
                  Row(
                    children: <Widget>[
                      Expanded(child: _buildSearchField(context)),
                      const SizedBox(width: HoomiSpacing.sm),
                      _FilterButton(
                        l10n: l10n,
                        activeFilterCount: activeFilterCount,
                        onPressed: onFilterPressed,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      OutlinedButton.icon(
                        onPressed: onSortPressed,
                        icon: Icon(
                          sortAscending
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                        ),
                        label: Text(_sortLabel(l10n, sortKey)),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      IconButton.outlined(
                        tooltip: l10n.foodCategoriesManage,
                        onPressed: onManageCategoriesPressed,
                        icon: const Icon(Icons.category_outlined),
                      ),
                    ],
                  ),
                const SizedBox(height: HoomiSpacing.md),
                Stack(
                  alignment: AlignmentDirectional.centerEnd,
                  children: <Widget>[
                    FoodQuickFilterChips(
                      selected: quickFilter,
                      enabled: !isApplyingQuickFilter,
                      onSelected: onQuickFilterChanged,
                      padding: EdgeInsetsDirectional.only(
                        end: isApplyingQuickFilter ? 38 : 0,
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: isApplyingQuickFilter
                          ? const SizedBox.square(
                        key: ValueKey<String>('quick-filter-loading'),
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const SizedBox.shrink(
                        key: ValueKey<String>('quick-filter-idle'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Divider(height: 1, color: colorScheme.outlineVariant),
                const SizedBox(height: HoomiSpacing.md),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      l10n.foodItemsVisibleCount(visibleItemCount),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        _ViewToggle(
                          l10n: l10n,
                          viewMode: viewMode,
                          showLabels: showViewLabels,
                          onChanged: onViewModeChanged,
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          transitionBuilder: (child, animation) =>
                              SizeTransition(
                                sizeFactor: animation,
                                axis: Axis.horizontal,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              ),
                          child: viewMode == FoodViewMode.table
                              ? ActionChip(
                            key: const ValueKey<String>('columns'),
                            tooltip: l10n.columns,
                            avatar: const Icon(
                              Icons.view_column_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.columns),
                            onPressed: onColumnsPressed,
                          )
                              : const SizedBox.shrink(
                            key: ValueKey<String>('no-columns'),
                          ),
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
        suffixIcon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 150),
          child: showClearButton
              ? IconButton(
            key: const ValueKey<String>('clear-search'),
            tooltip: l10n.foodSearchClearTooltip,
            onPressed: onClearSearch,
            icon: const Icon(Icons.clear),
          )
              : const SizedBox.shrink(
            key: ValueKey<String>('search-empty'),
          ),
        ),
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

  String _sortLabel(AppLocalizations l10n, FoodSortKey key) {
    return switch (key) {
      FoodSortKey.name => l10n.name,
      FoodSortKey.category => l10n.category,
      FoodSortKey.quantity => l10n.quantity,
      FoodSortKey.price => l10n.price,
      FoodSortKey.expiry => l10n.expiry,
      FoodSortKey.location => l10n.location,
    };
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.l10n,
    required this.activeFilterCount,
    required this.onPressed,
  });

  final AppLocalizations l10n;
  final int activeFilterCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = activeFilterCount > 0
        ? l10n.foodActiveFiltersCount(activeFilterCount)
        : l10n.foodFilterTitle;

    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: activeFilterCount > 0,
        label: Text('$activeFilterCount'),
        child: const Icon(Icons.tune_outlined),
      ),
      label: Text(label),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({
    required this.l10n,
    required this.viewMode,
    required this.showLabels,
    required this.onChanged,
  });

  final AppLocalizations l10n;
  final FoodViewMode viewMode;
  final bool showLabels;
  final ValueChanged<FoodViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<FoodViewMode>(
      segments: <ButtonSegment<FoodViewMode>>[
        ButtonSegment<FoodViewMode>(
          value: FoodViewMode.list,
          icon: const Icon(Icons.view_agenda_outlined),
          label: showLabels ? Text(l10n.foodViewList) : null,
          tooltip: l10n.foodViewList,
        ),
        ButtonSegment<FoodViewMode>(
          value: FoodViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          label: showLabels ? Text(l10n.foodViewGrid) : null,
          tooltip: l10n.foodViewGrid,
        ),
        ButtonSegment<FoodViewMode>(
          value: FoodViewMode.table,
          icon: const Icon(Icons.table_rows_outlined),
          label: showLabels ? Text(l10n.foodViewTable) : null,
          tooltip: l10n.foodViewTable,
        ),
      ],
      selected: <FoodViewMode>{viewMode},
      onSelectionChanged: (selection) => onChanged(selection.first),
      showSelectedIcon: false,
      style: const ButtonStyle(
        minimumSize: WidgetStatePropertyAll<Size>(Size(48, 48)),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}

class _CenteredContent extends StatelessWidget {
  const _CenteredContent({
    required this.maxWidth,
    required this.padding,
    required this.child,
  });

  final double maxWidth;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: colorScheme.error.withValues(alpha: 0.35),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            children: <Widget>[
              Icon(Icons.error_outline, color: colorScheme.onErrorContainer),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(color: colorScheme.onErrorContainer),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              TextButton(
                onPressed: onRetry,
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.onErrorContainer,
                  minimumSize: const Size(48, 48),
                ),
                child: Text(retryLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}