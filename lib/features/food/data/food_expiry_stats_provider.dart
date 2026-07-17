import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';

final foodExpiryStatsProvider = FutureProvider.autoDispose<FoodExpiryStats>((
  ref,
) {
  return ref.watch(foodRepositoryProvider).fetchExpiryStats();
});
