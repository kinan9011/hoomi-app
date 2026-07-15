import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import 'widgets/supplies_filter_sheet.dart';
import 'widgets/supplies_stats_strip.dart';
import 'widgets/supply_item_card.dart';
import 'widgets/supply_restock_dialog.dart';

class SuppliesListScreen extends ConsumerStatefulWidget {
  const SuppliesListScreen({super.key});

  @override
  ConsumerState<SuppliesListScreen> createState() => _SuppliesListScreenState();
}

class _SuppliesListScreenState extends ConsumerState<SuppliesListScreen> {
  late final TextEditingController _searchController;
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      ref.read(suppliesControllerProvider.notifier).setClientSearch(
            value.trim().isEmpty ? null : value.trim(),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(suppliesControllerProvider);
    final controller = ref.read(suppliesControllerProvider.notifier);

    if (state.status == SuppliesStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.pantrySuppliesLoading,
          semanticsLabel: l10n.pantrySuppliesLoading,
        ),
        floatingActionButton: _fab(context, l10n),
      );
    }

    if (state.status == SuppliesStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.pantrySuppliesError,
          retryLabel: l10n.commonRetry,
          onRetry: controller.retry,
        ),
        floatingActionButton: _fab(context, l10n),
      );
    }

    // Client-side search filter (backend doesn't accept ?name=).
    final search = state.query.search;
    final sorted = state.sortedItems;
    final displayItems = search == null || search.isEmpty
        ? sorted
        : sorted.where((i) {
            final q = search.toLowerCase();
            return i.name.toLowerCase().contains(q) ||
                i.description.toLowerCase().contains(q) ||
                (i.category?.name.toLowerCase().contains(q) ?? false) ||
                (i.location?.name.toLowerCase().contains(q) ?? false);
          }).toList();

    final activeFilterCount = [
      state.query.categoryId != null,
      state.query.locationId != null,
      state.query.lowStock == true,
    ].where((v) => v).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.pantrySuppliesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.category_outlined),
            tooltip: l10n.pantrySuppliesCategoriesAction,
            onPressed: () => context.push(Routes.pantrySuppliesCategories_),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.tune_outlined),
                tooltip: l10n.pantrySuppliesFilterTooltip,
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
        ],
      ),
      floatingActionButton: _fab(context, l10n),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.sm,
              HoomiSpacing.md,
              0,
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: l10n.pantrySuppliesSearchHint,
                prefixIcon: const Icon(Icons.search_outlined),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          controller.setClientSearch(null);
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
                _onSearchChanged(v);
                setState(() {});
              },
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          const SuppliesStatsStrip(),
          const SizedBox(height: HoomiSpacing.sm),
          Expanded(
            child: _buildBody(
              context: context,
              l10n: l10n,
              colors: colors,
              state: state,
              controller: controller,
              displayItems: displayItems,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required AppLocalizations l10n,
    required HoomiColors colors,
    required SuppliesState state,
    required SuppliesController controller,
    required List<SupplyItemOut> displayItems,
  }) {
    if (state.status == SuppliesStatus.empty) {
      return EmptyStateView(
        icon: Icons.inventory_2_outlined,
        title: l10n.pantrySuppliesEmpty,
        subtitle: l10n.pantrySuppliesEmptyBody,
        action: FilledButton(
          onPressed: () => context.push(Routes.pantrySuppliesNew_),
          child: Text(l10n.suppliesAddItem),
        ),
      );
    }

    if (displayItems.isEmpty && state.status == SuppliesStatus.loaded) {
      return EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.pantrySuppliesFilteredEmpty,
        subtitle: l10n.pantrySuppliesFilteredEmptyBody,
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: displayItems.length + 1,
        itemBuilder: (_, i) {
          if (i == displayItems.length) {
            return ItemsPaginationFooter(
              hasMore: state.hasMore,
              isLoadingMore: state.isLoadingMore,
              appendError: state.appendError,
              onLoadMore: controller.loadMore,
              onRetryLoadMore: controller.loadMore,
            );
          }
          final item = displayItems[i];
          return SupplyItemCard(
            item: item,
            onTap: () => context.push(Routes.pantrySuppliesDetail_(id: item.id)),
            onRestock: () => _showRestockDialog(context, item),
            onEdit: () => _openEditScreen(context, item),
            onDelete: () => _confirmDelete(context, item),
          );
        },
        separatorBuilder: (_, i) {
          if (i < displayItems.length - 1) {
            return Divider(height: 1, color: colors.hairlineSoft);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  FloatingActionButton _fab(BuildContext context, AppLocalizations l10n) {
    return FloatingActionButton(
      tooltip: l10n.addSupplyItemTooltip,
      onPressed: () => context.push(Routes.pantrySuppliesNew_),
      child: const Icon(Icons.add),
    );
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
        initialSortKey: currentState.sortKey,
        initialSortAsc: currentState.sortAsc,
        onApply: ({
          required String? categoryId,
          required String? locationId,
          required bool lowStock,
          required SuppliesSortKey sortKey,
          required bool sortAsc,
        }) async {
          ctrl.applySort(sortKey, sortAsc);
          await ctrl.applyFilters(
            categoryId: categoryId,
            locationId: locationId,
            lowStock: lowStock,
          );
        },
      ),
    );
  }

  Future<void> _showRestockDialog(
      BuildContext context, SupplyItemOut item) async {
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
    // Reuses the create form in edit mode. Bypasses router to carry the
    // SupplyItemOut initial state without adding a manifest route.
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SupplyItemCreateScreen(initial: item),
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, SupplyItemOut item) async {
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
              backgroundColor:
                  Theme.of(ctx).extension<HoomiColors>()!.danger,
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