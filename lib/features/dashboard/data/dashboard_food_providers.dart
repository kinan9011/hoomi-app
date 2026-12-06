import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../food/data/food_repository.dart';
import '../../food/data/food_sync.dart';
import '../../food/models/food_models.dart';

/// Rows the dashboard's recent-food card shows.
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
