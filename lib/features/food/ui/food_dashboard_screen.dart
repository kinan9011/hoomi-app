import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_controller.dart';
import '../data/food_stats_provider.dart';
import '../data/food_warnings_refresh_provider.dart';
import '../models/food_models.dart';
import 'widgets/food_expiry_alert_row.dart';
import 'widgets/food_expiry_stats_chip.dart';
import 'widgets/food_list_enums.dart';
import 'widgets/food_stats_grid.dart';
import 'widgets/food_warning_banner.dart';

class FoodDashboardScreen extends ConsumerStatefulWidget {
  const FoodDashboardScreen({super.key, this.showAppBar = false});

  /// Keeps the screen reusable inside both a shell route and a standalone page.
  final bool showAppBar;

  @override
  ConsumerState<FoodDashboardScreen> createState() =>
      _FoodDashboardScreenState();
}

class _FoodDashboardScreenState extends ConsumerState<FoodDashboardScreen> {
  static const double _maxContentWidth = 1440;

  final TextEditingController _searchController = TextEditingController();

  FoodViewMode _viewMode = FoodViewMode.list;
  FoodSortKey _sortKey = FoodSortKey.name;
  _InventoryStatusFilter _statusFilter = _InventoryStatusFilter.all;
  String? _selectedCategory;
  String? _selectedLocation;
  bool _sortAscending = true;
  bool _filtersExpanded = false;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    final statsAsync = ref.watch(foodStatsProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final appBar = widget.showAppBar
        ? AppBar(
            title: Text(l10n.foodDashboardTitle),
            leading: IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: _handleBack,
              icon: const Icon(Icons.arrow_back),
            ),
            actions: [
              IconButton(
                tooltip: l10n.foodRefreshTooltip,
                onPressed: state.status == FoodStatus.loading
                    ? null
                    : controller.refresh,
                icon: const Icon(Icons.refresh),
              ),
              const SizedBox(width: HoomiSpacing.xs),
            ],
          )
        : null;

    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        appBar: appBar,
        body: SafeArea(
          child: LoadingView(
            message: l10n.foodDashboardLoading,
            semanticsLabel: l10n.foodDashboardLoading,
          ),
        ),
      );
    }

    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        appBar: appBar,
        body: SafeArea(
          child: ErrorView(
            message: l10n.foodDashboardError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    if (state.status == FoodStatus.empty) {
      return Scaffold(
        appBar: appBar,
        body: SafeArea(
          child: EmptyStateView(
            icon: Icons.set_meal_outlined,
            title: l10n.foodDashboardEmpty,
            subtitle: l10n.foodDashboardEmptyBody,
            action: FilledButton.icon(
              onPressed: _openNewFoodItem,
              icon: const Icon(Icons.add),
              label: Text(l10n.foodDashboardEmptyCta),
            ),
          ),
        ),
      );
    }

    final expiryItems =
        state.items
            .where((item) => item.expiryDate != null)
            .toList(growable: false)
          ..sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));
    final topExpiryItems = expiryItems.take(5).toList(growable: false);
    final warnings = state.items
        .expand((item) => item.warnings)
        .toSet()
        .toList(growable: false);
    final categories = _distinctSorted(
      state.items.map((item) => item.category?.name),
    );
    final locations = _distinctSorted(
      state.items.map((item) => item.location?.name),
    );
    final effectiveCategory = categories.contains(_selectedCategory)
        ? _selectedCategory
        : null;
    final effectiveLocation = locations.contains(_selectedLocation)
        ? _selectedLocation
        : null;
    final visibleItems = _filterAndSort(
      state.items,
      selectedCategory: effectiveCategory,
      selectedLocation: effectiveLocation,
    );
    final activeFilterCount = _calculateActiveFilterCount(
      selectedCategory: effectiveCategory,
      selectedLocation: effectiveLocation,
    );
    final totalCount = state.total < state.items.length
        ? state.items.length
        : state.total;

    return LayoutBuilder(
      builder: (context, rootConstraints) {
        final breakpoint = rootConstraints.breakpoint;
        final isCompact = breakpoint == LayoutBreakpoint.compact;
        final horizontalPadding = switch (breakpoint) {
          LayoutBreakpoint.compact => HoomiSpacing.md,
          LayoutBreakpoint.medium => HoomiSpacing.lg,
          LayoutBreakpoint.expanded => HoomiSpacing.xl,
        };

        return Scaffold(
          appBar: appBar,
          floatingActionButton: isCompact
              ? FloatingActionButton(
                  heroTag: null,
                  tooltip: l10n.addFoodItemTooltip,
                  onPressed: _openNewFoodItem,
                  child: const Icon(Icons.add),
                )
              : null,
          body: SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: RefreshIndicator(
                  semanticsLabel: l10n.foodDashboardRefreshing,
                  onRefresh: controller.refresh,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          HoomiSpacing.md,
                          horizontalPadding,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (state.status == FoodStatus.failure) ...[
                                _CachedDataErrorBanner(
                                  message: l10n.foodDashboardError,
                                  retryLabel: l10n.retry,
                                  onRetry: controller.retry,
                                ),
                                SizedBox(height: density.gap),
                              ],
                              _DashboardHero(
                                compact: isCompact,
                                onAdd: _openNewFoodItem,
                                onRefresh: controller.refresh,
                              ),
                              SizedBox(height: density.gap),
                              _ResponsiveOverview(
                                breakpoint: breakpoint,
                                colors: colors,
                                statsAsync: statsAsync,
                              ),
                              SizedBox(height: density.gap),
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: const FoodExpiryStatsChip(),
                              ),
                              SizedBox(height: density.gap),
                              _ExpirySection(
                                breakpoint: breakpoint,
                                items: topExpiryItems,
                                onOpenItem: _openFoodItem,
                              ),
                              if (warnings.isNotEmpty) ...[
                                SizedBox(height: density.gap),
                                FoodWarningBanner(
                                  warnings: warnings,
                                  onRefresh: _refreshWarnings,
                                ),
                              ],
                              SizedBox(height: density.gap),
                              _InventoryControls(
                                compact: isCompact,
                                filtersExpanded: _filtersExpanded,
                                searchController: _searchController,
                                searchQuery: _searchQuery,
                                categories: categories,
                                locations: locations,
                                selectedCategory: effectiveCategory,
                                selectedLocation: effectiveLocation,
                                statusFilter: _statusFilter,
                                sortKey: _sortKey,
                                sortAscending: _sortAscending,
                                viewMode: _viewMode,
                                shownCount: visibleItems.length,
                                totalCount: totalCount,
                                activeFilterCount: activeFilterCount,
                                onSearchChanged: (value) {
                                  setState(() => _searchQuery = value.trim());
                                },
                                onClearSearch: _clearSearch,
                                onToggleFilters: () {
                                  setState(() {
                                    _filtersExpanded = !_filtersExpanded;
                                  });
                                },
                                onCategoryChanged: (value) {
                                  setState(() => _selectedCategory = value);
                                },
                                onLocationChanged: (value) {
                                  setState(() => _selectedLocation = value);
                                },
                                onStatusChanged: (value) {
                                  setState(() => _statusFilter = value);
                                },
                                onSortChanged: (value) {
                                  setState(() => _sortKey = value);
                                },
                                onToggleSortDirection: () {
                                  setState(() {
                                    _sortAscending = !_sortAscending;
                                  });
                                },
                                onViewModeChanged: (value) {
                                  setState(() => _viewMode = value);
                                },
                                onClearFilters: _clearFilters,
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                            ],
                          ),
                        ),
                      ),
                      if (visibleItems.isEmpty)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            HoomiSpacing.lg,
                            horizontalPadding,
                            HoomiSpacing.xl2 * 2,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: _FilteredEmptyState(onClear: _clearFilters),
                          ),
                        )
                      else
                        ..._buildInventorySlivers(
                          items: visibleItems,
                          horizontalPadding: horizontalPadding,
                          compact: isCompact,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  int _calculateActiveFilterCount({
    required String? selectedCategory,
    required String? selectedLocation,
  }) {
    var count = 0;
    if (_searchQuery.isNotEmpty) count++;
    if (selectedCategory != null) count++;
    if (selectedLocation != null) count++;
    if (_statusFilter != _InventoryStatusFilter.all) count++;
    return count;
  }

  List<Widget> _buildInventorySlivers({
    required List<FoodItemOut> items,
    required double horizontalPadding,
    required bool compact,
  }) {
    switch (_viewMode) {
      case FoodViewMode.list:
        return [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              0,
              horizontalPadding,
              HoomiSpacing.xl2 * 2,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                if (index.isOdd) {
                  return const SizedBox(height: HoomiSpacing.sm);
                }
                final itemIndex = index ~/ 2;
                return _AppearTransition(
                  index: itemIndex,
                  child: _InventoryListCard(
                    item: items[itemIndex],
                    onTap: () => _openFoodItem(items[itemIndex].id),
                  ),
                );
              }, childCount: items.isEmpty ? 0 : items.length * 2 - 1),
            ),
          ),
        ];
      case FoodViewMode.grid:
        return [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              0,
              horizontalPadding,
              HoomiSpacing.xl2 * 2,
            ),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: compact ? 320 : 360,
                mainAxisSpacing: HoomiSpacing.md,
                crossAxisSpacing: HoomiSpacing.md,
                childAspectRatio: compact ? 0.98 : 1.16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _AppearTransition(
                  index: index,
                  child: _InventoryGridCard(
                    item: items[index],
                    onTap: () => _openFoodItem(items[index].id),
                  ),
                ),
                childCount: items.length,
              ),
            ),
          ),
        ];
      case FoodViewMode.table:
        return [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              0,
              horizontalPadding,
              HoomiSpacing.xl2 * 2,
            ),
            sliver: SliverToBoxAdapter(
              child: _InventoryTable(items: items, onOpenItem: _openFoodItem),
            ),
          ),
        ];
    }
  }

  List<FoodItemOut> _filterAndSort(
    List<FoodItemOut> source, {
    required String? selectedCategory,
    required String? selectedLocation,
  }) {
    final normalizedQuery = _searchQuery.toLowerCase();
    final filtered = source
        .where((item) {
          final searchableText = [
            item.name,
            item.category?.name ?? '',
            item.location?.name ?? '',
            item.unit.name,
          ].join(' ').toLowerCase();

          if (normalizedQuery.isNotEmpty &&
              !searchableText.contains(normalizedQuery)) {
            return false;
          }
          if (selectedCategory != null &&
              item.category?.name != selectedCategory) {
            return false;
          }
          if (selectedLocation != null &&
              item.location?.name != selectedLocation) {
            return false;
          }
          return _matchesStatus(item);
        })
        .toList(growable: false);

    final sorted = filtered.toList(growable: true)
      ..sort((a, b) {
        final result = switch (_sortKey) {
          FoodSortKey.name => _compareText(a.name, b.name),
          FoodSortKey.category => _compareText(
            a.category?.name,
            b.category?.name,
          ),
          FoodSortKey.quantity => a.quantity.compareTo(b.quantity),
          FoodSortKey.price => _compareNullableNum(a.price, b.price),
          FoodSortKey.expiry => _compareNullableDate(
            a.expiryDate,
            b.expiryDate,
          ),
          FoodSortKey.location => _compareText(
            a.location?.name,
            b.location?.name,
          ),
        };
        return _sortAscending ? result : -result;
      });
    return sorted;
  }

  bool _matchesStatus(FoodItemOut item) {
    if (_statusFilter == _InventoryStatusFilter.all) return true;

    final expiryDate = item.expiryDate;
    if (expiryDate == null) {
      return _statusFilter == _InventoryStatusFilter.fresh;
    }

    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final days = expiry.difference(today).inDays;

    return switch (_statusFilter) {
      _InventoryStatusFilter.all => true,
      _InventoryStatusFilter.fresh => days > 7,
      _InventoryStatusFilter.expiring => days >= 0 && days <= 7,
      _InventoryStatusFilter.expired => days < 0,
    };
  }

  int _compareText(String? a, String? b) {
    final left = a?.toLowerCase() ?? '';
    final right = b?.toLowerCase() ?? '';
    return left.compareTo(right);
  }

  int _compareNullableNum(num? a, num? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  int _compareNullableDate(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  List<String> _distinctSorted(Iterable<String?> values) {
    final result = values
        .whereType<String>()
        .where((value) => value.trim().isNotEmpty)
        .toSet()
        .toList(growable: false);
    result.sort(_compareText);
    return result;
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
      return;
    }
    context.go(Routes.dashboard_);
  }

  void _openNewFoodItem() {
    context.push(Routes.pantryFoodNew_);
  }

  void _openFoodItem(String id) {
    context.push(Routes.pantryFoodDetail_(id: id));
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedCategory = null;
      _selectedLocation = null;
      _statusFilter = _InventoryStatusFilter.all;
    });
  }

  Future<void> _refreshWarnings() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(foodControllerProvider.notifier);

    ref.invalidate(foodWarningsRefreshProvider);
    try {
      await ref.read(foodWarningsRefreshProvider.future);
      await controller.refresh();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.foodWarningsRefreshError)));
    }
  }
}

