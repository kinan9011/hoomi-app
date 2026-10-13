import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../food/data/food_overview_data.dart' show expiringFoodItems;
import '../../food/data/food_repository.dart';
import '../../food/data/food_sync.dart';
import '../../food/models/food_models.dart';

/// Rows the dashboard's food cards show.
const dashboardExpiringFoodLimit = 3;
const dashboardRecentFoodLimit = 5;

/// The newest food items (server `sort=createdAt`, newest first, D8);
/// `total` tells the cards whether the pantry is empty.
final dashboardRecentFoodProvider =
    FutureProvider.autoDispose<FoodItemPaginatedResult>((ref) async {
      watchFoodDataChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ref
          .watch(foodRepositoryProvider)
          .fetchFoodItems(
            const FoodItemQuery(
              sort: FoodItemQuery.sortByCreatedAt,
              order: 'desc',
              limit: dashboardRecentFoodLimit,
            ),
            cancelToken: cancelToken,
          );
    });

/// Food that is expired or expires within 7 days, soonest first, at most
/// [dashboardExpiringFoodLimit]. The server filters (D8): `expired` covers
/// today and earlier, `expiresWithinDays` covers (today, today+7].
final dashboardExpiringFoodProvider =
    FutureProvider.autoDispose<List<FoodItemOut>>((ref) async {
      watchFoodDataChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final repo = ref.watch(foodRepositoryProvider);
      Future<FoodItemPaginatedResult> fetch(FoodItemQuery q) =>
          repo.fetchFoodItems(q, cancelToken: cancelToken);
      final pages = await Future.wait([
        fetch(
          const FoodItemQuery(
            expired: true,
            sort: FoodItemQuery.sortByExpiryDate,
            limit: dashboardExpiringFoodLimit,
          ),
        ),
        fetch(
          const FoodItemQuery(
            expiresWithinDays: 7,
            sort: FoodItemQuery.sortByExpiryDate,
            limit: dashboardExpiringFoodLimit,
          ),
        ),
      ]);
      final byId = {
        for (final page in pages)
          for (final item in page.items) item.id: item,
      };
      return expiringFoodItems(
        byId.values,
        DateTime.now(),
        limit: dashboardExpiringFoodLimit,
      );
    });

/// Active food safety warnings (recalls) of the collection.
final dashboardFoodWarningsProvider =
    FutureProvider.autoDispose<List<FoodWarningOut>>((ref) async {
      watchFoodDataChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ref
          .watch(foodRepositoryProvider)
          .fetchSafetyAlerts(cancelToken: cancelToken);
    });
