import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_filter_sheet.dart';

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
import 'widgets/food_item_card.dart';
import 'widgets/food_item_grid_card.dart';
import 'widgets/food_list_enums.dart';
import 'widgets/food_sort_sheet.dart';
import 'widgets/food_table_view.dart';

class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});

  @override
  ConsumerState<FoodItemsListScreen> createState() =>
      _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _extendedFabBreakpoint = 700;
  static const double _maxContentWidth = 1280;
  static const double _gridCardMaxWidth = 280;
  static const double _gridCardHeight = 190;

  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  final Set<String> _pendingItemActions = <String>{};

  FoodViewMode _viewMode = FoodViewMode.list;
  FoodSortKey _sortKey = FoodSortKey.name;
  bool _sortAsc = true;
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
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);
    unawaited(_loadUiPreferences());
  }

  void _onSearchFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _loadUiPreferences() async {
    try {
      final preferences = ref.read(serverPreferencesStoreProvider);
      final mode = await preferences.getString(Env.keyFoodViewMode);
      final columns = await preferences.getString(Env.keyFoodVisibleColumns);

      if (!mounted) {
        return;
      }

      setState(() {
        if (mode != null) {
          _viewMode = FoodViewMode.values.firstWhere(
                (value) => value.name == mode,
            orElse: () => FoodViewMode.list,
          );
        }
        if (columns != null) {
          _visibleColumns = _decodeColumns(columns);
        }
      });
    } catch (_) {
      // UI preferences are non-critical. Keep safe defaults when unavailable.
    }
  }

  void _persistViewMode(FoodViewMode viewMode) {
    try {
      ref
          .read(serverPreferencesStoreProvider)
          .setString(Env.keyFoodViewMode, viewMode.name);
    } catch (_) {
      // A preference write must never block the primary screen interaction.
    }
  }

  void _persistVisibleColumns(Set<FoodTableColumn> columns) {
    try {
      ref
          .read(serverPreferencesStoreProvider)
          .setString(
        Env.keyFoodVisibleColumns,
        columns.map((column) => column.name).join(','),
      );
    } catch (_) {
      // A preference write must never block the primary screen interaction.
    }
  }

  Set<FoodTableColumn> _decodeColumns(String raw) {
    final parsed = raw
        .split(',')
        .map(
          (name) => FoodTableColumn.values.firstWhere(
            (value) => value.name == name,
        orElse: () => FoodTableColumn.name,
      ),
    )
        .toSet();

    return parsed.isEmpty
        ? <FoodTableColumn>{
      FoodTableColumn.name,
      FoodTableColumn.category,
      FoodTableColumn.quantity,
      FoodTableColumn.expiry,
    }
        : parsed;
  }

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final isDesktop = viewportWidth >= _desktopBreakpoint;
    final activeFilterCount = _activeFilterCount(state);
    final visibleItems = _sortItems(_applyLocalSearch(state.items));
    final sidePadding = math.max(
      HoomiSpacing.md,
      (viewportWidth - _maxContentWidth) / 2,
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
          // appBar: _buildAppBar(context, l10n, state),
          floatingActionButton: _buildFab(context, l10n),
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _maxContentWidth,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.sm,
                          ),
                          child: _FoodItemsToolbar(
                            l10n: l10n,
                            searchController: _searchController,
                            searchFocusNode: _searchFocusNode,
                            activeFilterCount: activeFilterCount,
                            visibleItemCount: visibleItems.length,
                            viewMode: _viewMode,
                            showViewLabels: isDesktop,
                            onSearchChanged: _onSearchChanged,
                            onClearSearch: _clearOrDismissSearch,
                            onFilterPressed: () => _showFilterSheet(context),
                            onSortPressed: _showSortSheet,
                            onViewModeChanged: _onViewModeChanged,
                            onColumnsPressed: _showColumnsSheet,
                          ),
                        ),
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
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: _maxContentWidth,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                              HoomiSpacing.md,
                              0,
                              HoomiSpacing.md,
                              HoomiSpacing.sm,
                            ),
                            child: _InlineErrorBanner(
                              message: l10n.foodItemsError,
                              retryLabel: l10n.retry,
                              onRetry: _refresh,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ..._buildContentSlivers(
                    context: context,
                    l10n: l10n,
                    state: state,
                    visibleItems: visibleItems,
                    activeFilterCount: activeFilterCount,
                    sidePadding: sidePadding,
                  ),
                  if (state.items.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: _maxContentWidth,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.md,
                            ),
                            child: ItemsPaginationFooter(
                              hasMore: state.hasMore,
                              isLoadingMore: state.isLoadingMore,
                              appendError: state.appendError,
                              onLoadMore: controller.loadMore,
                              onRetryLoadMore: controller.loadMore,
                            ),
                          ),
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

  PreferredSizeWidget _buildAppBar(
      BuildContext context,
      AppLocalizations l10n,
      FoodState state,
      ) {
    final isRefreshing =
        state.status == FoodStatus.loading || state.isLoadingMore;

    return AppBar(
      title: Text(l10n.foodItemsTitle),
    );
  }

  Widget _buildFab(BuildContext context, AppLocalizations l10n) {
    final useExtendedFab =
        MediaQuery.sizeOf(context).width >= _extendedFabBreakpoint;
    final onPressed = () => context.push(Routes.pantryFoodNew_);

    if (useExtendedFab) {
      return FloatingActionButton.extended(
        tooltip: l10n.addFoodItemTooltip,
        onPressed: onPressed,
        icon: const Icon(Icons.add),
        label: Text(l10n.foodAddItem),
      );
    }

    return FloatingActionButton(
      tooltip: l10n.addFoodItemTooltip,
      onPressed: onPressed,
      child: const Icon(Icons.add),
    );
  }

  List<Widget> _buildContentSlivers({
    required BuildContext context,
    required AppLocalizations l10n,
    required FoodState state,
    required List<FoodItemOut> visibleItems,
    required int activeFilterCount,
    required double sidePadding,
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

    if (state.status == FoodStatus.empty || visibleItems.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            child: EmptyStateView(
              icon: isFiltered
                  ? Icons.search_off_outlined
                  : Icons.set_meal_outlined,
              title: isFiltered
                  ? l10n.foodItemsFilteredEmpty
                  : l10n.foodItemsEmpty,
              subtitle: isFiltered
                  ? l10n.foodItemsFilteredEmptyBody
                  : l10n.foodItemsEmptyBody,
              action: FilledButton.icon(
                onPressed: isFiltered
                    ? () => _clearSearchAndFilters(hasActiveFilters)
                    : () => context.push(Routes.pantryFoodNew_),
                icon: Icon(
                  isFiltered ? Icons.filter_alt_off_outlined : Icons.add,
                ),
                label: Text(
                  isFiltered ? l10n.foodClearFilters : l10n.foodAddItem,
                ),
              ),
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
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: _gridCardMaxWidth,
                mainAxisExtent: _gridCardHeight,
                crossAxisSpacing: HoomiSpacing.sm,
                mainAxisSpacing: HoomiSpacing.sm,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = visibleItems[index];
                  return KeyedSubtree(
                    key: ValueKey<String>('food-grid-${item.id}'),
                    child: FoodItemGridCard(
                      item: item,
                      onTap: () => context.push(
                        Routes.pantryFoodDetail_(id: item.id),
                      ),
                      onMarkConsumed: () => _markConsumed(context, item.id),
                      onDelete: () => _deleteItem(context, item.id),
                    ),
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
                onTap: (id) =>
                    context.push(Routes.pantryFoodDetail_(id: id)),
                onMarkConsumed: (id) => _markConsumed(context, id),
                onDelete: (id) => _deleteItem(context, id),
              ),
            ),
          ),
        ];
      case FoodViewMode.list:
        return <Widget>[
          SliverList.separated(
            itemCount: visibleItems.length,
            separatorBuilder: (context, index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: const Divider(height: 1),
            ),
            itemBuilder: (context, index) {
              final item = visibleItems[index];
              return Padding(
                key: ValueKey<String>('food-list-${item.id}'),
                padding: EdgeInsets.symmetric(horizontal: sidePadding),
                child: FoodItemCard(
                  item: item,
                  onTap: () =>
                      context.push(Routes.pantryFoodDetail_(id: item.id)),
                  onMarkConsumed: () => _markConsumed(context, item.id),
                  onDelete: () => _deleteItem(context, item.id),
                ),
              );
            },
          ),
        ];
    }
  }

  int _activeFilterCount(FoodState state) {
    return <bool>[
      state.query.categoryId != null,
      state.query.locationId != null,
      state.query.expired == true,
      state.query.expiringSoon == true,
      state.query.lowStock == true,
    ].where((isActive) => isActive).length;
  }

  void _onSearchChanged(String _) {
    setState(() {});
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
        expired: null,
        expiringSoon: null,
        lowStock: null,
        locationId: null,
      );
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.foodFilterClearError, isError: true);
      }
    }
  }

  void _onViewModeChanged(FoodViewMode viewMode) {
    if (_viewMode == viewMode) {
      return;
    }

    setState(() => _viewMode = viewMode);
    _persistViewMode(viewMode);
  }

  List<FoodItemOut> _applyLocalSearch(List<FoodItemOut> items) {
    final term = _searchController.text.trim().toLowerCase();
    if (term.isEmpty) {
      return items;
    }

    // The current backend search parameters do not reliably filter food items.
    // Keep this local filter until server-side search is confirmed functional.
    return items
        .where((item) => item.name.toLowerCase().contains(term))
        .toList(growable: false);
  }

  List<FoodItemOut> _sortItems(List<FoodItemOut> items) {
    if (items.length < 2) {
      return items;
    }

    final sortedItems = <FoodItemOut>[...items];
    final direction = _sortAsc ? 1 : -1;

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
      switch (_sortKey) {
        case FoodSortKey.name:
          return first.name
              .toLowerCase()
              .compareTo(second.name.toLowerCase()) *
              direction;
        case FoodSortKey.category:
          return compareNullable<String>(
            first.category?.name,
            second.category?.name,
                (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
          );
        case FoodSortKey.quantity:
          return first.quantity.compareTo(second.quantity) * direction;
        case FoodSortKey.price:
          return compareNullable<num>(
            first.price,
            second.price,
                (a, b) => a.compareTo(b),
          );
        case FoodSortKey.expiry:
          return compareNullable<DateTime>(
            first.expiryDate,
            second.expiryDate,
                (a, b) => a.compareTo(b),
          );
        case FoodSortKey.location:
          return compareNullable<String>(
            first.location?.name,
            second.location?.name,
                (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
          );
      }
    }

    sortedItems.sort(compareItems);
    return sortedItems;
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

  Future<void> _markConsumed(BuildContext context, String id) async {
    if (_pendingItemActions.contains(id)) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    setState(() => _pendingItemActions.add(id));

    try {
      await ref.read(foodControllerProvider.notifier).markConsumed(id);
      if (!mounted) {
        return;
      }
      _showSnackBar(l10n.foodMarkConsumedSuccess);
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

  Future<void> _deleteItem(BuildContext context, String id) async {
    if (_pendingItemActions.contains(id)) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          Icons.delete_outline,
          color: colorScheme.error,
          semanticLabel: l10n.foodDeleteItemTitle,
        ),
        title: Text(l10n.foodDeleteItemTitle),
        content: Text(l10n.foodDeleteItemDescription),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.foodConsumeCancel),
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
      if (!mounted) {
        return;
      }
      _showSnackBar(l10n.foodDeleteSuccess);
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

  Future<void> _showFilterSheet(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final currentState = ref.read(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) => FoodFilterSheet(
        initialQuery: currentState.query,
        onApply:
            ({
          required String? categoryId,
          bool? expired,
          bool? expiringSoon,
          bool? lowStock,
          String? locationId,
        }) async {
          try {
            await controller.applyFilters(
              categoryId: categoryId,
              expired: expired,
              expiringSoon: expiringSoon,
              lowStock: lowStock,
              locationId: locationId,
            );
          } catch (_) {
            if (mounted) {
              _showSnackBar(l10n.foodFilterApplyError, isError: true);
            }
          }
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
      builder: (sheetContext) => FoodSortSheet(
        currentKey: _sortKey,
        currentAsc: _sortAsc,
      ),
    );

    if (selection == null || !mounted) {
      return;
    }

    setState(() {
      _sortKey = selection.key;
      _sortAsc = selection.asc;
    });
  }

  Future<void> _showColumnsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) => FoodColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          if (columns.isEmpty || !mounted) {
            return;
          }

          setState(() => _visibleColumns = columns);
          _persistVisibleColumns(columns);
        },
      ),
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
    required this.showViewLabels,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onFilterPressed,
    required this.onSortPressed,
    required this.onViewModeChanged,
    required this.onColumnsPressed,
  });

  final AppLocalizations l10n;
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final int activeFilterCount;
  final int visibleItemCount;
  final FoodViewMode viewMode;
  final bool showViewLabels;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onFilterPressed;
  final VoidCallback onSortPressed;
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
            final useStackedSearch = constraints.maxWidth < 520;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (useStackedSearch) ...<Widget>[
                  _buildSearchField(context),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      _FilterIconButton(
                        tooltip: l10n.foodFilterItemsTooltip,
                        semanticsLabel: activeFilterCount > 0
                            ? l10n.foodActiveFiltersCount(activeFilterCount)
                            : l10n.foodFilterItemsTooltip,
                        activeFilterCount: activeFilterCount,
                        onPressed: onFilterPressed,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      _ToolbarIconButton(
                        tooltip: l10n.foodSortBy,
                        icon: Icons.swap_vert,
                        onPressed: onSortPressed,
                      ),
                    ],
                  ),
                ] else
                  Row(
                    children: <Widget>[
                      Expanded(child: _buildSearchField(context)),
                      const SizedBox(width: HoomiSpacing.sm),
                      _FilterIconButton(
                        tooltip: l10n.foodFilterItemsTooltip,
                        semanticsLabel: activeFilterCount > 0
                            ? l10n.foodActiveFiltersCount(activeFilterCount)
                            : l10n.foodFilterItemsTooltip,
                        activeFilterCount: activeFilterCount,
                        onPressed: onFilterPressed,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      _ToolbarIconButton(
                        tooltip: l10n.foodSortBy,
                        icon: Icons.swap_vert,
                        onPressed: onSortPressed,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      _ToolbarIconButton(
                        tooltip: l10n.foodCategoriesManage,
                        icon: Icons.category_outlined,
                        onPressed:  () => context.push(Routes.pantryFoodCategories_),
                      ),
                    ],
                  ),
                const SizedBox(height: HoomiSpacing.md),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      l10n.foodItemsVisibleCount(visibleItemCount),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    _ViewToggle(
                      l10n: l10n,
                      viewMode: viewMode,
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

class _ToolbarIconButton extends StatelessWidget {
  const _ToolbarIconButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      tooltip: tooltip,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.surfaceContainerHighest,
        foregroundColor: colorScheme.onSurfaceVariant,
      ),
      onPressed: onPressed,
      icon: Icon(icon),
    );
  }
}

