import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/calendar_days.dart';
import 'food_repository.dart';
import 'food_sync.dart';
import '../models/food_models.dart';

/// Rows the food dashboard shows.
const kFoodOverviewExpiringLimit = 6;
const kFoodOverviewRecentLimit = 5;

/// Active items the Pantry screen groups by storage location (the server's
/// page maximum).
const kFoodOverviewItemsLimit = 200;

/// What the food dashboard shows: newest items, what expires next (expired
/// first, then within 7 days), the active recalls and every active item
/// (by name) for the per-location sections.
class FoodOverview {
  const FoodOverview({
    required this.recent,
    required this.expiring,
    required this.warnings,
    this.items = const <FoodItemOut>[],
  });

  /// The same overview computed from a full item list (fixtures/tests).
  factory FoodOverview.fromItems(
    Iterable<FoodItemOut> items, {
    DateTime? now,
  }) => FoodOverview(
    recent: recentFoodItems(items, limit: kFoodOverviewRecentLimit),
    expiring: expiringFoodItems(
      items,
      now ?? DateTime.now(),
      limit: kFoodOverviewExpiringLimit,
    ),
    warnings: foodWarnings(items),
    items:
        (items.where((item) => item.consumedAt == null).toList()
              ..sort((a, b) => a.name.compareTo(b.name)))
            .take(kFoodOverviewItemsLimit)
            .toList(growable: false),
  );

  final List<FoodItemOut> recent;
  final List<FoodItemOut> expiring;
  final List<FoodWarningOut> warnings;
  final List<FoodItemOut> items;

  /// No active food at all (the newest-items page is empty).
  bool get isEmpty => recent.isEmpty;
}

/// The food dashboard's data, filtered and sorted on the server (F8/F10):
/// newest items (`sort=createdAt desc`), expired items and items expiring in
/// (today, today+7] (`sort=expiryDate`), every active item by name (up to
/// [kFoodOverviewItemsLimit]), and `GET /food/warnings`.
///
/// Independent of `foodControllerProvider`, whose search/filters/pages
/// belong to the Food list screen.
final foodOverviewProvider = FutureProvider.autoDispose<FoodOverview>((
  ref,
) async {
  // Group switch, local food writes and food.mutation WS events.
  watchFoodDataChanges(ref);

  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  final repo = ref.watch(foodRepositoryProvider);
  Future<List<FoodItemOut>> fetch(FoodItemQuery query) async =>
      (await repo.fetchFoodItems(query, cancelToken: cancelToken)).items;

  final pages = await Future.wait([
    fetch(
      const FoodItemQuery(
        sort: FoodItemQuery.sortByCreatedAt,
        order: 'desc',
        limit: kFoodOverviewRecentLimit,
      ),
    ),
    fetch(
      const FoodItemQuery(
        expired: true,
        sort: FoodItemQuery.sortByExpiryDate,
        limit: kFoodOverviewExpiringLimit,
      ),
    ),
    fetch(
      const FoodItemQuery(
        expiresWithinDays: 7,
        sort: FoodItemQuery.sortByExpiryDate,
        limit: kFoodOverviewExpiringLimit,
      ),
    ),
    fetch(const FoodItemQuery(limit: kFoodOverviewItemsLimit)),
  ]);
  final warnings = await repo.fetchSafetyAlerts(cancelToken: cancelToken);
  final byId = {
    for (final item in [...pages[1], ...pages[2]]) item.id: item,
  };
  return FoodOverview(
    recent: pages[0],
    expiring: expiringFoodItems(
      byId.values,
      DateTime.now(),
      limit: kFoodOverviewExpiringLimit,
    ),
    warnings: warnings,
    items: pages[3],
  );
});

/// Items that are expired or expire within [windowDays] calendar days,
/// soonest first, at most [limit].
List<FoodItemOut> expiringFoodItems(
  Iterable<FoodItemOut> items,
  DateTime now, {
  int windowDays = 7,
  int limit = 3,
}) {
  final expiring =
      items.where((item) {
        final expiry = item.expiryDate;
        return item.consumedAt == null &&
            expiry != null &&
            daysUntilExpiry(expiry, now) <= windowDays;
      }).toList()..sort(
        (a, b) =>
            calendarDate(a.expiryDate!).compareTo(calendarDate(b.expiryDate!)),
      );
  return expiring.take(limit).toList(growable: false);
}

/// The [limit] most recently added items (newest first).
List<FoodItemOut> recentFoodItems(
  Iterable<FoodItemOut> items, {
  int limit = 5,
}) {
  final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  final sorted = items.toList()
    ..sort(
      (a, b) => (b.createdAt ?? b.updatedAt ?? epoch).compareTo(
        a.createdAt ?? a.updatedAt ?? epoch,
      ),
    );
  return sorted.take(limit).toList(growable: false);
}

/// Active safety warnings across all items, one entry per warning.
List<FoodWarningOut> foodWarnings(Iterable<FoodItemOut> items) {
  final seen = <String>{};
  return [
    for (final item in items)
      for (final warning in item.warnings)
        if (seen.add(
          warning.warningId.isEmpty ? warning.id : warning.warningId,
        ))
          warning,
  ];
}
