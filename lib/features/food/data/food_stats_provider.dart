import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';

/// Fetches pantry stats from the Food API.
/// autoDispose prevents stale data when the dashboard is not visible.
final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  // Use ref.watch — not ref.read — so the provider tracks the dependency
  // and rebuilds when the repository changes (e.g. after re-auth).
  return ref.watch(foodRepositoryProvider).fetchStats();
});
