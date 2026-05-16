import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dashboard/data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;
import '../../items/models/item_models.dart' show ItemSummary;
import '../models/analytics_models.dart';
import 'analytics_repository.dart';

enum AnalyticsPeriod { oneMonth, threeMonths, sixMonths, oneYear, all }

class AnalyticsState {
  const AnalyticsState({
    required this.tagStats,
    required this.locationStats,
    required this.mostExpensive,
    required this.warrantyExpiring,
    required this.activeLending,
    required this.maintenanceCosts,
    required this.valueOverTime,
    this.period = AnalyticsPeriod.oneYear,
    this.isRefreshing = false,
  });

  const AnalyticsState.initial()
    : tagStats = const DashboardSection<List<TagStat>>.initial(),
      locationStats = const DashboardSection<List<LocationStat>>.initial(),
      mostExpensive = const DashboardSection<List<ItemSummary>>.initial(),
      warrantyExpiring = const DashboardSection<List<ItemSummary>>.initial(),
      activeLending = const DashboardSection<ActiveLendingResponse>.initial(),
      maintenanceCosts =
          const DashboardSection<List<MaintenanceCostByPeriod>>.initial(),
      valueOverTime = const DashboardSection<ValueOverTime>.initial(),
      period = AnalyticsPeriod.oneYear,
      isRefreshing = false;

  final DashboardSection<List<TagStat>> tagStats;
  final DashboardSection<List<LocationStat>> locationStats;
  final DashboardSection<List<ItemSummary>> mostExpensive;
  final DashboardSection<List<ItemSummary>> warrantyExpiring;
  final DashboardSection<ActiveLendingResponse> activeLending;
  final DashboardSection<List<MaintenanceCostByPeriod>> maintenanceCosts;
  final DashboardSection<ValueOverTime> valueOverTime;
  final AnalyticsPeriod period;
  final bool isRefreshing;

  bool get hasAnyData =>
      tagStats.isRenderable ||
      locationStats.isRenderable ||
      mostExpensive.isRenderable ||
      warrantyExpiring.isRenderable ||
      activeLending.isRenderable ||
      maintenanceCosts.isRenderable ||
      valueOverTime.isRenderable;

  bool get hasTotalFailure =>
      !hasAnyData &&
      tagStats.isFailure &&
      locationStats.isFailure &&
      mostExpensive.isFailure &&
      warrantyExpiring.isFailure &&
      activeLending.isFailure &&
      maintenanceCosts.isFailure &&
      valueOverTime.isFailure;

  bool get isInitialLoading =>
      !hasAnyData &&
      (tagStats.isLoading ||
          locationStats.isLoading ||
          mostExpensive.isLoading ||
          warrantyExpiring.isLoading ||
          activeLending.isLoading ||
          maintenanceCosts.isLoading ||
          valueOverTime.isLoading);

  AnalyticsState copyWith({
    DashboardSection<List<TagStat>>? tagStats,
    DashboardSection<List<LocationStat>>? locationStats,
    DashboardSection<List<ItemSummary>>? mostExpensive,
    DashboardSection<List<ItemSummary>>? warrantyExpiring,
    DashboardSection<ActiveLendingResponse>? activeLending,
    DashboardSection<List<MaintenanceCostByPeriod>>? maintenanceCosts,
    DashboardSection<ValueOverTime>? valueOverTime,
    AnalyticsPeriod? period,
    bool? isRefreshing,
  }) {
    return AnalyticsState(
      tagStats: tagStats ?? this.tagStats,
      locationStats: locationStats ?? this.locationStats,
      mostExpensive: mostExpensive ?? this.mostExpensive,
      warrantyExpiring: warrantyExpiring ?? this.warrantyExpiring,
      activeLending: activeLending ?? this.activeLending,
      maintenanceCosts: maintenanceCosts ?? this.maintenanceCosts,
      valueOverTime: valueOverTime ?? this.valueOverTime,
      period: period ?? this.period,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

final analyticsControllerProvider =
    StateNotifierProvider<AnalyticsController, AnalyticsState>((ref) {
      return AnalyticsController(
        repository: ref.read(analyticsRepositoryProvider),
      )..load();
    });

class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController({required AnalyticsRepository repository})
    : _repository = repository,
      super(const AnalyticsState.initial());

  final AnalyticsRepository _repository;

  Future<void> load() async {
    state = const AnalyticsState.initial();
  }

  Future<void> refresh() async {
    throw UnimplementedError('stub');
  }

  Future<void> setPeriod(AnalyticsPeriod period) async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadTagStats() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadLocationStats() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadMostExpensive() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadWarrantyExpiring() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadActiveLending() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadMaintenanceCosts() async {
    throw UnimplementedError('stub');
  }

  Future<void> reloadValueOverTime() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadTagStats() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadLocationStats() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadMostExpensive() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadWarrantyExpiring() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadActiveLending() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadMaintenanceCosts() async {
    throw UnimplementedError('stub');
  }

  Future<void> _loadValueOverTime() async {
    throw UnimplementedError('stub');
  }
}