class _FilterIconButton extends StatelessWidget {
  const _FilterIconButton({
    required this.tooltip,
    required this.semanticsLabel,
    required this.activeFilterCount,
    required this.onPressed,
  });

  final String tooltip;
  final String semanticsLabel;
  final int activeFilterCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          IconButton(
            tooltip: tooltip,
            constraints: const BoxConstraints.tightFor(width: 48, height: 48),
            style: IconButton.styleFrom(
              backgroundColor: colorScheme.surfaceContainerHighest,
              foregroundColor: colorScheme.onSurfaceVariant,
            ),
            onPressed: onPressed,
            icon: const Icon(Icons.tune_outlined),
          ),
          if (activeFilterCount > 0)
            PositionedDirectional(
              top: -2,
              end: -2,
              child: ExcludeSemantics(
                child: Container(
                  constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: colorScheme.surfaceContainerLow,
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$activeFilterCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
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
          icon: const Icon(Icons.format_list_bulleted),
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
          icon: const Icon(Icons.table_chart_outlined),
          label: showLabels ? Text(l10n.foodViewTable) : null,
          tooltip: l10n.foodViewTable,
        ),
      ],
      selected: <FoodViewMode>{viewMode},
      onSelectionChanged: (selection) => onChanged(selection.first),
      showSelectedIcon: false,
      style: const ButtonStyle(
        visualDensity: VisualDensity.compact,
        minimumSize: WidgetStatePropertyAll<Size>(Size(48, 48)),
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
          border: Border.all(color: colorScheme.error.withOpacity(0.35)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            children: <Widget>[
              Icon(
                Icons.error_outline,
                color: colorScheme.onErrorContainer,
              ),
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