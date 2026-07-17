import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import 'dashboard_controller.dart' show DashboardSection;
import '../models/analytics_models.dart';
import 'analytics_repository.dart';

enum AnalyticsPeriod { oneMonth, threeMonths, sixMonths, oneYear, all }

extension _AnalyticsPeriodExtension on AnalyticsPeriod {
  (String start, String end) toDateRange() {
    final now = DateTime.now();
    final endStr =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final startDate = switch (this) {
      AnalyticsPeriod.oneMonth => now.subtract(const Duration(days: 30)),
      AnalyticsPeriod.threeMonths => DateTime(now.year, now.month - 3, now.day),
      AnalyticsPeriod.sixMonths => DateTime(now.year, now.month - 6, now.day),
      AnalyticsPeriod.oneYear => DateTime(now.year - 1, now.month, now.day),
      AnalyticsPeriod.all => DateTime(2000, 1, 1),
    };
    final startStr =
        '${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';
    return (startStr, endStr);
  }
}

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
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AnalyticsController(
        repository: ref.read(analyticsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController({
    required AnalyticsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const AnalyticsState.initial());

  final AnalyticsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.loading(
        previousData: state.tagStats.data,
      ),
      locationStats: DashboardSection<List<LocationStat>>.loading(
        previousData: state.locationStats.data,
      ),
      mostExpensive: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.mostExpensive.data,
      ),
      warrantyExpiring: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.warrantyExpiring.data,
      ),
      activeLending: DashboardSection<ActiveLendingResponse>.loading(
        previousData: state.activeLending.data,
      ),
      maintenanceCosts: DashboardSection<List<MaintenanceCostByPeriod>>.loading(
        previousData: state.maintenanceCosts.data,
      ),
      valueOverTime: DashboardSection<ValueOverTime>.loading(
        previousData: state.valueOverTime.data,
      ),
    );

    await Future.wait([
      _loadTagStats(),
      _loadLocationStats(),
      _loadMostExpensive(),
      _loadWarrantyExpiring(),
      _loadActiveLending(),
      _loadMaintenanceCosts(),
      _loadValueOverTime(),
    ]);
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true);
    try {
      await load();
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> setPeriod(AnalyticsPeriod period) async {
    state = state.copyWith(
      period: period,
      valueOverTime: DashboardSection<ValueOverTime>.loading(
        previousData: state.valueOverTime.data,
      ),
    );
    await _loadValueOverTime();
  }

  Future<void> reloadTagStats() async {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.loading(
        previousData: state.tagStats.data,
      ),
    );
    await _loadTagStats();
  }

  Future<void> reloadLocationStats() async {
    state = state.copyWith(
      locationStats: DashboardSection<List<LocationStat>>.loading(
        previousData: state.locationStats.data,
      ),
    );
    await _loadLocationStats();
  }

  Future<void> reloadMostExpensive() async {
    state = state.copyWith(
      mostExpensive: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.mostExpensive.data,
      ),
    );
    await _loadMostExpensive();
  }

  Future<void> reloadWarrantyExpiring() async {
    state = state.copyWith(
      warrantyExpiring: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.warrantyExpiring.data,
      ),
    );
    await _loadWarrantyExpiring();
  }

  Future<void> reloadActiveLending() async {
    state = state.copyWith(
      activeLending: DashboardSection<ActiveLendingResponse>.loading(
        previousData: state.activeLending.data,
      ),
    );
    await _loadActiveLending();
  }

  Future<void> reloadMaintenanceCosts() async {
    state = state.copyWith(
      maintenanceCosts: DashboardSection<List<MaintenanceCostByPeriod>>.loading(
        previousData: state.maintenanceCosts.data,
      ),
    );
    await _loadMaintenanceCosts();
  }

  Future<void> reloadValueOverTime() async {
    state = state.copyWith(
      valueOverTime: DashboardSection<ValueOverTime>.loading(
        previousData: state.valueOverTime.data,
      ),
    );
    await _loadValueOverTime();
  }

  Future<void> _loadTagStats() async {
    try {
      final data = await _repository.fetchTagStats(cancelToken: _cancelToken);
      state = state.copyWith(
        tagStats: data.isEmpty
            ? DashboardSection<List<TagStat>>.empty(data: data)
            : DashboardSection<List<TagStat>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadTagStats failed');
      state = state.copyWith(
        tagStats: DashboardSection<List<TagStat>>.failure(
          e,
          previousData: state.tagStats.data,
        ),
      );
    } catch (error) {
      printError(error, null, '[AnalyticsController] _loadTagStats failed');
      state = state.copyWith(
        tagStats: DashboardSection<List<TagStat>>.failure(
          error,
          previousData: state.tagStats.data,
        ),
      );
    }
  }

  Future<void> _loadLocationStats() async {
    try {
      final data = await _repository.fetchLocationStats(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        locationStats: data.isEmpty
            ? DashboardSection<List<LocationStat>>.empty(data: data)
            : DashboardSection<List<LocationStat>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadLocationStats failed');
      state = state.copyWith(
        locationStats: DashboardSection<List<LocationStat>>.failure(
          e,
          previousData: state.locationStats.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadLocationStats failed',
      );
      state = state.copyWith(
        locationStats: DashboardSection<List<LocationStat>>.failure(
          error,
          previousData: state.locationStats.data,
        ),
      );
    }
  }

  Future<void> _loadMostExpensive() async {
    try {
      final data = await _repository.fetchMostExpensive(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        mostExpensive: data.isEmpty
            ? DashboardSection<List<ItemSummary>>.empty(data: data)
            : DashboardSection<List<ItemSummary>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadMostExpensive failed');
      state = state.copyWith(
        mostExpensive: DashboardSection<List<ItemSummary>>.failure(
          e,
          previousData: state.mostExpensive.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadMostExpensive failed',
      );
      state = state.copyWith(
        mostExpensive: DashboardSection<List<ItemSummary>>.failure(
          error,
          previousData: state.mostExpensive.data,
        ),
      );
    }
  }

  Future<void> _loadWarrantyExpiring() async {
    try {
      final data = await _repository.fetchWarrantyExpiring(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        warrantyExpiring: data.isEmpty
            ? DashboardSection<List<ItemSummary>>.empty(data: data)
            : DashboardSection<List<ItemSummary>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadWarrantyExpiring failed');
      state = state.copyWith(
        warrantyExpiring: DashboardSection<List<ItemSummary>>.failure(
          e,
          previousData: state.warrantyExpiring.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadWarrantyExpiring failed',
      );
      state = state.copyWith(
        warrantyExpiring: DashboardSection<List<ItemSummary>>.failure(
          error,
          previousData: state.warrantyExpiring.data,
        ),
      );
    }
  }

  Future<void> _loadActiveLending() async {
    try {
      final data = await _repository.fetchActiveLending(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        activeLending: data.count == 0
            ? DashboardSection<ActiveLendingResponse>.empty(data: data)
            : DashboardSection<ActiveLendingResponse>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadActiveLending failed');
      state = state.copyWith(
        activeLending: DashboardSection<ActiveLendingResponse>.failure(
          e,
          previousData: state.activeLending.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadActiveLending failed',
      );
      state = state.copyWith(
        activeLending: DashboardSection<ActiveLendingResponse>.failure(
          error,
          previousData: state.activeLending.data,
        ),
      );
    }
  }

  Future<void> _loadMaintenanceCosts() async {
    try {
      final data = await _repository.fetchMaintenanceCosts(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        maintenanceCosts: data.isEmpty
            ? DashboardSection<List<MaintenanceCostByPeriod>>.empty(data: data)
            : DashboardSection<List<MaintenanceCostByPeriod>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadMaintenanceCosts failed');
      state = state.copyWith(
        maintenanceCosts:
            DashboardSection<List<MaintenanceCostByPeriod>>.failure(
              e,
              previousData: state.maintenanceCosts.data,
            ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadMaintenanceCosts failed',
      );
      state = state.copyWith(
        maintenanceCosts:
            DashboardSection<List<MaintenanceCostByPeriod>>.failure(
              error,
              previousData: state.maintenanceCosts.data,
            ),
      );
    }
  }

  Future<void> _loadValueOverTime() async {
    try {
      final (start, end) = state.period.toDateRange();
      final data = await _repository.fetchPurchasePrice(
        start: start,
        end: end,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        valueOverTime: data.entries.isEmpty
            ? DashboardSection<ValueOverTime>.empty(data: data)
            : DashboardSection<ValueOverTime>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AnalyticsController] _loadValueOverTime failed');
      state = state.copyWith(
        valueOverTime: DashboardSection<ValueOverTime>.failure(
          e,
          previousData: state.valueOverTime.data,
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[AnalyticsController] _loadValueOverTime failed',
      );
      state = state.copyWith(
        valueOverTime: DashboardSection<ValueOverTime>.failure(
          error,
          previousData: state.valueOverTime.data,
        ),
      );
    }
  }
}
