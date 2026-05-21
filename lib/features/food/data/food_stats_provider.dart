import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';

/// Fetches pantry stats from the Food API.
/// autoDispose prevents stale data when the dashboard is not visible.
final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  return ref.read(foodRepositoryProvider).fetchStats();
});
