import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';
import 'format_preferences_controller.dart';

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
      // Phase 21 (v2.3): read fiscalYearStart from format preferences and
      // forward it to `/statistics/monthly`. The reader is a closure so
      // the controller receives a fresh value on every query.
      return StatisticsController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        fiscalYearReader: () =>
            ref
                .read(formatPreferencesControllerProvider)
                .preferences
                ?.fiscalYearStart ??
            0,
      );
    });

/// Account id → name for the asset-trends legend. One `/accounts` call —
/// lighter than `accountListControllerProvider`, which also fans out to every
/// account's live-balance endpoint. Failures degrade to an empty map (the
/// legend then shows short ids).
final statisticsAccountNamesProvider =
    FutureProvider.autoDispose<Map<String, String>>((ref) async {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      try {
        final accounts = await ref
            .read(expensesRepositoryProvider)
            .fetchAccounts(cancelToken: cancelToken);
        return {for (final a in accounts) a.id: a.name};
      } catch (error) {
        printError(error, null, '[Statistics] account names load failed');
        return const {};
      }
    });

// ─── Controller ──────────────────────────────────────────────────────────────

class StatisticsController extends StateNotifier<StatisticsState> {
  StatisticsController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    int Function()? fiscalYearReader,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _fiscalYearReader = fiscalYearReader,
       super(const StatisticsState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  /// Phase 21 (v2.3): injected so tests can supply a known fiscal year
  /// without wiring up a full Riverpod container. In production this is
  /// wired by the provider to read `formatPreferencesControllerProvider`.
  final int Function()? _fiscalYearReader;

  int get _fiscalYearStart => _fiscalYearReader?.call() ?? 0;

  StatsQuery _withFiscalYear(StatsQuery q) {
    final fys = _fiscalYearStart;
    if (fys == q.fiscalYearStart) return q;
    return q.copyWith(fiscalYearStart: fys);
  }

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
    final generation = _loadGeneration;
    final groupBy = _groupBy;
    try {
      final amounts = await _repository.fetchStatsAmounts(
        _withFiscalYear(query),
        groupBy: groupBy,
        cancelToken: _cancelToken,
      );
      // Drop the response if a newer load / groupBy switch superseded it —
      // otherwise a slow reply would paint the wrong grouping.
      if (!mounted || generation != _loadGeneration || groupBy != _groupBy) {
        return;
      }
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

  /// Bumped on every [load]; responses from an older generation are ignored
  /// so quickly changing the filter can't leave stale charts on screen.
  int _loadGeneration = 0;

  /// Fan out to all 6 endpoints in parallel. One failure rolls the whole
  /// dashboard into the error state — partial data would be confusing for
  /// the user (they'd see some charts but not others for the same query).
  Future<void> load(StatsQuery query) async {
    // Phase 21 (v2.3): inject fiscalYearStart from format preferences so
    // `/statistics/monthly` produces fiscal-year buckets.
    final effective = _withFiscalYear(query);
    final generation = ++_loadGeneration;
    state = state.copyWith(
      status: StatisticsSectionStatus.loading,
      clearError: true,
      lastQuery: effective,
    );
    try {
      final results = await Future.wait(<Future<Object?>>[
        _repository.fetchStatsCategories(effective, cancelToken: _cancelToken),
        _repository.fetchStatsMonthly(effective, cancelToken: _cancelToken),
        _repository.fetchStatsAssetTrends(effective, cancelToken: _cancelToken),
        _repository.fetchStatsSankey(effective, cancelToken: _cancelToken),
        _repository.fetchStatsHeatmap(effective, cancelToken: _cancelToken),
        _repository.fetchStatsAmounts(
          effective,
          groupBy: _groupBy,
          cancelToken: _cancelToken,
        ),
      ]);
      if (!mounted || generation != _loadGeneration) return;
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
      if (!mounted || generation != _loadGeneration) return;
      printError(error, null, '[StatisticsController] load failed');
      state = state.copyWith(
        status: StatisticsSectionStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted || generation != _loadGeneration) return;
      printError(error, null, '[StatisticsController] load failed');
      state = state.copyWith(
        status: StatisticsSectionStatus.error,
        error: error,
      );
    }
  }
}
