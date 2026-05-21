import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/supplies_models.dart';
import 'supplies_repository.dart';

/// Fetches supplies stats from the Supplies API.
/// autoDispose prevents stale data when the dashboard is not visible.
final suppliesStatsProvider = FutureProvider.autoDispose<SupplyStats>((ref) {
  // Use ref.watch — not ref.read — so the provider tracks the dependency
  // and rebuilds when the repository changes (e.g. after re-auth).
  return ref.watch(suppliesRepositoryProvider).fetchStats();
});
