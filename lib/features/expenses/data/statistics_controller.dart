import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum StatisticsSectionStatus { idle, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

/// Aggregated state for the 6-chart statistics dashboard. The dashboard makes
/// a single `load(query)` round-trip; the UI branches per section.
class StatisticsState {
  const StatisticsState({
    required this.status,
    required this.categories,
    required this.monthly,
    required this.assetTrends,
    required this.sankey,
    required this.heatmap,
    required this.amounts,
    this.lastQuery,
    this.error,
  });

  const StatisticsState.initial()
    : status = StatisticsSectionStatus.idle,
      categories = const <CategoryStatRow>[],
      monthly = const <MonthlyTrendRow>[],
      assetTrends = const <AssetTrendPoint>[],
      sankey = const <SankeyFlowRow>[],
      heatmap = const <HeatmapDayRow>[],
      amounts = const <AmountsQueryRow>[],
      lastQuery = null,
      error = null;

  final StatisticsSectionStatus status;
  final List<CategoryStatRow> categories;
  final List<MonthlyTrendRow> monthly;
  final List<AssetTrendPoint> assetTrends;
  final List<SankeyFlowRow> sankey;
  final List<HeatmapDayRow> heatmap;
  final List<AmountsQueryRow> amounts;
  final StatsQuery? lastQuery;
  final Object? error;

  StatisticsState copyWith({
    StatisticsSectionStatus? status,
    List<CategoryStatRow>? categories,
    List<MonthlyTrendRow>? monthly,
    List<AssetTrendPoint>? assetTrends,
    List<SankeyFlowRow>? sankey,
    List<HeatmapDayRow>? heatmap,
    List<AmountsQueryRow>? amounts,
    StatsQuery? lastQuery,
    Object? error,
    bool clearError = false,
  }) {
    return StatisticsState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      monthly: monthly ?? this.monthly,
      assetTrends: assetTrends ?? this.assetTrends,
      sankey: sankey ?? this.sankey,
      heatmap: heatmap ?? this.heatmap,
      amounts: amounts ?? this.amounts,
      lastQuery: lastQuery ?? this.lastQuery,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final statisticsControllerProvider =
    StateNotifierProvider<StatisticsController, StatisticsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return StatisticsController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

// ─── Controller ──────────────────────────────────────────────────────────────

class StatisticsController extends StateNotifier<StatisticsState> {
  StatisticsController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const StatisticsState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  /// Default groupBy for `/statistics/amounts`. Mutable via [setAmountsGroupBy].
  AmountsGroupBy _groupBy = AmountsGroupBy.category;

  AmountsGroupBy get amountsGroupBy => _groupBy;

  void setAmountsGroupBy(AmountsGroupBy groupBy) {
    if (_groupBy == groupBy) return;
    _groupBy = groupBy;
    final query = state.lastQuery;
    if (query != null) {
      // Refetch only the amounts section to keep the other 5 lists untouched.
      _refetchAmounts(query);
    }
  }

  Future<void> _refetchAmounts(StatsQuery query) async {
    try {
      final amounts = await _repository.fetchStatsAmounts(
        query,
        groupBy: _groupBy,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(amounts: amounts);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[StatisticsController] amounts-groupBy refetch failed',
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[StatisticsController] amounts-groupBy refetch failed',
      );
    }
  }

  /// Fan out to all 6 endpoints in parallel. One failure rolls the whole
  /// dashboard into the error state — partial data would be confusing for
  /// the user (they'd see some charts but not others for the same query).
  Future<void> load(StatsQuery query) async {
    state = state.copyWith(
      status: StatisticsSectionStatus.loading,
      clearError: true,
      lastQuery: query,
    );
    try {
      final results = await Future.wait(<Future<Object?>>[
        _repository.fetchStatsCategories(query, cancelToken: _cancelToken),
        _repository.fetchStatsMonthly(query, cancelToken: _cancelToken),
        _repository.fetchStatsAssetTrends(query, cancelToken: _cancelToken),
        _repository.fetchStatsSankey(query, cancelToken: _cancelToken),
        _repository.fetchStatsHeatmap(query, cancelToken: _cancelToken),
        _repository.fetchStatsAmounts(
          query,
          groupBy: _groupBy,
          cancelToken: _cancelToken,
        ),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        status: StatisticsSectionStatus.loaded,
        categories: results[0] as List<CategoryStatRow>,
        monthly: results[1] as List<MonthlyTrendRow>,
        assetTrends: results[2] as List<AssetTrendPoint>,
        sankey: results[3] as List<SankeyFlowRow>,
        heatmap: results[4] as List<HeatmapDayRow>,
        amounts: results[5] as List<AmountsQueryRow>,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[StatisticsController] load failed');
      state = state.copyWith(
        status: StatisticsSectionStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[StatisticsController] load failed');
      state = state.copyWith(
        status: StatisticsSectionStatus.error,
        error: error,
      );
    }
  }
}
