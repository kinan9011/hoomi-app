import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// `GET /food/items/stats` — totals for the active collection.
/// `expiringSoon` = active batch expiring after today and within 7 days
/// (expired items are excluded and lower `healthScore` instead);
/// `stockValue` is in major currency units.
///
/// Reloads on a collection switch and after any food write.
final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  watchFoodDataChanges(ref);
  return ref.watch(foodRepositoryProvider).fetchStats();
});
