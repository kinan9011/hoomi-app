import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// `GET /food/expiry-stats` — `expiredCount` (active batch expiring today or
/// earlier) and `expiringSoonCount` (after today, within 7 days).
///
/// Reloads on a collection switch and after any food write.
final foodExpiryStatsProvider = FutureProvider.autoDispose<FoodExpiryStats>((
  ref,
) {
  watchFoodDataChanges(ref);
  return ref.watch(foodRepositoryProvider).fetchExpiryStats();
});
