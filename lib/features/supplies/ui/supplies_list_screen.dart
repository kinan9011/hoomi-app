import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../features/items/ui/widgets/items_pagination_footer.dart';
import '../../../l10n/app_localizations.dart';
import '../data/supplies_controller.dart';
import '../models/supplies_models.dart';
import 'supply_item_create_screen.dart';
import 'widgets/supplies_columns_sheet.dart';
import 'widgets/supplies_filter_sheet.dart';
import 'widgets/supplies_list_enums.dart';
import 'widgets/supplies_sort_sheet.dart';
import 'widgets/supply_item_card.dart';
import 'widgets/supply_item_grid_card.dart';
import 'widgets/supply_restock_dialog.dart';
import 'widgets/supply_table_view.dart';

enum _SuppliesQuickFilter { all, lowStock }

class SuppliesListScreen extends ConsumerStatefulWidget {
  const SuppliesListScreen({
    super.key,
    this.showAppBar = false,
  });

  /// Keeps the screen embeddable in shells that already provide navigation.
  final bool showAppBar;

  @override
  ConsumerState<SuppliesListScreen> createState() => _SuppliesListScreenState();
}

class _SuppliesListScreenState extends ConsumerState<SuppliesListScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _headerActionBreakpoint = 700;
  static const double _maxContentWidth = 1320;
  static const Set<SupplyTableColumn> _defaultColumns = <SupplyTableColumn>{
    SupplyTableColumn.name,
    SupplyTableColumn.category,
    SupplyTableColumn.quantity,
    SupplyTableColumn.location,
  };

  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  final Set<String> _pendingItemActions = <String>{};

  SupplyViewMode _viewMode = SupplyViewMode.list;
  bool _isApplyingQuickFilter = false;
  Set<SupplyTableColumn> _visibleColumns = <SupplyTableColumn>{
    ..._defaultColumns,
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
    if (mounted) setState(() {});
  }

  Future<void> _loadUiPreferences() async {
    try {
      final preferences = ref.read(serverPreferencesStoreProvider);
      final storedMode = await preferences.getString(
        Env.keySuppliesViewMode,
      );
      final storedColumns = await preferences.getString(
        Env.keySuppliesVisibleColumns,
      );
      if (!mounted) return;

      setState(() {
        if (storedMode != null) {
          _viewMode = SupplyViewMode.values.firstWhere(
            (value) => value.name == storedMode,
            orElse: () => SupplyViewMode.list,
          );
        }
        if (storedColumns != null) {
          _visibleColumns = _decodeColumns(storedColumns);
        }
      });
    } catch (_) {
      // Preferences are best-effort and must not block inventory access.
    }
  }

  Set<SupplyTableColumn> _decodeColumns(String raw) {
    final columns = <SupplyTableColumn>{SupplyTableColumn.name};
    for (final name in raw.split(',')) {
      for (final column in SupplyTableColumn.values) {
        if (column.name == name) {
          columns.add(column);
          break;
        }
      }
    }
    return columns.length == 1 && raw.trim().isEmpty
        ? <SupplyTableColumn>{..._defaultColumns}
        : columns;
  }

  void _persistViewMode(SupplyViewMode mode) {
    try {
      ref
          .read(serverPreferencesStoreProvider)
          .setString(Env.keySuppliesViewMode, mode.name);
    } catch (_) {
      // Preference writes are non-critical.
    }
  }

  void _persistVisibleColumns(Set<SupplyTableColumn> columns) {
    try {
      ref.read(serverPreferencesStoreProvider).setString(
        Env.keySuppliesVisibleColumns,
        columns.map((column) => column.name).join(','),
      );
    } catch (_) {
      // Preference writes are non-critical.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(suppliesControllerProvider);
    final viewport = MediaQuery.sizeOf(context);
    final isDesktop = viewport.width >= _desktopBreakpoint;
    final showHeaderAction = viewport.width >= _headerActionBreakpoint;
    final showInlineHeaderAction = !widget.showAppBar && showHeaderAction;
    final activeFilterCount = _activeFilterCount(state);
    final visibleItems = _sortedItems(_locallyFilteredItems(state.items), state);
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
                      tooltip: l10n.addSupplyItemTooltip,
                      onPressed: _openCreateItem,
                      icon: const Icon(Icons.add),
                      label: Text(l10n.suppliesAddItem),
                    )
                  : FloatingActionButton(
                      tooltip: l10n.addSupplyItemTooltip,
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
                        child: _SuppliesPageHeader(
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
                      child: _SuppliesToolbar(
                        l10n: l10n,
                        searchController: _searchController,
                        searchFocusNode: _searchFocusNode,
                        activeFilterCount: activeFilterCount,
                        visibleItemCount: visibleItems.length,
                        viewMode: _viewMode,
                        quickFilter: _quickFilterFor(state),
                        sortKey: state.sortKey,
                        sortAscending: state.sortAsc,
                        showViewLabels: isDesktop,
                        isApplyingQuickFilter: _isApplyingQuickFilter,
                        onSearchChanged: (_) => setState(() {}),
                        onClearSearch: _clearOrDismissSearch,
                        onFilterPressed: _showFilterSheet,
                        onSortPressed: _showSortSheet,
                        onManageCategoriesPressed: () => context.push(
                          Routes.pantrySuppliesCategories_,
                        ),
                        onQuickFilterChanged: _applyQuickFilter,
                        onViewModeChanged: _changeViewMode,
                        onColumnsPressed: _showColumnsSheet,
                      ),
                    ),
                  ),
                  if (state.status == SuppliesStatus.loading &&
                      state.items.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Semantics(
                        label: l10n.pantrySuppliesLoading,
                        child: const LinearProgressIndicator(minHeight: 2),
                      ),
                    ),
                  if (state.status == SuppliesStatus.failure &&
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
                          message: l10n.pantrySuppliesError,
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
                              .read(suppliesControllerProvider.notifier)
                              .loadMore,
                          onRetryLoadMore: ref
                              .read(suppliesControllerProvider.notifier)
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
    return AppBar(title: Text(l10n.pantrySuppliesTitle));
  }

  List<Widget> _buildContentSlivers({
    required AppLocalizations l10n,
    required SuppliesState state,
    required List<SupplyItemOut> visibleItems,
    required int activeFilterCount,
    required double sidePadding,
    required double viewportHeight,
    required double viewportWidth,
  }) {
    if (state.status == SuppliesStatus.loading && state.items.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(
            message: l10n.pantrySuppliesLoading,
            semanticsLabel: l10n.pantrySuppliesLoading,
          ),
        ),
      ];
    }

    if (state.status == SuppliesStatus.failure && state.items.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.pantrySuppliesError,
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
            ? l10n.pantrySuppliesFilteredEmpty
            : l10n.pantrySuppliesEmpty,
        subtitle: isFiltered
            ? l10n.pantrySuppliesFilteredEmptyBody
            : l10n.pantrySuppliesEmptyBody,
        action: FilledButton.icon(
          onPressed: isFiltered
              ? () => _clearSearchAndFilters(hasActiveFilters)
              : _openCreateItem,
          icon: Icon(
            isFiltered ? Icons.filter_alt_off_outlined : Icons.add,
          ),
          label: Text(
            isFiltered ? l10n.pantrySuppliesClearFilters : l10n.suppliesAddItem,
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
      case SupplyViewMode.grid:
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
                  return SupplyItemGridCard(
                    key: ValueKey<String>('supply-grid-${item.id}'),
                    item: item,
                    isBusy: _pendingItemActions.contains(item.id),
                    onTap: () => _openItem(item.id),
                    onRestock: () => _restockItem(item),
                    onEdit: () => _editItem(item),
                    onDelete: () => _deleteItem(item),
                  );
                },
                childCount: visibleItems.length,
              ),
            ),
          ),
        ];
      case SupplyViewMode.table:
        if (viewportWidth < 600) {
          return <Widget>[
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              sliver: SliverList.separated(
                itemCount: visibleItems.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
                itemBuilder: (context, index) {
                  final item = visibleItems[index];
                  return SupplyTableItemCard(
                    key: ValueKey<String>('supply-table-card-${item.id}'),
                    item: item,
                    visibleColumns: _visibleColumns,
                    isBusy: _pendingItemActions.contains(item.id),
                    onTap: () => _openItem(item.id),
                    onRestock: () => _restockItem(item),
                    onEdit: () => _editItem(item),
                    onDelete: () => _deleteItem(item),
                  );
                },
              ),
            ),
          ];
        }
        return <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: SupplyTableView(
                items: visibleItems,
                visibleColumns: _visibleColumns,
                busyItemIds: _pendingItemActions,
                onTap: _openItem,
                onRestock: (id) => _restockItem(
                  visibleItems.firstWhere((item) => item.id == id),
                ),
                onEdit: (id) => _editItem(
                  visibleItems.firstWhere((item) => item.id == id),
                ),
                onDelete: (id) => _deleteItem(
                  visibleItems.firstWhere((item) => item.id == id),
                ),
              ),
            ),
          ),
        ];
      case SupplyViewMode.list:
        return <Widget>[
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            sliver: SliverList.separated(
              itemCount: visibleItems.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, index) {
                final item = visibleItems[index];
                return SupplyItemCard(
                  key: ValueKey<String>('supply-list-${item.id}'),
                  item: item,
                  isBusy: _pendingItemActions.contains(item.id),
                  onTap: () => _openItem(item.id),
                  onRestock: () => _restockItem(item),
                  onEdit: () => _editItem(item),
                  onDelete: () => _deleteItem(item),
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
    if (width < 600) return 1;
    if (width < 900) return 2;
    if (width < 1200) return 3;
    return 4;
  }

  int _activeFilterCount(SuppliesState state) {
    return <bool>[
      state.query.categoryId != null,
      state.query.locationId != null,
      state.query.lowStock == true,
    ].where((active) => active).length;
  }

  _SuppliesQuickFilter _quickFilterFor(SuppliesState state) {
    return state.query.lowStock == true
        ? _SuppliesQuickFilter.lowStock
        : _SuppliesQuickFilter.all;
  }

  Future<void> _applyQuickFilter(_SuppliesQuickFilter filter) async {
    if (_isApplyingQuickFilter) return;

    final l10n = AppLocalizations.of(context)!;
    final query = ref.read(suppliesControllerProvider).query;
    setState(() => _isApplyingQuickFilter = true);

    try {
      await ref.read(suppliesControllerProvider.notifier).applyFilters(
            categoryId: query.categoryId,
            locationId: query.locationId,
            lowStock: filter == _SuppliesQuickFilter.lowStock,
          );
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.pantrySuppliesFilterApplyError, isError: true);
      }
    } finally {
      if (mounted) setState(() => _isApplyingQuickFilter = false);
    }
  }

  void _focusSearch() => _searchFocusNode.requestFocus();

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
    if (!hasActiveFilters) return;

    try {
      await ref.read(suppliesControllerProvider.notifier).applyFilters(
            categoryId: null,
            locationId: null,
            lowStock: false,
          );
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.pantrySuppliesFilterClearError, isError: true);
      }
    }
  }

  void _changeViewMode(SupplyViewMode mode) {
    if (_viewMode == mode) return;
    setState(() => _viewMode = mode);
    _persistViewMode(mode);
  }

  List<SupplyItemOut> _locallyFilteredItems(List<SupplyItemOut> items) {
    final term = _searchController.text.trim().toLowerCase();
    if (term.isEmpty) return items;

    return items.where((item) {
      return item.name.toLowerCase().contains(term) ||
          item.description.toLowerCase().contains(term) ||
          (item.category?.name.toLowerCase().contains(term) ?? false) ||
          (item.location?.name.toLowerCase().contains(term) ?? false);
    }).toList(growable: false);
  }

  List<SupplyItemOut> _sortedItems(
    List<SupplyItemOut> items,
    SuppliesState state,
  ) {
    if (items.length < 2) return items;
    final result = <SupplyItemOut>[...items];
    final direction = state.sortAsc ? 1 : -1;

    int compareNullable<T>(
      T? first,
      T? second,
      int Function(T first, T second) compare,
    ) {
      if (first == null && second == null) return 0;
      if (first == null) return 1;
      if (second == null) return -1;
      return compare(first, second) * direction;
    }

    int compareItems(SupplyItemOut first, SupplyItemOut second) {
      final comparison = switch (state.sortKey) {
        SuppliesSortKey.name => first.name.toLowerCase().compareTo(
              second.name.toLowerCase(),
            ) *
            direction,
        SuppliesSortKey.category => compareNullable<String>(
            first.category?.name,
            second.category?.name,
            (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
          ),
        SuppliesSortKey.quantity =>
          first.quantity.compareTo(second.quantity) * direction,
        SuppliesSortKey.price => compareNullable<num>(
            first.price,
            second.price,
            (a, b) => a.compareTo(b),
          ),
        SuppliesSortKey.expiry => compareNullable<DateTime>(
            _parseDate(first.expiryDate),
            _parseDate(second.expiryDate),
            (a, b) => a.compareTo(b),
          ),
        SuppliesSortKey.location => compareNullable<String>(
            first.location?.name,
            second.location?.name,
            (a, b) => a.toLowerCase().compareTo(b.toLowerCase()),
          ),
      };
      if (comparison != 0) return comparison;
      return first.id.compareTo(second.id);
    }

    result.sort(compareItems);
    return result;
  }

  DateTime? _parseDate(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  Future<void> _refresh() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(suppliesControllerProvider.notifier).refresh();
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.pantrySuppliesRefreshError, isError: true);
      }
    }
  }

  void _openCreateItem() => context.push(Routes.pantrySuppliesNew_);

  void _openItem(String id) => context.push(
        Routes.pantrySuppliesDetail_(id: id),
      );

  Future<void> _editItem(SupplyItemOut item) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SupplyItemCreateScreen(initial: item),
      ),
    );
    if (!mounted) return;
    await _refresh();
  }

  Future<void> _restockItem(SupplyItemOut item) async {
    if (_pendingItemActions.contains(item.id)) return;

    final quantity = await SupplyRestockDialog.show(
      context,
      itemName: item.name,
    );
    if (quantity == null || !mounted) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() => _pendingItemActions.add(item.id));
    try {
      final success = await ref
          .read(suppliesControllerProvider.notifier)
          .restockItem(item.id, quantity);
      if (!mounted) return;
      _showSnackBar(
        success
            ? l10n.pantrySuppliesRestockSuccess
            : l10n.pantrySuppliesRestockError,
        isError: !success,
      );
      if (success) {
        ref.read(suppliesControllerProvider.notifier).clearCreateFeedback();
      }
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.pantrySuppliesRestockError, isError: true);
      }
    } finally {
      if (mounted) setState(() => _pendingItemActions.remove(item.id));
    }
  }

  Future<void> _deleteItem(SupplyItemOut item) async {
    if (_pendingItemActions.contains(item.id)) return;

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_outline, color: colorScheme.error),
        title: Text(l10n.pantrySuppliesDeleteItemTitle),
        content: Text(l10n.pantrySuppliesDeleteItemDescription),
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

    setState(() => _pendingItemActions.add(item.id));
    try {
      final success = await ref
          .read(suppliesControllerProvider.notifier)
          .deleteItem(item.id);
      if (!mounted) return;
      _showSnackBar(
        success
            ? l10n.pantrySuppliesDeleteSuccess
            : l10n.pantrySuppliesDeleteError,
        isError: !success,
      );
      if (success) {
        ref.read(suppliesControllerProvider.notifier).clearCreateFeedback();
      }
    } catch (_) {
      if (mounted) {
        _showSnackBar(l10n.pantrySuppliesDeleteError, isError: true);
      }
    } finally {
      if (mounted) setState(() => _pendingItemActions.remove(item.id));
    }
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
    final currentState = ref.read(suppliesControllerProvider);
    final controller = ref.read(suppliesControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (_) => SuppliesFilterSheet(
        initialQuery: currentState.query,
        onApply: ({
          required String? categoryId,
          required String? locationId,
          required bool lowStock,
        }) {
          return controller.applyFilters(
            categoryId: categoryId,
            locationId: locationId,
            lowStock: lowStock,
          );
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final state = ref.read(suppliesControllerProvider);
    final selection =
        await showModalBottomSheet<({SuppliesSortKey key, bool asc})>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (_) => SuppliesSortSheet(
        currentKey: state.sortKey,
        currentAsc: state.sortAsc,
      ),
    );
    if (selection == null || !mounted) return;
    ref
        .read(suppliesControllerProvider.notifier)
        .applySort(selection.key, selection.asc);
  }

  Future<void> _showColumnsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (_) => SuppliesColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          if (!mounted) return;
          setState(() => _visibleColumns = columns);
          _persistVisibleColumns(columns);
        },
      ),
    );
  }
}

