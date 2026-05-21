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
import 'widgets/supplies_filter_sheet.dart';
import 'widgets/supplies_stats_strip.dart';
import 'widgets/supply_item_card.dart';

class SuppliesListScreen extends ConsumerStatefulWidget {
  const SuppliesListScreen({super.key});

  @override
  ConsumerState<SuppliesListScreen> createState() => _SuppliesListScreenState();
}

class _SuppliesListScreenState extends ConsumerState<SuppliesListScreen> {
  late final TextEditingController _searchController;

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
    final state = ref.watch(suppliesControllerProvider);
    final controller = ref.read(suppliesControllerProvider.notifier);

    // State guard 1: initial loading with no cached items
    if (state.status == SuppliesStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.pantrySuppliesLoading,
          semanticsLabel: l10n.pantrySuppliesLoading,
        ),
        floatingActionButton: _fab(context, l10n),
      );
    }

    // State guard 2: total failure with no cached items
    if (state.status == SuppliesStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.pantrySuppliesError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
        floatingActionButton: _fab(context, l10n),
      );
    }

    // Local search filter
    final displayItems = _searchController.text.isEmpty
        ? state.items
        : state.items
            .where(
              (i) => i.name.toLowerCase().contains(
                    _searchController.text.toLowerCase(),
                  ),
            )
            .toList();

    // Count active filters for badge
    final activeFilterCount = [
      state.query.categoryId != null,
      state.query.locationId != null,
    ].where((v) => v).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.pantrySuppliesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.category_outlined),
            tooltip: l10n.pantrySuppliesCategoriesAction,
            onPressed: () =>
                context.push(AppRoutes.pantrySuppliesCategories),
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
          // Search field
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
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          const SuppliesStatsStrip(),
          const SizedBox(height: HoomiSpacing.sm),

          // Items list body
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
    // Truly empty (no items at all)
    if (state.status == SuppliesStatus.empty) {
      return EmptyStateView(
        icon: Icons.inventory_2_outlined,
        title: l10n.pantrySuppliesEmpty,
        subtitle: l10n.pantrySuppliesEmptyBody,
        action: FilledButton(
          onPressed: () => context.push(AppRoutes.pantrySuppliesNew),
          child: Text(l10n.suppliesAddItem),
        ),
      );
    }

    // Filter produced no results
    if (displayItems.isEmpty && state.status == SuppliesStatus.loaded) {
      return EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.pantrySuppliesFilteredEmpty,
        subtitle: l10n.pantrySuppliesFilteredEmptyBody,
      );
    }

    // Main paginated list with pull-to-refresh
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
          return SupplyItemCard(
            item: displayItems[i],
            onTap: () => context.push(
              AppRoutes.pantrySuppliesDetail(displayItems[i].id),
            ),
            onRestock: () =>
                _showRestockSheet(context, displayItems[i].id),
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
      onPressed: () => context.push(AppRoutes.pantrySuppliesNew),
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
        onApply: ({
          required String? categoryId,
          required String? locationId,
        }) async {
          await ctrl.applyFilters(
            categoryId: categoryId,
            locationId: locationId,
          );
        },
      ),
    );
  }

  void _showRestockSheet(BuildContext context, String itemId) {
    context.push(AppRoutes.pantrySuppliesDetail(itemId));
  }
}
