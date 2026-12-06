import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/connectivity_service.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_dashboard_repository.dart';
import 'cached_dashboard_repository_provider.dart';

/// Resolves to the cache row's `lastFetchedAt` for the dashboard
/// `fetchStatistics` payload, or null when no cache exists. Used by
/// [CachedStalenessPill] to render the staleness marker.
///
/// Re-reads whenever connectivity flips: the pill only shows offline, and
/// a value computed when the screen first opened would otherwise predate
/// every refresh made while still online.
///
/// Phase 162 / OFFREAD-06.
final dashboardLastFetchedAtProvider = FutureProvider<DateTime?>((ref) async {
  final activeId = ref.watch(activeGroupIdProvider);
  ref.watch(onlineStatusProvider.select((s) => s.valueOrNull));
  if (activeId == null) return null;
  final repo = ref.watch(cachedDashboardRepositoryProvider);
  if (repo is! CachedDashboardRepository) return null;
  return repo.lastFetchedAtFor(CachedDashboardRepository.statsType, 'stats');
});
