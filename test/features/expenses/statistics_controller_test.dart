import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/statistics_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  const query = StatsQuery(
    startTime: '1700000000000',
    endTime: '1730000000000',
    granularity: StatsGranularity.monthly,
  );

  group('StatisticsState', () {
    test('initial has idle status + empty lists', () {
      const s = StatisticsState.initial();
      expect(s.status, StatisticsSectionStatus.idle);
      expect(s.categories, isEmpty);
      expect(s.monthly, isEmpty);
      expect(s.assetTrends, isEmpty);
      expect(s.sankey, isEmpty);
      expect(s.heatmap, isEmpty);
      expect(s.amounts, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = StatisticsState.initial();
      final next = s.copyWith(
        status: StatisticsSectionStatus.loading,
        monthly: const [
          MonthlyTrendRow(month: '2026-01', income: '0', expense: '0'),
        ],
      );
      expect(next.status, StatisticsSectionStatus.loading);
      expect(next.monthly, hasLength(1));
      expect(next.categories, isEmpty);
    });

    test('copyWith clearError wipes error', () {
      final s = const StatisticsState.initial().copyWith(
        status: StatisticsSectionStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('StatisticsController.load', () {
    test('populates all 6 sections from the repository', () async {
      final repo = _FakeRepo(
        categories: const [
          CategoryStatRow(
            categoryId: 'c1',
            categoryName: 'Food',
            color: '#F44336',
            amount: '100',
            currency: 'EUR',
          ),
        ],
        monthly: const [
          MonthlyTrendRow(month: '2026-01', income: '200', expense: '150'),
        ],
        assetTrends: const [
          AssetTrendPoint(date: '2026-05-17', accountId: 'a1', balance: '500'),
        ],
        sankey: const [
          SankeyFlowRow(source: 'Salary', target: 'Food', value: '100'),
        ],
        heatmap: const [
          HeatmapDayRow(date: '2026-05-17', count: 3, amount: '50'),
        ],
        amounts: const [
          AmountsQueryRow(
            dimensionId: 'd1',
            dimensionName: 'Food',
            totalIncome: '0',
            totalExpense: '100',
            net: '-100',
            transactionCount: 5,
          ),
        ],
      );
      final controller = StatisticsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load(query);
      expect(controller.state.status, StatisticsSectionStatus.loaded);
      expect(controller.state.categories, hasLength(1));
      expect(controller.state.monthly, hasLength(1));
      expect(controller.state.assetTrends, hasLength(1));
      expect(controller.state.sankey, hasLength(1));
      expect(controller.state.heatmap, hasLength(1));
      expect(controller.state.amounts, hasLength(1));
      expect(controller.state.lastQuery, query);
    });

    test('error from any section rolls the whole state to error', () async {
      final repo = _FakeRepo(error: 'boom');
      final controller = StatisticsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load(query);
      expect(controller.state.status, StatisticsSectionStatus.error);
      expect(controller.state.error, isNotNull);
    });

    test(
      'setAmountsGroupBy triggers a refetch of only the amounts list',
      () async {
        final repo = _FakeRepo(
          amounts: const [
            AmountsQueryRow(
              dimensionId: 'd1',
              dimensionName: 'Food',
              totalIncome: '0',
              totalExpense: '100',
              net: '-100',
              transactionCount: 5,
            ),
          ],
        );
        final controller = StatisticsController(
          repository: repo,
          cancelToken: CancelToken(),
        );
        await controller.load(query);
        expect(repo.amountsCalls, 1);
        controller.setAmountsGroupBy(AmountsGroupBy.tag);
        // Give microtask queue a chance to drain the refetch.
        await Future<void>.delayed(Duration.zero);
        expect(repo.amountsCalls, 2);
        expect(repo.lastGroupBy, AmountsGroupBy.tag);
      },
    );
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo({
    this.categories = const [],
    this.monthly = const [],
    this.assetTrends = const [],
    this.sankey = const [],
    this.heatmap = const [],
    this.amounts = const [],
    this.error,
  }) : super(Dio());

  final List<CategoryStatRow> categories;
  final List<MonthlyTrendRow> monthly;
  final List<AssetTrendPoint> assetTrends;
  final List<SankeyFlowRow> sankey;
  final List<HeatmapDayRow> heatmap;
  final List<AmountsQueryRow> amounts;
  final Object? error;
  final List<AmountsQueryRow> Function(StatsQuery, AmountsGroupBy)?
  // ponytail: dart fix --apply removed constructor param that initialized this
  // final field, leaving it uninitialized. Default null keeps compile + tests.
  amountsBuilder = null;

  int amountsCalls = 0;
  AmountsGroupBy lastGroupBy = AmountsGroupBy.category;
  StatsQuery? lastAmountsQuery;

  @override
  Future<List<CategoryStatRow>> fetchStatsCategories(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return List<CategoryStatRow>.unmodifiable(categories);
  }

  @override
  Future<List<MonthlyTrendRow>> fetchStatsMonthly(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return List<MonthlyTrendRow>.unmodifiable(monthly);
  }

  @override
  Future<List<AssetTrendPoint>> fetchStatsAssetTrends(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return List<AssetTrendPoint>.unmodifiable(assetTrends);
  }

  @override
  Future<List<SankeyFlowRow>> fetchStatsSankey(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return List<SankeyFlowRow>.unmodifiable(sankey);
  }

  @override
  Future<List<HeatmapDayRow>> fetchStatsHeatmap(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return List<HeatmapDayRow>.unmodifiable(heatmap);
  }

  @override
  Future<List<AmountsQueryRow>> fetchStatsAmounts(
    StatsQuery query, {
    AmountsGroupBy groupBy = AmountsGroupBy.category,
    CancelToken? cancelToken,
  }) async {
    amountsCalls++;
    lastGroupBy = groupBy;
    lastAmountsQuery = query;
    if (error != null) throw error!;
    if (amountsBuilder != null) {
      return List<AmountsQueryRow>.unmodifiable(
        amountsBuilder!(query, groupBy),
      );
    }
    return List<AmountsQueryRow>.unmodifiable(amounts);
  }
}
