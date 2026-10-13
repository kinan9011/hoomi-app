import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// `GET /food/items/{id}/price-history` — batch price changes, newest first.
///
/// Reloads on a collection switch and after any food write.
final foodPriceHistoryProvider = FutureProvider.autoDispose
    .family<List<FoodPriceHistoryOut>, String>((ref, itemId) {
      watchFoodDataChanges(ref);
      return ref.watch(foodRepositoryProvider).fetchPriceHistory(itemId);
    });
