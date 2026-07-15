import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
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

class SuppliesListScreen extends ConsumerStatefulWidget {
  const SuppliesListScreen({super.key});

  @override
  ConsumerState<SuppliesListScreen> createState() => _SuppliesListScreenState();
}

class _SuppliesListScreenState extends ConsumerState<SuppliesListScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  SupplyViewMode _viewMode = SupplyViewMode.list;
  Set<SupplyTableColumn> _visibleColumns = {
    SupplyTableColumn.name,
    SupplyTableColumn.category,
    SupplyTableColumn.quantity,
    SupplyTableColumn.location,
  };

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    _loadUiPrefs();
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keySuppliesViewMode);
    final cols = await prefs.getString(Env.keySuppliesVisibleColumns);
    if (!mounted) return;
    setState(() {
      if (mode != null) {
        _viewMode = SupplyViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => SupplyViewMode.list,
        );
      }
      if (cols != null) {
        _visibleColumns = _decodeColumns(cols);
      }
    });
  }

  Set<SupplyTableColumn> _decodeColumns(String raw) {
    final parsed = raw
        .split(',')
        .map(
          (n) => SupplyTableColumn.values.firstWhere(
            (e) => e.name == n,
            orElse: () => SupplyTableColumn.name,
          ),
        )
        .toSet();
    return parsed.isEmpty
        ? {
            SupplyTableColumn.name,
            SupplyTableColumn.category,
            SupplyTableColumn.quantity,
            SupplyTableColumn.location,
          }
        : parsed;
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(suppliesControllerProvider);
    final controller = ref.read(suppliesControllerProvider.notifier);

    if (state.status == SuppliesStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.pantrySuppliesLoading,
            semanticsLabel: l10n.pantrySuppliesLoading,
          ),
        ),
        floatingActionButton: _buildFab(context),
      );
    }

    if (state.status == SuppliesStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.pantrySuppliesError,
            retryLabel: l10n.commonRetry,
            onRetry: controller.retry,
          ),
        ),
        floatingActionButton: _buildFab(context),
      );
    }

    final activeFilterCount = [
      state.query.categoryId != null,
      state.query.locationId != null,
      state.query.lowStock == true,
    ].where((v) => v).length;

    return Scaffold(
      floatingActionButton: _buildFab(context),
      body: SafeArea(
        child: RefreshIndicator(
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
                          focusNode: _searchFocusNode,
                          decoration: InputDecoration(
                            hintText: l10n.pantrySuppliesSearchHint,
                            prefixIcon: const Icon(Icons.search_outlined),
                            suffixIcon:
                                _searchFocusNode.hasFocus ||
                                    _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      if (_searchController.text.isNotEmpty) {
                                        _searchController.clear();
                                      } else {
                                        _searchFocusNode.unfocus();
                                      }
                                      setState(() {});
                                    },
                                  )
                                : null,
                            filled: true,
                            fillColor: colors.surfaceAlt,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusMd,
                              ),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        child: _searchFocusNode.hasFocus
                            ? const SizedBox(width: 0)
                            : SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                physics: const NeverScrollableScrollPhysics(),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.tune_outlined),
                                          tooltip:
                                              l10n.pantrySuppliesFilterTooltip,
                                          onPressed: () =>
                                              _showFilterSheet(context),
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
                                    IconButton(
                                      tooltip:
                                          l10n.pantrySuppliesCategoriesAction,
                                      icon: const Icon(Icons.category_outlined),
                                      onPressed: () => context.push(
                                        Routes.pantrySuppliesCategories_,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _buildControlsRow(context, state)),
              const SliverToBoxAdapter(
                child: SizedBox(height: HoomiSpacing.sm),
              ),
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
      ),
    );
  }

  Widget _buildFab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FloatingActionButton(
      tooltip: l10n.addSupplyItemTooltip,
      onPressed: () => context.push(Routes.pantrySuppliesNew_),
      child: const Icon(Icons.add),
    );
  }

  Widget _buildControlsRow(BuildContext context, SuppliesState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Row(
        children: [
          _ViewToggle(
            viewMode: _viewMode,
            onChanged: (v) {
              setState(() => _viewMode = v);
              ref
                  .read(serverPreferencesStoreProvider)
                  .setString(Env.keySuppliesViewMode, v.name);
            },
          ),
          if (_viewMode == SupplyViewMode.table) ...[
            const SizedBox(width: HoomiSpacing.sm),
            ActionChip(
              label: Text(AppLocalizations.of(context)!.columns),
              avatar: const Icon(Icons.view_column_outlined, size: 18),
              onPressed: _showColumnsSheet,
            ),
          ],
          const Spacer(),
        ],
      ),
    );
  }

  List<Widget> _buildItemsSlivers(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
    SuppliesState state,
  ) {
    if (state.status == SuppliesStatus.empty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyStateView(
            icon: Icons.inventory_2_outlined,
            title: l10n.pantrySuppliesEmpty,
            subtitle: l10n.pantrySuppliesEmptyBody,
            action: FilledButton(
              onPressed: () => context.push(Routes.pantrySuppliesNew_),
              child: Text(l10n.suppliesAddItem),
            ),
          ),
        ),
      ];
    }

    final sorted = _sortItems(_applyLocalSearch(state.items));

    if (sorted.isEmpty && state.status == SuppliesStatus.loaded) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.pantrySuppliesFilteredEmpty,
            subtitle: l10n.pantrySuppliesFilteredEmptyBody,
          ),
        ),
      ];
    }

    if (_viewMode == SupplyViewMode.grid) {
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
            delegate: SliverChildBuilderDelegate((_, i) {
              final item = sorted[i];
              return SupplyItemGridCard(
                item: item,
                onTap: () =>
                    context.push(Routes.pantrySuppliesDetail_(id: item.id)),
                onRestock: () => _showRestockDialog(context, item),
                onEdit: () => _openEditScreen(context, item),
                onDelete: () => _confirmDelete(context, item),
              );
            }, childCount: sorted.length),
          ),
        ),
      ];
    }

    if (_viewMode == SupplyViewMode.table) {
      return [
        SliverToBoxAdapter(
          child: SupplyTableView(
            items: sorted,
            visibleColumns: _visibleColumns,
            onTap: (id) => context.push(Routes.pantrySuppliesDetail_(id: id)),
            onRestock: (id) {
              final item = sorted.firstWhere((it) => it.id == id);
              _showRestockDialog(context, item);
            },
            onEdit: (id) {
              final item = sorted.firstWhere((it) => it.id == id);
              _openEditScreen(context, item);
            },
            onDelete: (id) {
              final item = sorted.firstWhere((it) => it.id == id);
              _confirmDelete(context, item);
            },
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        sliver: SliverList.separated(
          itemCount: sorted.length,
          separatorBuilder: (_, i) => i < sorted.length - 1
              ? Divider(height: 1, color: colors.hairlineSoft)
              : const SizedBox.shrink(),
          itemBuilder: (_, i) {
            final item = sorted[i];
            return SupplyItemCard(
              item: item,
              onTap: () =>
                  context.push(Routes.pantrySuppliesDetail_(id: item.id)),
              onRestock: () => _showRestockDialog(context, item),
              onEdit: () => _openEditScreen(context, item),
              onDelete: () => _confirmDelete(context, item),
            );
          },
        ),
      ),
    ];
  }

  // ponytail: backend search via `q`/`name` params is unreliable (returns all
  // items regardless of term on the current backend). Apply a local substring
  // filter on the controller text so the list visibly narrows on every keystroke.
  // Remove when backend filters supply items by `q`.
  List<SupplyItemOut> _applyLocalSearch(List<SupplyItemOut> items) {
    final term = _searchController.text.trim().toLowerCase();
    if (term.isEmpty) return items;
    return items
        .where(
          (i) =>
              i.name.toLowerCase().contains(term) ||
              i.description.toLowerCase().contains(term),
        )
        .toList(growable: false);
  }

  List<SupplyItemOut> _sortItems(List<SupplyItemOut> items) {
    final state = ref.read(suppliesControllerProvider);
    final list = [...items];
    int cmp(SupplyItemOut a, SupplyItemOut b) {
      final dir = state.sortAsc ? 1 : -1;
      switch (state.sortKey) {
        case SuppliesSortKey.name:
          return a.name.compareTo(b.name) * dir;
        case SuppliesSortKey.quantity:
          return (a.quantity - b.quantity).toInt() * dir;
        case SuppliesSortKey.category:
          return (a.category?.name ?? '').compareTo(b.category?.name ?? '') *
              dir;
        case SuppliesSortKey.location:
          return (a.location?.name ?? '').compareTo(b.location?.name ?? '') *
              dir;
        case SuppliesSortKey.expiry:
          return (a.expiryDate ?? '9999').compareTo(b.expiryDate ?? '9999') *
              dir;
        case SuppliesSortKey.price:
          return ((a.price ?? 0) - (b.price ?? 0)).toInt() * dir;
      }
    }

    list.sort(cmp);
    return list;
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final currentState = ref.read(suppliesControllerProvider);
    final ctrl = ref.read(suppliesControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SuppliesFilterSheet(
        initialQuery: currentState.query,
        onApply:
            ({
              required String? categoryId,
              required String? locationId,
              required bool lowStock,
            }) async {
              await ctrl.applyFilters(
                categoryId: categoryId,
                locationId: locationId,
                lowStock: lowStock,
              );
            },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final currentState = ref.read(suppliesControllerProvider);
    final picked =
        await showModalBottomSheet<({SuppliesSortKey key, bool asc})>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          builder: (_) => SuppliesSortSheet(
            currentKey: currentState.sortKey,
            currentAsc: currentState.sortAsc,
          ),
        );
    if (picked != null) {
      ref
          .read(suppliesControllerProvider.notifier)
          .applySort(picked.key, picked.asc);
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
      builder: (_) => SuppliesColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          setState(() {
            _visibleColumns = columns;
          });
          ref
              .read(serverPreferencesStoreProvider)
              .setString(
                Env.keySuppliesVisibleColumns,
                columns.map((c) => c.name).join(','),
              );
        },
      ),
    );
  }

  Future<void> _showRestockDialog(
    BuildContext context,
    SupplyItemOut item,
  ) async {
    final qty = await SupplyRestockDialog.show(context, itemName: item.name);
    if (qty == null || !context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ctrl = ref.read(suppliesControllerProvider.notifier);
    final ok = await ctrl.restockItem(item.id, qty);
    if (!context.mounted) return;
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.pantrySuppliesRestockSuccess
                : l10n.pantrySuppliesRestockError,
          ),
        ),
      );
    if (ok) ctrl.clearCreateFeedback();
  }

  void _openEditScreen(BuildContext context, SupplyItemOut item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SupplyItemCreateScreen(initial: item),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, SupplyItemOut item) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pantrySuppliesDeleteItemTitle),
        content: Text(l10n.pantrySuppliesDeleteItemDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).extension<HoomiColors>()!.danger,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.pantrySuppliesDeleteItemMenu),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final ctrl = ref.read(suppliesControllerProvider.notifier);
    final ok = await ctrl.deleteItem(item.id);
    if (!context.mounted) return;
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.pantrySuppliesDeleteSuccess
                : l10n.pantrySuppliesCreateError,
          ),
        ),
      );
    if (ok) ctrl.clearCreateFeedback();
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.viewMode, required this.onChanged});

  final SupplyViewMode viewMode;
  final ValueChanged<SupplyViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<SupplyViewMode>(
      segments: const [
        ButtonSegment(
          value: SupplyViewMode.list,
          icon: Icon(Icons.format_list_bulleted),
        ),
        ButtonSegment(
          value: SupplyViewMode.grid,
          icon: Icon(Icons.grid_view_outlined),
        ),
        ButtonSegment(
          value: SupplyViewMode.table,
          icon: Icon(Icons.table_chart_outlined),
        ),
      ],
      selected: {viewMode},
      onSelectionChanged: (s) => onChanged(s.first),
      showSelectedIcon: false,
      style: const ButtonStyle(visualDensity: VisualDensity.compact),
    );
  }
}
