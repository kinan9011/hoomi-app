import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_by_location_provider.dart';

part 'widgets/food_by_location_toolbar.dart';
part 'widgets/food_by_location_views.dart';

enum _LocationViewMode { list, grid, table }

enum _LocationFilter { all, assigned, unassigned }

enum _LocationSortKey { name, itemCount }

class FoodByLocationScreen extends ConsumerStatefulWidget {
  const FoodByLocationScreen({super.key});

  // Add `final bool showAppBar` later if this screen also needs to be embedded
  // inside a parent shell that already supplies its own app bar.

  @override
  ConsumerState<FoodByLocationScreen> createState() =>
      _FoodByLocationScreenState();
}

class _FoodByLocationScreenState extends ConsumerState<FoodByLocationScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  String _query = '';
  _LocationFilter _filter = _LocationFilter.all;
  _LocationSortKey _sortKey = _LocationSortKey.name;
  _LocationViewMode _viewMode = _LocationViewMode.list;
  bool _ascending = true;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      ref.invalidate(foodByLocationProvider);
      await ref.read(foodByLocationProvider.future);
    } catch (_) {
      // The provider state renders the localized error UI.
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
    _searchFocusNode.requestFocus();
  }

  void _openLocation(_LocationBucket bucket) {
    final queryParameters = bucket.hasLocation
        ? <String, String>{'locationId': bucket.locationId!}
        : <String, String>{'noLocation': 'true'};

    context.push(
      '${Routes.pantryFood_}?${Uri(queryParameters: queryParameters).query}',
    );
  }

  List<_LocationBucket> _filterAndSort(List<_LocationBucket> buckets) {
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = buckets
        .where((bucket) {
          final matchesQuery =
              normalizedQuery.isEmpty ||
              bucket.displayName.toLowerCase().contains(normalizedQuery);
          final matchesFilter = switch (_filter) {
            _LocationFilter.all => true,
            _LocationFilter.assigned => bucket.hasLocation,
            _LocationFilter.unassigned => !bucket.hasLocation,
          };
          return matchesQuery && matchesFilter;
        })
        .toList(growable: false);

    final sorted = List<_LocationBucket>.of(filtered);
    sorted.sort((left, right) {
      final result = switch (_sortKey) {
        _LocationSortKey.name => left.displayName.toLowerCase().compareTo(
          right.displayName.toLowerCase(),
        ),
        _LocationSortKey.itemCount => left.count.compareTo(right.count),
      };
      return _ascending ? result : -result;
    });
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final asyncGroups = ref.watch(foodByLocationProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodByLocationTitle),
        actions: [
          IconButton(
            onPressed: _refresh,
            tooltip: l10n.foodByLocationRefreshTooltip,
            icon: const Icon(Icons.refresh_outlined),
          ),
          const SizedBox(width: HoomiSpacing.xs),
        ],
      ),
      body: asyncGroups.when(
        loading: () => LoadingView(message: l10n.foodByLocationLoading),
        error: (_, __) => ErrorView(
          message: l10n.foodByLocationError,
          onRetry: _refresh,
          retryLabel: l10n.foodByLocationRetry,
        ),
        data: (groups) {
          final buckets = groups
              .map(
                (group) => _LocationBucket(
                  locationId: group.locationId,
                  locationName: group.locationName,
                  count: group.count,
                  noLocationLabel: l10n.foodByLocationNoLocation,
                ),
              )
              .toList(growable: false);

          return _buildLoadedContent(context, buckets);
        },
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    List<_LocationBucket> buckets,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final filteredBuckets = _filterAndSort(buckets);
    final totalItems = buckets.fold<int>(
      0,
      (total, bucket) => total + bucket.count,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;

        return Column(
          children: [
            Material(
              color: colors.surface,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1440),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      isWide ? HoomiSpacing.lg : HoomiSpacing.md,
                      HoomiSpacing.md,
                      isWide ? HoomiSpacing.lg : HoomiSpacing.md,
                      HoomiSpacing.md,
                    ),
                    child: _LocationToolbar(
                      searchController: _searchController,
                      searchFocusNode: _searchFocusNode,
                      query: _query,
                      filter: _filter,
                      sortKey: _sortKey,
                      ascending: _ascending,
                      viewMode: _viewMode,
                      totalLocations: buckets.length,
                      visibleLocations: filteredBuckets.length,
                      totalItems: totalItems,
                      onQueryChanged: (value) => setState(() => _query = value),
                      onClearSearch: _clearSearch,
                      onFilterChanged: (value) =>
                          setState(() => _filter = value),
                      onSortChanged: (value) =>
                          setState(() => _sortKey = value),
                      onDirectionChanged: () =>
                          setState(() => _ascending = !_ascending),
                      onViewModeChanged: (value) =>
                          setState(() => _viewMode = value),
                    ),
                  ),
                ),
              ),
            ),
            Divider(height: 1, color: colors.hairlineSoft),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.015),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: _buildResults(
                  context,
                  key: ValueKey(
                    '${_viewMode.name}-${_filter.name}-${_sortKey.name}-'
                    '$_ascending-$_query-${filteredBuckets.length}',
                  ),
                  allBuckets: buckets,
                  filteredBuckets: filteredBuckets,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildResults(
    BuildContext context, {
    required Key key,
    required List<_LocationBucket> allBuckets,
    required List<_LocationBucket> filteredBuckets,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (allBuckets.isEmpty) {
      return _RefreshableState(
        key: key,
        onRefresh: _refresh,
        icon: Icons.location_off_outlined,
        title: l10n.foodByLocationEmpty,
      );
    }

    if (filteredBuckets.isEmpty) {
      return _RefreshableState(
        key: key,
        onRefresh: _refresh,
        icon: Icons.search_off_outlined,
        title: l10n.foodByLocationNoResultsTitle,
        body: l10n.foodByLocationNoResultsBody,
        actionLabel: l10n.foodClearFilters,
        actionIcon: Icons.filter_alt_off_outlined,
        onAction: () {
          _searchController.clear();
          setState(() {
            _query = '';
            _filter = _LocationFilter.all;
          });
        },
      );
    }

    switch (_viewMode) {
      case _LocationViewMode.list:
        return _LocationListView(
          key: key,
          buckets: filteredBuckets,
          onRefresh: _refresh,
          onOpen: _openLocation,
        );
      case _LocationViewMode.grid:
        return _LocationGridView(
          key: key,
          buckets: filteredBuckets,
          onRefresh: _refresh,
          onOpen: _openLocation,
        );
      case _LocationViewMode.table:
        return _LocationTableView(
          key: key,
          buckets: filteredBuckets,
          onRefresh: _refresh,
          onOpen: _openLocation,
        );
    }
  }
}
