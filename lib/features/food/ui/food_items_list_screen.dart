import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../data/food_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_filter_sheet.dart';
import 'widgets/food_item_card.dart';

class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});

  @override
  ConsumerState<FoodItemsListScreen> createState() =>
      _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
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
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);

    // State guard 1: initial loading with no cached items
    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.foodItemsLoading,
          semanticsLabel: l10n.foodItemsLoading,
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(AppRoutes.pantryFoodNew),
          child: const Icon(Icons.add),
        ),
      );
    }

    // State guard 2: total failure with no cached items
    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.foodItemsError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(AppRoutes.pantryFoodNew),
          child: const Icon(Icons.add),
        ),
      );
    }

    // Local search filter (FoodItemQuery has no search field — local only)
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
      state.query.expired == true,
      state.query.expiringSoon == true,
      state.query.lowStock == true,
    ].where((v) => v).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodItemsTitle),
        actions: [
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
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.addFoodItemTooltip,
        onPressed: () => context.push(AppRoutes.pantryFoodNew),
        child: const Icon(Icons.add),
      ),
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
                hintText: l10n.foodItemsSearchHint,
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
    required FoodState state,
    required FoodController controller,
    required List<FoodItemOut> displayItems,
  }) {
    // Empty pantry (no items at all)
    if (state.status == FoodStatus.empty) {
      return EmptyStateView(
        icon: Icons.set_meal_outlined,
        title: l10n.foodItemsEmpty,
        subtitle: l10n.foodItemsEmptyBody,
        action: FilledButton(
          onPressed: () => context.push(AppRoutes.pantryFoodNew),
          child: Text(l10n.foodAddItem),
        ),
      );
    }

    // Filter produced no results (items exist but search/filter matches nothing)
    if (displayItems.isEmpty && state.status == FoodStatus.loaded) {
      return EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.foodItemsFilteredEmpty,
        subtitle: l10n.foodItemsFilteredEmptyBody,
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
          return FoodItemCard(
            item: displayItems[i],
            onTap: () =>
                context.push(AppRoutes.pantryFoodDetail(displayItems[i].id)),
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
}
