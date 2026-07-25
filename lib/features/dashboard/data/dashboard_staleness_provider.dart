import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import 'cached_dashboard_repository.dart';
import 'cached_dashboard_repository_provider.dart';

/// Resolves to the cache row's `lastFetchedAt` for the dashboard
/// `fetchStatistics` payload, or null when no cache exists. Used by
/// [CachedStalenessPill] to render the staleness marker.
///
/// Phase 162 / OFFREAD-06.
final dashboardLastFetchedAtProvider = FutureProvider<DateTime?>((ref) async {
  final activeId = ref.watch(activeGroupIdProvider);
  if (activeId == null) return null;
  final repo = ref.watch(cachedDashboardRepositoryProvider);
  if (repo is! CachedDashboardRepository) return null;
  return repo.lastFetchedAtFor('dashboard_stats', 'stats');
});