class _SuppliesPageHeader extends StatelessWidget {
  const _SuppliesPageHeader({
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
                l10n.pantrySuppliesTitle,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.pantrySuppliesSubtitle,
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
            label: Text(l10n.suppliesAddItem),
          ),
        ],
      ],
    );
  }
}

class _SuppliesToolbar extends StatelessWidget {
  const _SuppliesToolbar({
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
  final SupplyViewMode viewMode;
  final _SuppliesQuickFilter quickFilter;
  final SuppliesSortKey sortKey;
  final bool sortAscending;
  final bool showViewLabels;
  final bool isApplyingQuickFilter;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onFilterPressed;
  final VoidCallback onSortPressed;
  final VoidCallback onManageCategoriesPressed;
  final ValueChanged<_SuppliesQuickFilter> onQuickFilterChanged;
  final ValueChanged<SupplyViewMode> onViewModeChanged;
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
            final narrowActions =
                constraints.maxWidth < 430 ||
                MediaQuery.textScalerOf(context).scale(14) > 18;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (compactActions) ...<Widget>[
                  _buildSearchField(context),
                  const SizedBox(height: HoomiSpacing.sm),
                  if (narrowActions) ...<Widget>[
                    SizedBox(
                      width: double.infinity,
                      child: _FilterButton(
                        l10n: l10n,
                        activeFilterCount: activeFilterCount,
                        onPressed: onFilterPressed,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Row(
                      children: <Widget>[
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
                          tooltip: l10n.pantrySuppliesCategoriesAction,
                          onPressed: onManageCategoriesPressed,
                          icon: const Icon(Icons.category_outlined),
                        ),
                      ],
                    ),
                  ] else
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
                          tooltip: l10n.pantrySuppliesCategoriesAction,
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
                        tooltip: l10n.pantrySuppliesCategoriesAction,
                        onPressed: onManageCategoriesPressed,
                        icon: const Icon(Icons.category_outlined),
                      ),
                    ],
                  ),
                const SizedBox(height: HoomiSpacing.md),
                Stack(
                  alignment: AlignmentDirectional.centerEnd,
                  children: <Widget>[
                    _SuppliesQuickFilterChips(
                      l10n: l10n,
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
                      l10n.pantrySuppliesVisibleCount(visibleItemCount),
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
                          child: viewMode == SupplyViewMode.table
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
        labelText: l10n.pantrySuppliesSearchLabel,
        hintText: l10n.pantrySuppliesSearchHint,
        prefixIcon: const Icon(Icons.search_outlined),
        suffixIcon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 150),
          child: showClearButton
              ? IconButton(
                  key: const ValueKey<String>('clear-search'),
                  tooltip: l10n.pantrySuppliesClearSearch,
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

  String _sortLabel(AppLocalizations l10n, SuppliesSortKey key) {
    return switch (key) {
      SuppliesSortKey.name => l10n.name,
      SuppliesSortKey.category => l10n.category,
      SuppliesSortKey.quantity => l10n.quantity,
      SuppliesSortKey.price => l10n.price,
      SuppliesSortKey.expiry => l10n.expiry,
      SuppliesSortKey.location => l10n.location,
    };
  }
}

class _SuppliesQuickFilterChips extends StatelessWidget {
  const _SuppliesQuickFilterChips({
    required this.l10n,
    required this.selected,
    required this.enabled,
    required this.onSelected,
    required this.padding,
  });

  final AppLocalizations l10n;
  final _SuppliesQuickFilter selected;
  final bool enabled;
  final ValueChanged<_SuppliesQuickFilter> onSelected;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        children: <Widget>[
          FilterChip(
            label: Text(l10n.pantrySuppliesQuickFilterAll),
            selected: selected == _SuppliesQuickFilter.all,
            onSelected: enabled
                ? (_) => onSelected(_SuppliesQuickFilter.all)
                : null,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          FilterChip(
            avatar: const Icon(Icons.warning_amber_outlined, size: 18),
            label: Text(l10n.pantrySuppliesFilterLowStockOnly),
            selected: selected == _SuppliesQuickFilter.lowStock,
            onSelected: enabled
                ? (_) => onSelected(_SuppliesQuickFilter.lowStock)
                : null,
          ),
        ],
      ),
    );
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
        ? l10n.pantrySuppliesActiveFilters(activeFilterCount)
        : l10n.pantrySuppliesFilterTitle;
    final localizedCount = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).format(activeFilterCount);

    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: activeFilterCount > 0,
        label: Text(localizedCount),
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
  final SupplyViewMode viewMode;
  final bool showLabels;
  final ValueChanged<SupplyViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<SupplyViewMode>(
      segments: <ButtonSegment<SupplyViewMode>>[
        ButtonSegment<SupplyViewMode>(
          value: SupplyViewMode.list,
          icon: const Icon(Icons.view_agenda_outlined),
          label: showLabels ? Text(l10n.pantrySuppliesViewList) : null,
          tooltip: l10n.pantrySuppliesViewList,
        ),
        ButtonSegment<SupplyViewMode>(
          value: SupplyViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          label: showLabels ? Text(l10n.pantrySuppliesViewGrid) : null,
          tooltip: l10n.pantrySuppliesViewGrid,
        ),
        ButtonSegment<SupplyViewMode>(
          value: SupplyViewMode.table,
          icon: const Icon(Icons.table_rows_outlined),
          label: showLabels ? Text(l10n.pantrySuppliesViewTable) : null,
          tooltip: l10n.pantrySuppliesViewTable,
        ),
      ],
      selected: <SupplyViewMode>{viewMode},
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