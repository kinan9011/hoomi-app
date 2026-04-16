import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_api/api.dart';
import '../../../services/api_client_provider.dart';
import '../data/dashboard_repository.dart';

/// Provider for the [DashboardRepository] instance.
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final apiClient = ref.watch(hoomiApiProvider);
  return DashboardRepository(
    statisticsApi: StatisticsApi(apiClient),
    itemsApi: ItemsApi(apiClient),
  );
});

/// [FutureProvider] that fetches general dashboard statistics.
final dashboardStatsProvider = FutureProvider<RepoGroupStatistics?>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getGeneralStats();
});

/// [FutureProvider] that fetches the most recent items (limit: 5).
final recentItemsProvider = FutureProvider<RepoPaginationResultRepoItemSummary?>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getRecentItems(5);
});

/// [FutureProvider] that fetches location-based statistics.
final locationStatsProvider = FutureProvider<List<RepoTotalsByOrganizer>?>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getLocationStats();
});
