import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import '../../settings/controllers/active_group_notifier.dart';
import 'dashboard_controller.dart' show DashboardSection;
import '../models/analytics_models.dart';
import 'analytics_repository.dart';

enum AnalyticsPeriod { oneMonth, threeMonths, sixMonths, oneYear, all }

String _isoDay(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// `start`/`end` query values for `GET /groups/statistics/purchase-price`.
///
/// Both are calendar days and the server treats `end` as inclusive, so the
/// range ends today.
@visibleForTesting
(String start, String end) analyticsDateRange(
  AnalyticsPeriod period,
  DateTime now,
) {
  final today = DateTime(now.year, now.month, now.day);
  final start = switch (period) {
    AnalyticsPeriod.oneMonth => DateTime(
      today.year,
      today.month,
      today.day - 30,
    ),
    AnalyticsPeriod.threeMonths => DateTime(
      today.year,
      today.month - 3,
      today.day,
    ),
    AnalyticsPeriod.sixMonths => DateTime(
      today.year,
      today.month - 6,
      today.day,
    ),
    AnalyticsPeriod.oneYear => DateTime(today.year - 1, today.month, today.day),
    AnalyticsPeriod.all => DateTime(2000, 1, 1),
  };
  return (_isoDay(start), _isoDay(today));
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

  /// True once any section has something to show, including data kept
  /// from a previous load while a refresh runs or after it failed.
  bool get hasAnyData => <DashboardSection<Object?>>[
    tagStats,
    locationStats,
    mostExpensive,
    warrantyExpiring,
    activeLending,
    maintenanceCosts,
    valueOverTime,
  ].any((s) => s.isRenderable || s.hasData);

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
      // Start over for a different collection instead of showing the
      // previous collection's analytics (the provider is never disposed).
      ref.watch(activeGroupIdProvider.select((id) => id));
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

  // Per-section request generations: a response is applied only when no
  // newer request for that section started meanwhile (e.g. tapping 1M then
  // 1Y quickly must not end on the 1M series) and the controller is alive.
  final Map<String, int> _generations = <String, int>{};

  int _nextGen(String section) =>
      _generations[section] = (_generations[section] ?? 0) + 1;

  bool _isCurrent(String section, int gen) =>
      mounted && _generations[section] == gen;

  Future<void> load() async {
    if (!mounted) return;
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
    if (!mounted) return;
    state = state.copyWith(isRefreshing: true);
    try {
      await load();
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> setPeriod(AnalyticsPeriod period) async {
    if (!mounted) return;
    state = state.copyWith(
      period: period,
      valueOverTime: DashboardSection<ValueOverTime>.loading(
        previousData: state.valueOverTime.data,
      ),
    );
    await _loadValueOverTime();
  }

  Future<void> reloadTagStats() async {
    if (!mounted) return;
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.loading(
        previousData: state.tagStats.data,
      ),
    );
    await _loadTagStats();
  }

  Future<void> reloadLocationStats() async {
    if (!mounted) return;
    state = state.copyWith(
      locationStats: DashboardSection<List<LocationStat>>.loading(
        previousData: state.locationStats.data,
      ),
    );
    await _loadLocationStats();
  }

  Future<void> reloadMostExpensive() async {
    if (!mounted) return;
    state = state.copyWith(
      mostExpensive: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.mostExpensive.data,
      ),
    );
    await _loadMostExpensive();
  }

  Future<void> reloadWarrantyExpiring() async {
    if (!mounted) return;
    state = state.copyWith(
      warrantyExpiring: DashboardSection<List<ItemSummary>>.loading(
        previousData: state.warrantyExpiring.data,
      ),
    );
    await _loadWarrantyExpiring();
  }

  Future<void> reloadActiveLending() async {
    if (!mounted) return;
    state = state.copyWith(
      activeLending: DashboardSection<ActiveLendingResponse>.loading(
        previousData: state.activeLending.data,
      ),
    );
    await _loadActiveLending();
  }

  Future<void> reloadMaintenanceCosts() async {
    if (!mounted) return;
    state = state.copyWith(
      maintenanceCosts: DashboardSection<List<MaintenanceCostByPeriod>>.loading(
        previousData: state.maintenanceCosts.data,
      ),
    );
    await _loadMaintenanceCosts();
  }

  Future<void> reloadValueOverTime() async {
    if (!mounted) return;
    state = state.copyWith(
      valueOverTime: DashboardSection<ValueOverTime>.loading(
        previousData: state.valueOverTime.data,
      ),
    );
    await _loadValueOverTime();
  }

  Future<void> _loadTagStats() async {
    final gen = _nextGen('_loadTagStats');
    try {
      final data = await _repository.fetchTagStats(cancelToken: _cancelToken);
      if (!_isCurrent('_loadTagStats', gen)) return;
      state = state.copyWith(
        tagStats: data.isEmpty
            ? DashboardSection<List<TagStat>>.empty(data: data)
            : DashboardSection<List<TagStat>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadTagStats', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadTagStats failed');
      state = state.copyWith(
        tagStats: DashboardSection<List<TagStat>>.failure(
          e,
          previousData: state.tagStats.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadTagStats', gen)) return;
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
    final gen = _nextGen('_loadLocationStats');
    try {
      final data = await _repository.fetchLocationStats(
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadLocationStats', gen)) return;
      state = state.copyWith(
        locationStats: data.isEmpty
            ? DashboardSection<List<LocationStat>>.empty(data: data)
            : DashboardSection<List<LocationStat>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadLocationStats', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadLocationStats failed');
      state = state.copyWith(
        locationStats: DashboardSection<List<LocationStat>>.failure(
          e,
          previousData: state.locationStats.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadLocationStats', gen)) return;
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
    final gen = _nextGen('_loadMostExpensive');
    try {
      final data = await _repository.fetchMostExpensive(
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadMostExpensive', gen)) return;
      state = state.copyWith(
        mostExpensive: data.isEmpty
            ? DashboardSection<List<ItemSummary>>.empty(data: data)
            : DashboardSection<List<ItemSummary>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadMostExpensive', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadMostExpensive failed');
      state = state.copyWith(
        mostExpensive: DashboardSection<List<ItemSummary>>.failure(
          e,
          previousData: state.mostExpensive.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadMostExpensive', gen)) return;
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
    final gen = _nextGen('_loadWarrantyExpiring');
    try {
      final data = await _repository.fetchWarrantyExpiring(
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadWarrantyExpiring', gen)) return;
      state = state.copyWith(
        warrantyExpiring: data.isEmpty
            ? DashboardSection<List<ItemSummary>>.empty(data: data)
            : DashboardSection<List<ItemSummary>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadWarrantyExpiring', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadWarrantyExpiring failed');
      state = state.copyWith(
        warrantyExpiring: DashboardSection<List<ItemSummary>>.failure(
          e,
          previousData: state.warrantyExpiring.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadWarrantyExpiring', gen)) return;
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
    final gen = _nextGen('_loadActiveLending');
    try {
      final data = await _repository.fetchActiveLending(
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadActiveLending', gen)) return;
      state = state.copyWith(
        activeLending: data.count == 0
            ? DashboardSection<ActiveLendingResponse>.empty(data: data)
            : DashboardSection<ActiveLendingResponse>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadActiveLending', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadActiveLending failed');
      state = state.copyWith(
        activeLending: DashboardSection<ActiveLendingResponse>.failure(
          e,
          previousData: state.activeLending.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadActiveLending', gen)) return;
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
    final gen = _nextGen('_loadMaintenanceCosts');
    try {
      final data = await _repository.fetchMaintenanceCosts(
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadMaintenanceCosts', gen)) return;
      state = state.copyWith(
        maintenanceCosts: data.isEmpty
            ? DashboardSection<List<MaintenanceCostByPeriod>>.empty(data: data)
            : DashboardSection<List<MaintenanceCostByPeriod>>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadMaintenanceCosts', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadMaintenanceCosts failed');
      state = state.copyWith(
        maintenanceCosts:
            DashboardSection<List<MaintenanceCostByPeriod>>.failure(
              e,
              previousData: state.maintenanceCosts.data,
            ),
      );
    } catch (error) {
      if (!_isCurrent('_loadMaintenanceCosts', gen)) return;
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
    final gen = _nextGen('_loadValueOverTime');
    try {
      final (start, end) = analyticsDateRange(state.period, DateTime.now());
      final data = await _repository.fetchPurchasePrice(
        start: start,
        end: end,
        cancelToken: _cancelToken,
      );
      if (!_isCurrent('_loadValueOverTime', gen)) return;
      state = state.copyWith(
        valueOverTime: data.entries.isEmpty
            ? DashboardSection<ValueOverTime>.empty(data: data)
            : DashboardSection<ValueOverTime>.loaded(data),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel ||
          !_isCurrent('_loadValueOverTime', gen)) {
        return;
      }
      printError(e, null, '[AnalyticsController] _loadValueOverTime failed');
      state = state.copyWith(
        valueOverTime: DashboardSection<ValueOverTime>.failure(
          e,
          previousData: state.valueOverTime.data,
        ),
      );
    } catch (error) {
      if (!_isCurrent('_loadValueOverTime', gen)) return;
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