class _DashboardHero extends StatelessWidget {
  const _DashboardHero({
    required this.compact,
    required this.onAdd,
    required this.onRefresh,
  });

  final bool compact;
  final VoidCallback onAdd;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Semantics(
      container: true,
      header: true,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: compact ? HoomiSpacing.md : HoomiSpacing.xl,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.foodDashboardTitle,
                    style:
                        (compact
                                ? theme.textTheme.headlineLarge
                                : theme.textTheme.displaySmall)
                            ?.copyWith(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.8,
                            ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.foodDashboardSubtitle,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (!compact) ...[
              const SizedBox(width: HoomiSpacing.lg),
              IconButton.filledTonal(
                tooltip: l10n.foodRefreshTooltip,
                onPressed: onRefresh,
                icon: const Icon(Icons.refresh),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              // Flexible so the button shrinks (label ellipsizes) instead of
              // forcing the Row wider than available space: at 600w/ar@2x
              // the localized label alone overflowed the hero row by ~18px.
              Flexible(
                child: FilledButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add),
                  label: Text(
                    l10n.addFoodItemTooltip,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResponsiveOverview extends StatelessWidget {
  const _ResponsiveOverview({
    required this.breakpoint,
    required this.colors,
    required this.statsAsync,
  });

  final LayoutBreakpoint breakpoint;
  final HoomiColors colors;
  final AsyncValue<FoodStats> statsAsync;

  @override
  Widget build(BuildContext context) {
    final quickActions = _DashboardSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.of(context)!.quickActionsTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.md),
          _QuickActionsGrid(breakpoint: breakpoint, colors: colors),
        ],
      ),
    );

    if (breakpoint != LayoutBreakpoint.expanded) {
      return Column(
        children: [
          quickActions,
          const SizedBox(height: HoomiSpacing.md),
          Semantics(
            container: true,
            child: FoodStatsGrid(statsAsync: statsAsync),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: quickActions),
        const SizedBox(width: HoomiSpacing.lg),
        Expanded(
          flex: 2,
          child: Semantics(
            container: true,
            child: FoodStatsGrid(statsAsync: statsAsync),
          ),
        ),
      ],
    );
  }
}

class _ExpirySection extends StatelessWidget {
  const _ExpirySection({
    required this.breakpoint,
    required this.items,
    required this.onOpenItem,
  });

  final LayoutBreakpoint breakpoint;
  final List<FoodItemOut> items;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _DashboardSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            label: l10n.foodExpiringSoon,
            actionLabel: l10n.foodSeeAll,
            onAction: () => context.push(Routes.pantryFood_),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (items.isEmpty)
            _InlineEmptyState(
              icon: Icons.event_available_outlined,
              message: l10n.foodNoExpiryItems,
            )
          else if (breakpoint == LayoutBreakpoint.compact)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var index = 0; index < items.length; index++) ...[
                    if (index > 0) const SizedBox(width: HoomiSpacing.sm),
                    SizedBox(
                      width: 288,
                      child: FoodExpiryAlertRow(
                        item: items[index],
                        onTap: () => onOpenItem(items[index].id),
                      ),
                    ),
                  ],
                ],
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = breakpoint == LayoutBreakpoint.expanded ? 3 : 2;
                final totalSpacing = HoomiSpacing.md * (columns - 1);
                final itemWidth =
                    (constraints.maxWidth - totalSpacing) / columns;

                return Wrap(
                  spacing: HoomiSpacing.md,
                  runSpacing: HoomiSpacing.md,
                  children: [
                    for (final item in items)
                      SizedBox(
                        width: itemWidth,
                        child: FoodExpiryAlertRow(
                          item: item,
                          onTap: () => onOpenItem(item.id),
                        ),
                      ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}

class _InventoryControls extends StatelessWidget {
  const _InventoryControls({
    required this.compact,
    required this.filtersExpanded,
    required this.searchController,
    required this.searchQuery,
    required this.categories,
    required this.locations,
    required this.selectedCategory,
    required this.selectedLocation,
    required this.statusFilter,
    required this.sortKey,
    required this.sortAscending,
    required this.viewMode,
    required this.shownCount,
    required this.totalCount,
    required this.activeFilterCount,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onToggleFilters,
    required this.onCategoryChanged,
    required this.onLocationChanged,
    required this.onStatusChanged,
    required this.onSortChanged,
    required this.onToggleSortDirection,
    required this.onViewModeChanged,
    required this.onClearFilters,
  });

  final bool compact;
  final bool filtersExpanded;
  final TextEditingController searchController;
  final String searchQuery;
  final List<String> categories;
  final List<String> locations;
  final String? selectedCategory;
  final String? selectedLocation;
  final _InventoryStatusFilter statusFilter;
  final FoodSortKey sortKey;
  final bool sortAscending;
  final FoodViewMode viewMode;
  final int shownCount;
  final int totalCount;
  final int activeFilterCount;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onToggleFilters;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onLocationChanged;
  final ValueChanged<_InventoryStatusFilter> onStatusChanged;
  final ValueChanged<FoodSortKey> onSortChanged;
  final VoidCallback onToggleSortDirection;
  final ValueChanged<FoodViewMode> onViewModeChanged;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final showFilters = !compact || filtersExpanded;

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(compact ? HoomiSpacing.md : HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.foodInventoryTitle,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.foodInventorySubtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: onSearchChanged,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      labelText: l10n.foodItemsSearchLabel,
                      hintText: l10n.foodItemsSearchHint,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: searchQuery.isEmpty
                          ? null
                          : IconButton(
                              tooltip: l10n.foodSearchClearTooltip,
                              onPressed: onClearSearch,
                              icon: const Icon(Icons.close),
                            ),
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                  ),
                ),
                if (compact) ...[
                  const SizedBox(width: HoomiSpacing.sm),
                  SizedBox(
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: onToggleFilters,
                      icon: Icon(
                        filtersExpanded
                            ? Icons.filter_list_off
                            : Icons.filter_list,
                      ),
                      label: activeFilterCount > 0
                          ? Text('$activeFilterCount')
                          : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: showFilters
                  ? Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.md),
                      child: _FilterAndSortControls(
                        compact: compact,
                        categories: categories,
                        locations: locations,
                        selectedCategory: selectedCategory,
                        selectedLocation: selectedLocation,
                        statusFilter: statusFilter,
                        sortKey: sortKey,
                        sortAscending: sortAscending,
                        onCategoryChanged: onCategoryChanged,
                        onLocationChanged: onLocationChanged,
                        onStatusChanged: onStatusChanged,
                        onSortChanged: onSortChanged,
                        onToggleSortDirection: onToggleSortDirection,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.sm,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.foodItemsShowingCount(shownCount, totalCount),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (activeFilterCount > 0) ...[
                      const SizedBox(width: HoomiSpacing.sm),
                      ActionChip(
                        avatar: const Icon(Icons.close, size: 16),
                        label: Text(
                          l10n.foodActiveFiltersCount(activeFilterCount),
                        ),
                        onPressed: onClearFilters,
                      ),
                    ],
                  ],
                ),
                _ViewModeSelector(
                  compact: compact,
                  value: viewMode,
                  onChanged: onViewModeChanged,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterAndSortControls extends StatelessWidget {
  const _FilterAndSortControls({
    required this.compact,
    required this.categories,
    required this.locations,
    required this.selectedCategory,
    required this.selectedLocation,
    required this.statusFilter,
    required this.sortKey,
    required this.sortAscending,
    required this.onCategoryChanged,
    required this.onLocationChanged,
    required this.onStatusChanged,
    required this.onSortChanged,
    required this.onToggleSortDirection,
  });

  final bool compact;
  final List<String> categories;
  final List<String> locations;
  final String? selectedCategory;
  final String? selectedLocation;
  final _InventoryStatusFilter statusFilter;
  final FoodSortKey sortKey;
  final bool sortAscending;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onLocationChanged;
  final ValueChanged<_InventoryStatusFilter> onStatusChanged;
  final ValueChanged<FoodSortKey> onSortChanged;
  final VoidCallback onToggleSortDirection;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final fieldWidth = compact ? double.infinity : 208.0;

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        SizedBox(
          width: fieldWidth,
          child: DropdownButtonFormField<String>(
            value: selectedCategory ?? '',
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.foodFilterCategory,
              prefixIcon: const Icon(Icons.category_outlined),
            ),
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(l10n.foodFilterAllCategories),
              ),
              for (final category in categories)
                DropdownMenuItem(
                  value: category,
                  child: Text(
                    category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) {
              onCategoryChanged(value == null || value.isEmpty ? null : value);
            },
          ),
        ),
        SizedBox(
          width: fieldWidth,
          child: DropdownButtonFormField<String>(
            value: selectedLocation ?? '',
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.foodFilterLocation,
              prefixIcon: const Icon(Icons.place_outlined),
            ),
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(l10n.foodFilterAllLocations),
              ),
              for (final location in locations)
                DropdownMenuItem(
                  value: location,
                  child: Text(
                    location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) {
              onLocationChanged(value == null || value.isEmpty ? null : value);
            },
          ),
        ),
        SizedBox(
          width: fieldWidth,
          child: DropdownButtonFormField<_InventoryStatusFilter>(
            value: statusFilter,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.foodFilterStatus,
              prefixIcon: const Icon(Icons.timelapse_outlined),
            ),
            items: [
              for (final filter in _InventoryStatusFilter.values)
                DropdownMenuItem(
                  value: filter,
                  child: Text(_statusLabel(l10n, filter)),
                ),
            ],
            onChanged: (value) {
              if (value != null) onStatusChanged(value);
            },
          ),
        ),
        SizedBox(
          width: fieldWidth,
          child: DropdownButtonFormField<FoodSortKey>(
            value: sortKey,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.foodSortBy,
              prefixIcon: const Icon(Icons.sort),
            ),
            items: [
              for (final key in FoodSortKey.values)
                DropdownMenuItem(
                  value: key,
                  child: Text(_sortLabel(l10n, key)),
                ),
            ],
            onChanged: (value) {
              if (value != null) onSortChanged(value);
            },
          ),
        ),
        SizedBox(
          width: compact ? double.infinity : null,
          height: 56,
          child: OutlinedButton.icon(
            onPressed: onToggleSortDirection,
            icon: Icon(
              sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
            ),
            label: Text(
              sortAscending ? l10n.foodSortAscending : l10n.foodSortDescending,
            ),
          ),
        ),
      ],
    );
  }
}

