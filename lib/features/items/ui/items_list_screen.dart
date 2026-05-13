import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/active_filter_chips.dart';
import 'widgets/bulk_action_sheet.dart';
import 'widgets/bulk_selection_bar.dart';
import 'widgets/items_filter_sheet.dart';
import 'widgets/items_inline_error.dart';
import 'widgets/items_pagination_footer.dart';
import 'widgets/items_results_grid.dart';
import 'widgets/items_search_field.dart';

class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  late final TextEditingController _searchController;
  String? _lastHandledStaleFilterKey;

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
    final state = ref.watch(itemsControllerProvider);
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    _handleStaleFilters(context, l10n, taxonomyState, state.query);

    if (_searchController.text != state.query.search) {
      _searchController.value = TextEditingValue(
        text: state.query.search,
        selection: TextSelection.collapsed(offset: state.query.search.length),
      );
    }

    if (state.status == ItemsStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.itemsLoading,
          semanticsLabel: l10n.itemsLoading,
        ),
      );
    }

    if (state.status == ItemsStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.itemsError,
          retryLabel: l10n.itemsRetry,
          onRetry: controller.retry,
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          semanticsLabel: l10n.itemsRefreshing,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  HoomiSpacing.lg,
                  horizontalPadding,
                  HoomiSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.isSelectionMode)
                          BulkSelectionBar(
                            selectedCount: state.selectedItemIds.length,
                            onClearSelection: controller.clearSelection,
                            onChooseAction: () => _showBulkActionSheet(context),
                          )
                        else
                          _ItemsHeader(
                            title: l10n.itemsInventoryTitle,
                            resultCountLabel: l10n.itemsShownCount(
                              state.shownCount,
                              state.total,
                            ),
                          ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemsSearchField(
                          controller: _searchController,
                          hintText: l10n.itemsSearchHint,
                          filterTooltip: l10n.itemsFilterTooltip,
                          sortTooltip: l10n.itemsSortTooltip,
                          onChanged: controller.updateSearch,
                          onFilterTap: () => _showFilterSheet(context),
                          onSortSelected: controller.applySort,
                          selectedSort: state.query.sort,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        ActiveFilterChips(
                          query: state.query,
                          onRemoveLocation: (value) {
                            controller.applyFilters(
                              locationIds: state.query.locationIds
                                  .where((item) => item != value)
                                  .toList(growable: false),
                            );
                          },
                          onRemoveTag: (value) {
                            controller.applyFilters(
                              tagIds: state.query.tagIds
                                  .where((item) => item != value)
                                  .toList(growable: false),
                            );
                          },
                          onClearAll: controller.clearFilters,
                        ),
                        if (state.error != null && state.items.isNotEmpty) ...[
                          const SizedBox(height: HoomiSpacing.md),
                          ItemsInlineError(
                            message: l10n.itemsQueryError,
                            retryLabel: l10n.itemsRetry,
                            onRetry: controller.retry,
                          ),
                        ],
                        const SizedBox(height: HoomiSpacing.md),
                        if (state.status == ItemsStatus.empty)
                          EmptyStateView(
                            icon: Icons.inventory_2_outlined,
                            title: state.hasActiveQuery
                                ? l10n.itemsNoResultsTitle
                                : l10n.itemsEmptyTitle,
                            subtitle: state.hasActiveQuery
                                ? l10n.itemsNoResultsBody
                                : l10n.itemsEmptyBody,
                          )
                        else
                          ItemsResultsGrid(
                            items: state.items,
                            selectedItemIds: state.selectedItemIds,
                            isSelectionMode: state.isSelectionMode,
                            onLongPressItem: controller.enterSelection,
                            onTapSelectedItem: controller.toggleSelection,
                            onOpenItem: (itemId) =>
                                context.go(AppRoutes.itemDetail(itemId)),
                          ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemsPaginationFooter(
                          hasMore: state.hasMore,
                          isLoadingMore: state.isLoadingMore,
                          appendError: state.appendError,
                          onLoadMore: controller.loadMore,
                          onRetryLoadMore: controller.retryLoadMore,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _handleStaleFilters(
    BuildContext context,
    AppLocalizations l10n,
    TaxonomyState taxonomyState,
    ItemsQuery query,
  ) {
    final staleIds = taxonomyState.lastStaleIds;
    final hasRelevantStaleIds =
        staleIds.locationIds.any(query.locationIds.contains) ||
        staleIds.tagIds.any(query.tagIds.contains);

    if (taxonomyState.mutationNote?.type !=
            TaxonomyMutationNoteType.staleFiltersPruned ||
        !hasRelevantStaleIds) {
      return;
    }

    final staleKey = [
      ...staleIds.locationIds,
      '|',
      ...staleIds.tagIds,
    ].join(',');
    if (_lastHandledStaleFilterKey == staleKey) {
      return;
    }
    _lastHandledStaleFilterKey = staleKey;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) {
        return;
      }

      final controller = ref.read(itemsControllerProvider.notifier);
      final taxonomyController = ref.read(taxonomyControllerProvider.notifier);
      final messenger = ScaffoldMessenger.of(context);

      await controller.applyFilters(
        locationIds: query.locationIds
            .where((id) => !staleIds.locationIds.contains(id))
            .toList(growable: false),
        tagIds: query.tagIds
            .where((id) => !staleIds.tagIds.contains(id))
            .toList(growable: false),
      );

      if (!mounted) {
        return;
      }

      messenger.showSnackBar(
        SnackBar(content: Text(l10n.itemsTaxonomyFiltersUpdated)),
      );
      taxonomyController.clearMutationNote();
    });
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(itemsControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) {
        return ItemsFilterSheet(
          initialQuery: state.query,
          onApply:
              ({
                required List<String> locationIds,
                required List<String> tagIds,
                required bool includeArchived,
                required PhotoFilter photoFilter,
                required int pageSize,
              }) async {
                await controller.applyFilters(
                  locationIds: locationIds,
                  tagIds: tagIds,
                  includeArchived: includeArchived,
                  photoFilter: photoFilter,
                  pageSize: pageSize,
                );
              },
        );
      },
    );
  }

  Future<void> _showBulkActionSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const BulkActionSheet(),
    );
  }
}

class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({required this.title, required this.resultCountLabel});

  final String title;
  final String resultCountLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          resultCountLabel,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
