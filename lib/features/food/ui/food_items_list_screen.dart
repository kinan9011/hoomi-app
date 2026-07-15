import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_filter_sheet.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../data/food_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_columns_sheet.dart';
import 'widgets/food_item_card.dart';
import 'widgets/food_item_grid_card.dart';
import 'widgets/food_list_enums.dart';
import 'widgets/food_quick_filter_chips.dart';
import 'widgets/food_sort_sheet.dart';
import 'widgets/food_table_view.dart';

class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});

  @override
  ConsumerState<FoodItemsListScreen> createState() =>
      _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  late final TextEditingController _searchController;
  FoodViewMode _viewMode = FoodViewMode.list;
  FoodSortKey _sortKey = FoodSortKey.name;
  bool _sortAsc = true;
  FoodQuickFilter _quickFilter = FoodQuickFilter.all;
  String? _locationId;
  Set<FoodTableColumn> _visibleColumns = {
    FoodTableColumn.name,
    FoodTableColumn.category,
    FoodTableColumn.quantity,
    FoodTableColumn.expiry,
  };

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);

    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        appBar: _buildAppBar(context, l10n),
        body: LoadingView(
          message: l10n.foodItemsLoading,
          semanticsLabel: l10n.foodItemsLoading,
        ),
        floatingActionButton: _buildFab(context),
      );
    }

    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        appBar: _buildAppBar(context, l10n),
        body: ErrorView(
          message: l10n.foodItemsError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
        floatingActionButton: _buildFab(context),
      );
    }

    final activeFilterCount = [
      state.query.categoryId != null,
      _locationId != null,
      state.query.expired == true,
      state.query.expiringSoon == true,
      state.query.lowStock == true,
    ].where((v) => v).length;

    return Scaffold(
      appBar: _buildAppBar(context, l10n),
      floatingActionButton: _buildFab(context),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                  HoomiSpacing.md,
                  0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: l10n.foodItemsSearchHint,
                          prefixIcon: const Icon(Icons.search_outlined),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    controller.setSearch('');
                                    setState(() {});
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: colors.surfaceAlt,
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(HoomiSpacing.radiusMd),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (v) {
                          controller.setSearch(v);
                          setState(() {});
                        },
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.tune_outlined),
                          tooltip: l10n.foodFilterItemsTooltip,
                          onPressed: () => _showFilterSheet(context),
                        ),
                        if (activeFilterCount > 0)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: colors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '$activeFilterCount',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: colors.accentInk,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_vert),
                      tooltip: l10n.foodSortBy,
                      onPressed: _showSortSheet,
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _buildControlsRow(context, l10n, state),
            ),
            SliverToBoxAdapter(
              child: FoodQuickFilterChips(
                selected: _quickFilter,
                onSelected: (f) {
                  setState(() => _quickFilter = f);
                  controller.applyFilters(
                    expired: f == FoodQuickFilter.expiring ? true : null,
                    expiringSoon: f == FoodQuickFilter.fresh ? false : null,
                    lowStock: f == FoodQuickFilter.lowStock ? true : null,
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: _buildLocationRow(context, colors),
            ),
            SliverToBoxAdapter(
              child: _buildStatsRow(context, l10n, state),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.sm)),
            ..._buildItemsSlivers(context, l10n, colors, state),
            SliverToBoxAdapter(
              child: ItemsPaginationFooter(
                hasMore: state.hasMore,
                isLoadingMore: state.isLoadingMore,
                appendError: state.appendError,
                onLoadMore: controller.loadMore,
                onRetryLoadMore: controller.loadMore,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FloatingActionButton(
      tooltip: l10n.addFoodItemTooltip,
      onPressed: () => context.push(Routes.pantryFoodNew_),
      child: const Icon(Icons.add),
    );
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context, AppLocalizations l10n) {
    return AppBar(
      title: Text(l10n.foodItemsTitle),
      actions: [
        IconButton(
          tooltip: l10n.foodCategoriesManage,
          icon: const Icon(Icons.label_outline),
          onPressed: () => context.push(Routes.pantryFoodCategories_),
        ),
      ],
    );
  }

  Widget _buildControlsRow(
    BuildContext context,
    AppLocalizations l10n,
    FoodState state,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Row(
        children: [
          _ViewToggle(
            viewMode: _viewMode,
            onChanged: (v) => setState(() => _viewMode = v),
          ),
          if (_viewMode == FoodViewMode.table) ...[
            const SizedBox(width: HoomiSpacing.sm),
            ActionChip(
              label: const Text('Columns'),
              avatar: const Icon(Icons.view_column_outlined, size: 18),
              onPressed: _showColumnsSheet,
            ),
          ],
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildLocationRow(BuildContext context, HoomiColors colors) {
    return FutureBuilder<List<LocationSummary>>(
      future: ref.read(locationsRepositoryProvider).fetchLocations(),
      builder: (context, snapshot) {
        final locations = snapshot.data ?? const <LocationSummary>[];
        return SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            children: [
              FilterChip(
                label: const Text('All locations'),
                selected: _locationId == null,
                onSelected: (_) {
                  setState(() => _locationId = null);
                  ref.read(foodControllerProvider.notifier).setLocationFilter(null);
                },
              ),
              const SizedBox(width: HoomiSpacing.sm),
              ...locations.map(
                (l) => Padding(
                  padding: const EdgeInsets.only(right: HoomiSpacing.sm),
                  child: FilterChip(
                    label: Text(l.name),
                    selected: _locationId == l.id,
                    onSelected: (_) {
                      setState(() => _locationId = l.id);
                      ref
                          .read(foodControllerProvider.notifier)
                          .setLocationFilter(l.id);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsRow(
    BuildContext context,
    AppLocalizations l10n,
    FoodState state,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Text(
        l10n.foodItemsShowingCount(state.items.length, state.total),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }

  List<Widget> _buildItemsSlivers(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
    FoodState state,
  ) {
    if (state.status == FoodStatus.empty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyStateView(
            icon: Icons.set_meal_outlined,
            title: l10n.foodItemsEmpty,
            subtitle: l10n.foodItemsEmptyBody,
            action: FilledButton(
              onPressed: () => context.push(Routes.pantryFoodNew_),
              child: Text(l10n.foodAddItem),
            ),
          ),
        ),
      ];
    }

    final sorted = _sortItems(state.items);

    if (sorted.isEmpty && state.status == FoodStatus.loaded) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.foodItemsFilteredEmpty,
            subtitle: l10n.foodItemsFilteredEmptyBody,
          ),
        ),
      ];
    }

    if (_viewMode == FoodViewMode.grid) {
      return [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisExtent: 180,
              crossAxisSpacing: HoomiSpacing.sm,
              mainAxisSpacing: HoomiSpacing.sm,
            ),
            delegate: SliverChildBuilderDelegate(
              (_, i) => FoodItemGridCard(
                item: sorted[i],
                onTap: () => context
                    .push(Routes.pantryFoodDetail_(id: sorted[i].id)),
                onMarkConsumed: () => _markConsumed(context, sorted[i].id),
                onDelete: () => _deleteItem(context, sorted[i].id),
              ),
              childCount: sorted.length,
            ),
          ),
        ),
      ];
    }

    if (_viewMode == FoodViewMode.table) {
      return [
        SliverToBoxAdapter(
          child: FoodTableView(
            items: sorted,
            visibleColumns: _visibleColumns,
            onTap: (id) => context.push(Routes.pantryFoodDetail_(id: id)),
            onMarkConsumed: (id) => _markConsumed(context, id),
            onDelete: (id) => _deleteItem(context, id),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        sliver: SliverList.separated(
          itemCount: sorted.length,
          separatorBuilder: (_, i) =>
              i < sorted.length - 1 ? const Divider(height: 1) : const SizedBox.shrink(),
          itemBuilder: (_, i) => FoodItemCard(
            item: sorted[i],
            onTap: () =>
                context.push(Routes.pantryFoodDetail_(id: sorted[i].id)),
            onMarkConsumed: () => _markConsumed(context, sorted[i].id),
            onDelete: () => _deleteItem(context, sorted[i].id),
          ),
        ),
      ),
    ];
  }

  List<FoodItemOut> _sortItems(List<FoodItemOut> items) {
    final list = [...items];
    int cmp(FoodItemOut a, FoodItemOut b) {
      final dir = _sortAsc ? 1 : -1;
      switch (_sortKey) {
        case FoodSortKey.name:
          return a.name.compareTo(b.name) * dir;
        case FoodSortKey.category:
          return (a.category?.name ?? '').compareTo(b.category?.name ?? '') *
              dir;
        case FoodSortKey.quantity:
          return (a.quantity - b.quantity).toInt() * dir;
        case FoodSortKey.price:
          return ((a.price ?? 0) - (b.price ?? 0)).toInt() * dir;
        case FoodSortKey.expiry:
          final aExp = a.expiryDate ?? DateTime(9999);
          final bExp = b.expiryDate ?? DateTime(9999);
          return aExp.compareTo(bExp) * dir;
        case FoodSortKey.location:
          return (a.location?.name ?? '').compareTo(b.location?.name ?? '') *
              dir;
      }
    }

    list.sort(cmp);
    return list;
  }

  Future<void> _markConsumed(BuildContext context, String id) async {
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(foodControllerProvider.notifier).markConsumed(id);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(content: Text('Item marked consumed')),
      );
  }

  Future<void> _deleteItem(BuildContext context, String id) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.foodDeleteItemTitle),
        content: Text(l10n.foodDeleteItemDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.foodConsumeCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(foodControllerProvider.notifier).deleteItem(id);
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.foodDeleteSuccess)));
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final currentState = ref.read(foodControllerProvider);
    final ctrl = ref.read(foodControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => FoodFilterSheet(
        initialQuery: currentState.query,
        onApply: ({
          required String? categoryId,
          bool? expired,
          bool? expiringSoon,
          bool? lowStock,
        }) async {
          await ctrl.applyFilters(
            categoryId: categoryId,
            expired: expired,
            expiringSoon: expiringSoon,
            lowStock: lowStock,
          );
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final picked = await showModalBottomSheet<({FoodSortKey key, bool asc})>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => FoodSortSheet(
        currentKey: _sortKey,
        currentAsc: _sortAsc,
      ),
    );
    if (picked != null) {
      setState(() {
        _sortKey = picked.key;
        _sortAsc = picked.asc;
      });
    }
  }

  Future<void> _showColumnsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => FoodColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          setState(() {
            _visibleColumns = columns;
          });
        },
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.viewMode, required this.onChanged});

  final FoodViewMode viewMode;
  final ValueChanged<FoodViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<FoodViewMode>(
      segments: const [
        ButtonSegment(
          value: FoodViewMode.list,
          icon: Icon(Icons.format_list_bulleted),
        ),
        ButtonSegment(
          value: FoodViewMode.grid,
          icon: Icon(Icons.grid_view_outlined),
        ),
        ButtonSegment(
          value: FoodViewMode.table,
          icon: Icon(Icons.table_chart_outlined),
        ),
      ],
      selected: {viewMode},
      onSelectionChanged: (s) => onChanged(s.first),
      showSelectedIcon: false,
      style: const ButtonStyle(
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}