class _ViewModeSelector extends StatelessWidget {
  const _ViewModeSelector({
    required this.compact,
    required this.value,
    required this.onChanged,
  });

  final bool compact;
  final FoodViewMode value;
  final ValueChanged<FoodViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SegmentedButton<FoodViewMode>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(
          value: FoodViewMode.list,
          icon: const Icon(Icons.view_agenda_outlined),
          label: compact ? null : Text(l10n.foodViewList),
          tooltip: l10n.foodViewList,
        ),
        ButtonSegment(
          value: FoodViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          label: compact ? null : Text(l10n.foodViewGrid),
          tooltip: l10n.foodViewGrid,
        ),
        ButtonSegment(
          value: FoodViewMode.table,
          icon: const Icon(Icons.table_rows_outlined),
          label: compact ? null : Text(l10n.foodViewTable),
          tooltip: l10n.foodViewTable,
        ),
      ],
      selected: {value},
      onSelectionChanged: (selection) {
        if (selection.isNotEmpty) onChanged(selection.first);
      },
    );
  }
}

class _InventoryListCard extends StatelessWidget {
  const _InventoryListCard({required this.item, required this.onTap});

  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final expiry = _expiryPresentation(context, item.expiryDate);

    return Semantics(
      button: true,
      label: '${item.name}, ${_quantityLabel(l10n, locale, item)}',
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              children: [
                _FoodItemAvatar(item: item, size: 52),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Wrap(
                        spacing: HoomiSpacing.sm,
                        runSpacing: HoomiSpacing.xs,
                        children: [
                          _MetaLabel(
                            icon: Icons.category_outlined,
                            label: item.category?.name ?? l10n.foodNoCategory,
                            color: colors.inkSoft,
                          ),
                          _MetaLabel(
                            icon: Icons.place_outlined,
                            label:
                                item.location?.name ??
                                l10n.foodDetailNoLocation,
                            color: colors.inkSoft,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _quantityLabel(l10n, locale, item),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (expiry != null) ...[
                      const SizedBox(height: HoomiSpacing.xs),
                      _MetaLabel(
                        icon: expiry.icon,
                        label: expiry.label,
                        color: expiry.color,
                      ),
                    ],
                  ],
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Icon(
                  Icons.chevron_right,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InventoryGridCard extends StatelessWidget {
  const _InventoryGridCard({required this.item, required this.onTap});

  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final expiry = _expiryPresentation(context, item.expiryDate);

    return Semantics(
      button: true,
      label: '${item.name}, ${_quantityLabel(l10n, locale, item)}',
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _FoodItemAvatar(item: item, size: 52),
                    const Spacer(),
                    Icon(
                      Icons.open_in_new,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  item.category?.name ?? l10n.foodNoCategory,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
                const Spacer(),
                _MetaLabel(
                  icon: Icons.inventory_2_outlined,
                  label: _quantityLabel(l10n, locale, item),
                  color: colors.ink,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                _MetaLabel(
                  icon: Icons.place_outlined,
                  label: item.location?.name ?? l10n.foodDetailNoLocation,
                  color: colors.inkSoft,
                ),
                if (expiry != null) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  _MetaLabel(
                    icon: expiry.icon,
                    label: expiry.label,
                    color: expiry.color,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InventoryTable extends StatelessWidget {
  const _InventoryTable({required this.items, required this.onOpenItem});

  final List<FoodItemOut> items;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                showCheckboxColumn: false,
                headingRowColor: WidgetStateProperty.resolveWith(
                  (_) => theme.colorScheme.surfaceContainerLow,
                ),
                columns: [
                  DataColumn(label: Text(l10n.name)),
                  DataColumn(label: Text(l10n.category)),
                  DataColumn(label: Text(l10n.quantity)),
                  DataColumn(label: Text(l10n.price)),
                  DataColumn(label: Text(l10n.expiry)),
                  DataColumn(label: Text(l10n.location)),
                ],
                rows: [
                  for (final item in items)
                    DataRow(
                      onSelectChanged: (_) => onOpenItem(item.id),
                      cells: [
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _FoodItemAvatar(item: item, size: 36),
                              const SizedBox(width: HoomiSpacing.sm),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 220,
                                ),
                                child: Text(
                                  item.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        DataCell(
                          Text(item.category?.name ?? l10n.foodNoCategory),
                        ),
                        DataCell(Text(_quantityLabel(l10n, locale, item))),
                        DataCell(
                          Text(
                            item.price == null
                                ? '—'
                                : NumberFormat.simpleCurrency(
                                    locale: locale,
                                  ).format(item.price),
                          ),
                        ),
                        DataCell(_TableExpiryCell(expiryDate: item.expiryDate)),
                        DataCell(
                          Text(
                            item.location?.name ?? l10n.foodDetailNoLocation,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TableExpiryCell extends StatelessWidget {
  const _TableExpiryCell({required this.expiryDate});

  final DateTime? expiryDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final presentation = _expiryPresentation(context, expiryDate);

    if (presentation == null) {
      return Text(l10n.foodNoExpiryDate);
    }

    return _MetaLabel(
      icon: presentation.icon,
      label: presentation.label,
      color: presentation.color,
    );
  }
}

class _FoodItemAvatar extends StatelessWidget {
  const _FoodItemAvatar({required this.item, required this.size});

  final FoodItemOut item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fallback = item.name.trim().isEmpty ? '?' : item.name.trim()[0];

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: item.icon.isNotEmpty
          ? Text(item.icon, style: TextStyle(fontSize: size * 0.48))
          : Text(
              fallback.toUpperCase(),
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
    );
  }
}

class _MetaLabel extends StatelessWidget {
  const _MetaLabel({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _AppearTransition extends StatelessWidget {
  const _AppearTransition({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final staggerIndex = index > 6 ? 6 : index;
    final delay = Duration(milliseconds: 30 * staggerIndex);

    return TweenAnimationBuilder<double>(
      key: ValueKey(index),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Interval(
        delay.inMilliseconds / 400,
        1,
        curve: Curves.easeOutCubic,
      ),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 8 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_outlined,
              size: 48,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.foodItemsFilteredEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.foodItemsFilteredEmptyBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(l10n.foodClearFilters),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({required this.breakpoint, required this.colors});

  final LayoutBreakpoint breakpoint;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = [
      _DashboardAction(
        icon: Icons.qr_code_scanner,
        label: l10n.scan,
        color: colors.primary,
        onTap: () => context.push(Routes.foodBarcodeScan_),
      ),
      _DashboardAction(
        icon: Icons.category_outlined,
        label: l10n.categories,
        color: colors.success,
        onTap: () => context.push(Routes.pantryFoodCategories_),
      ),
      _DashboardAction(
        icon: Icons.place_outlined,
        label: l10n.locations,
        color: colors.warning,
        onTap: () => context.push(Routes.pantryLocations_),
      ),
      _DashboardAction(
        icon: Icons.history,
        label: l10n.auditLog,
        color: colors.info,
        onTap: () => context.push(Routes.pantryFoodAuditGlobal_),
      ),
      _DashboardAction(
        icon: Icons.food_bank_outlined,
        label: l10n.allFood,
        color: colors.info,
        onTap: () => context.push(Routes.pantryFood_),
      ),
    ];

    final columnCount = switch (breakpoint) {
      LayoutBreakpoint.compact => 2,
      LayoutBreakpoint.medium => 3,
      LayoutBreakpoint.expanded => 5,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = HoomiSpacing.md * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final action in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: action.onTap,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: child,
      ),
    );
  }
}

class _InlineEmptyState extends StatelessWidget {
  const _InlineEmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      container: true,
      label: message,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Row(
            children: [
              Icon(icon, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CachedDataErrorBanner extends StatelessWidget {
  const _CachedDataErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(
              Icons.cloud_off_outlined,
              color: theme.colorScheme.onErrorContainer,
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
            ),
            TextButton(onPressed: onRetry, child: Text(retryLabel)),
          ],
        ),
      ),
    );
  }
}

class _DashboardAction {
  const _DashboardAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

enum _InventoryStatusFilter { all, fresh, expiring, expired }

String _statusLabel(AppLocalizations l10n, _InventoryStatusFilter filter) {
  return switch (filter) {
    _InventoryStatusFilter.all => l10n.foodFilterAllStatuses,
    _InventoryStatusFilter.fresh => l10n.foodFilterFresh,
    _InventoryStatusFilter.expiring => l10n.foodFilterExpiringSoon,
    _InventoryStatusFilter.expired => l10n.foodFilterExpired,
  };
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

String _quantityLabel(AppLocalizations l10n, String locale, FoodItemOut item) {
  return '${NumberFormat.decimalPattern(locale).format(item.quantity)} '
      '${l10n.foodUnitName(item.unit.name)}';
}

Color _semanticTone(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.58)!
      : tone;
}

({String label, Color color, IconData icon})? _expiryPresentation(
  BuildContext context,
  DateTime? expiryDate,
) {
  if (expiryDate == null) return null;

  final l10n = AppLocalizations.of(context)!;
  final colors = Theme.of(context).extension<HoomiColors>()!;
  final locale = Localizations.localeOf(context).toString();
  final today = DateUtils.dateOnly(DateTime.now());
  final expiry = DateUtils.dateOnly(expiryDate);
  final days = expiry.difference(today).inDays;

  if (days < 0) {
    return (
      label: l10n.foodBatchExpired,
      color: _semanticTone(context, colors.danger),
      icon: Icons.event_busy_outlined,
    );
  }
  if (days == 0) {
    return (
      label: l10n.foodBatchExpiresToday,
      color: _semanticTone(context, colors.warning),
      icon: Icons.event_outlined,
    );
  }
  if (days == 1) {
    return (
      label: l10n.foodBatchExpiresTomorrow,
      color: _semanticTone(context, colors.warning),
      icon: Icons.event_outlined,
    );
  }
  if (days <= 7) {
    return (
      label: l10n.foodBatchExpiresInDays(days),
      color: _semanticTone(context, colors.warning),
      icon: Icons.event_outlined,
    );
  }
  return (
    label: l10n.foodBatchExpiresOn(DateFormat.yMMMd(locale).format(expiryDate)),
    color: _semanticTone(context, colors.success),
    icon: Icons.event_available_outlined,
  );
}
