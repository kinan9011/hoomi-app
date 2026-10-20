import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/widgets/pantry_glass.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/food_by_location_provider.dart';

part 'widgets/food_by_location_toolbar.dart';
part 'widgets/food_by_location_views.dart';

enum _LocationViewMode { list, grid, table }

enum _LocationSortKey { name, itemCount }

/// Item counts per storage location. Owns its AppBar (manifest
/// `pantryLocations`: show_drawer/show_back_button false), kept in every
/// state so the user can always navigate back.
class FoodByLocationScreen extends ConsumerStatefulWidget {
  const FoodByLocationScreen({super.key});

  @override
  ConsumerState<FoodByLocationScreen> createState() =>
      _FoodByLocationScreenState();
}

class _FoodByLocationScreenState extends ConsumerState<FoodByLocationScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  _LocationSortKey _sortKey = _LocationSortKey.name;
  _LocationViewMode _viewMode = _LocationViewMode.list;
  bool _ascending = true;

  @override
  void dispose() {
    _searchController.dispose();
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
  }

  /// Opens the food list filtered to [bucket]. The list reads these query
  /// parameters (`noLocation` becomes the server filter `locationId=none`).
  void _openLocation(_LocationBucket bucket) {
    final queryParameters = bucket.hasLocation
        ? <String, String>{
            'locationId': bucket.locationId!,
            'locationName': bucket.displayName,
          }
        : <String, String>{'noLocation': 'true'};

    context.push(
      Uri(
        path: Routes.pantryFood_,
        queryParameters: queryParameters,
      ).toString(),
    );
  }

  List<_LocationBucket> _filterAndSort(List<_LocationBucket> buckets) {
    final normalizedQuery = _query.trim().toLowerCase();
    final result = buckets
        .where(
          (bucket) =>
              normalizedQuery.isEmpty ||
              bucket.displayName.toLowerCase().contains(normalizedQuery),
        )
        .toList();
    result.sort((left, right) {
      final comparison = switch (_sortKey) {
        _LocationSortKey.name => left.displayName.toLowerCase().compareTo(
          right.displayName.toLowerCase(),
        ),
        _LocationSortKey.itemCount => left.count.compareTo(right.count),
      };
      return _ascending ? comparison : -comparison;
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final asyncGroups = ref.watch(foodByLocationProvider);

    final top = shellTopBar(
      context,
      actions: [
        HIconButton(
          icon: Icons.refresh_rounded,
          label: l10n.foodByLocationRefreshTooltip,
          size: 48,
          onPressed: _refresh,
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropGroup(
        child: Column(
          children: [
            top,
            Expanded(
              child: asyncGroups.when(
                skipLoadingOnRefresh: true,
                loading: () => LoadingView(message: l10n.foodByLocationLoading),
                error: (_, _) => ErrorView(
                  message: l10n.foodByLocationError,
                  onRetry: _refresh,
                  retryLabel: l10n.foodByLocationRetry,
                ),
                data: (groups) {
                  final buckets = [
                    for (final group in groups)
                      _LocationBucket(
                        locationId: group.locationId,
                        locationName: group.locationName,
                        count: group.count,
                        noLocationLabel: l10n.foodByLocationNoLocation,
                      ),
                  ];
                  return _buildLoadedContent(context, buckets);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    List<_LocationBucket> buckets,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final filteredBuckets = _filterAndSort(buckets);
    final totalItems = buckets.fold<int>(
      0,
      (sum, bucket) => sum + bucket.count,
    );

    final Widget results;
    if (buckets.isEmpty || filteredBuckets.isEmpty) {
      final noMatches = buckets.isNotEmpty;
      results = SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyStateView(
          icon: noMatches
              ? Icons.search_off_rounded
              : Icons.location_off_rounded,
          title: noMatches
              ? l10n.foodByLocationNoResultsTitle
              : l10n.foodByLocationEmpty,
          subtitle: noMatches ? l10n.foodByLocationNoResultsBody : null,
          action: noMatches
              ? HButton(
                  onPressed: _clearSearch,
                  icon: Icons.filter_alt_off_rounded,
                  label: l10n.foodByLocationClearSearch,
                )
              : null,
        ),
      );
    } else {
      results = switch (_viewMode) {
        _LocationViewMode.list => _locationListSliver(
          filteredBuckets,
          _openLocation,
        ),
        _LocationViewMode.grid => _locationGridSliver(
          context,
          filteredBuckets,
          _openLocation,
        ),
        _LocationViewMode.table => SliverToBoxAdapter(
          child: _LocationTable(
            buckets: filteredBuckets,
            onOpen: _openLocation,
          ),
        ),
      };
    }

    final side = pantryGutter(MediaQuery.sizeOf(context).width);
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(side, 4, side, 0),
            sliver: SliverToBoxAdapter(
              child: BigTitle(
                title: l10n.foodByLocationTitle,
                subtitle: l10n.foodByLocationSubtitle,
                module: HoomiModule.food,
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(side, 0, side, 12),
            sliver: SliverToBoxAdapter(
              child: _LocationToolbar(
                searchController: _searchController,
                query: _query,
                sortKey: _sortKey,
                ascending: _ascending,
                viewMode: _viewMode,
                totalLocations: buckets.length,
                visibleLocations: filteredBuckets.length,
                totalItems: totalItems,
                onQueryChanged: (value) => setState(() => _query = value),
                onClearSearch: _clearSearch,
                onSortChanged: (value) => setState(() => _sortKey = value),
                onDirectionChanged: () =>
                    setState(() => _ascending = !_ascending),
                onViewModeChanged: (value) => setState(() => _viewMode = value),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(side, 0, side, 40),
            sliver: results,
          ),
        ],
      ),
    );
  }
}
