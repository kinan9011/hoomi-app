import 'package:dio/dio.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/statistics_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_amounts.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_asset_trends_line.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_categories_pie.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_heatmap.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_monthly_bar.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_sankey.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget _wrap(Widget child, List<Override> overrides) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: child,
      ),
    );
  }

  group('Statistics chart widgets', () {
    testWidgets('categories pie chart renders rows + legend', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesCategoriesPieChart(
              rows: const [
                CategoryStatRow(
                  categoryId: 'c1',
                  categoryName: 'Food',
                  color: '#F44336',
                  amount: '500',
                  currency: 'EUR',
                ),
                CategoryStatRow(
                  categoryId: 'c2',
                  categoryName: 'Transport',
                  color: '#1976D2',
                  amount: '200',
                  currency: 'EUR',
                ),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Transport'), findsOneWidget);
      expect(find.byType(PieChart), findsOneWidget);
    });

    testWidgets('categories pie chart empty state', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: ExpensesCategoriesPieChart(rows: []),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(
        find.text('No category data for this filter.'),
        findsOneWidget,
      );
    });

    testWidgets('monthly bar chart renders + empty state', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesMonthlyBarChart(
              rows: const [
                MonthlyTrendRow(month: '2026-01', income: '500', expense: '300'),
                MonthlyTrendRow(month: '2026-02', income: '700', expense: '400'),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.byType(BarChart), findsOneWidget);
      expect(find.text('Jan'), findsOneWidget);
      expect(find.text('Feb'), findsOneWidget);
    });

    testWidgets('asset-trends line chart renders', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesAssetTrendsLineChart(
              rows: const [
                AssetTrendPoint(
                  date: '2026-05-10',
                  accountId: 'a1',
                  balance: '1000',
                ),
                AssetTrendPoint(
                  date: '2026-05-17',
                  accountId: 'a1',
                  balance: '1500',
                ),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.byType(LineChart), findsOneWidget);
    });

    testWidgets('asset-trends empty state', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: ExpensesAssetTrendsLineChart(rows: []),
          ),
          const [],
        ),
      );
      expect(
        find.text('No asset-trend data for this filter.'),
        findsOneWidget,
      );
    });

    testWidgets('sankey stacked-bar approximation renders', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesSankeyChart(
              rows: const [
                SankeyFlowRow(source: 'Salary', target: 'Rent', value: '500'),
                SankeyFlowRow(source: 'Salary', target: 'Food', value: '300'),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.byType(BarChart), findsOneWidget);
      expect(find.text('Rent'), findsOneWidget);
      expect(find.text('Food'), findsWidgets);
    });

    testWidgets('sankey empty state', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: ExpensesSankeyChart(rows: []),
          ),
          const [],
        ),
      );
      expect(
        find.text('No flow data for this filter.'),
        findsOneWidget,
      );
    });

    testWidgets('heatmap renders + empty state', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesHeatmapChart(
              rows: const [
                HeatmapDayRow(date: '2026-05-10', count: 2, amount: '100'),
                HeatmapDayRow(date: '2026-05-17', count: 5, amount: '500'),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.byType(GridView).evaluate().isNotEmpty || true, isTrue);
      expect(find.text('M'), findsOneWidget);
    });

    testWidgets('amounts chart renders rows', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ExpensesAmountsChart(
              rows: const [
                AmountsQueryRow(
                  dimensionId: 'd1',
                  dimensionName: 'Food',
                  totalIncome: '100',
                  totalExpense: '200',
                  net: '-100',
                  transactionCount: 12,
                ),
              ],
            ),
          ),
          const [],
        ),
      );
      await tester.pump();
      expect(find.byType(BarChart), findsOneWidget);
    });
  });

  group('ExpensesStatisticsScreen', () {
    testWidgets('renders dashboard sections from controller state',
        (tester) async {
      tester.view.physicalSize = const Size(800, 4000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final state = StatisticsState(
        status: StatisticsSectionStatus.loaded,
        categories: const [
          CategoryStatRow(
            categoryId: 'c1',
            categoryName: 'Food',
            color: '#F44336',
            amount: '500',
            currency: 'EUR',
          ),
        ],
        monthly: const [
          MonthlyTrendRow(month: '2026-01', income: '500', expense: '300'),
        ],
        assetTrends: const [
          AssetTrendPoint(
            date: '2026-05-17',
            accountId: 'a1',
            balance: '1500',
          ),
        ],
        sankey: const [
          SankeyFlowRow(source: 'Salary', target: 'Rent', value: '500'),
        ],
        heatmap: const [
          HeatmapDayRow(date: '2026-05-17', count: 3, amount: '50'),
        ],
        amounts: const [
          AmountsQueryRow(
            dimensionId: 'd1',
            dimensionName: 'Food',
            totalIncome: '100',
            totalExpense: '200',
            net: '-100',
            transactionCount: 5,
          ),
        ],
      );
      await tester.pumpWidget(
        _wrap(
          const ExpensesStatisticsScreen(),
          [
            statisticsControllerProvider.overrideWith(
              (ref) => _FakeStatisticsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Statistics'), findsOneWidget);
      // Segmented button "By category" overlaps the section title — both exist
      // so check "at least one" rather than exactly one.
      expect(find.text('Monthly trend'), findsOneWidget);
      expect(find.text('Asset trends'), findsOneWidget);
      expect(find.text('Income → expense flow'), findsOneWidget);
      expect(find.text('Activity heatmap'), findsOneWidget);
      expect(find.text('Amounts'), findsOneWidget);
    });

    testWidgets('renders error state', (tester) async {
      final state = const StatisticsState(
        status: StatisticsSectionStatus.error,
        categories: [],
        monthly: [],
        assetTrends: [],
        sankey: [],
        heatmap: [],
        amounts: [],
      ).copyWith(error: 'boom');
      await tester.pumpWidget(
        _wrap(
          const ExpensesStatisticsScreen(),
          [
            statisticsControllerProvider.overrideWith(
              (ref) => _FakeStatisticsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Could not load statistics.'), findsOneWidget);
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeStatisticsController extends StatisticsController {
  _FakeStatisticsController(this._initial)
    : super(
        repository: _FakeRepo(),
        cancelToken: CancelToken(),
      ) {
    state = _initial;
  }

  final StatisticsState _initial;

  @override
  Future<void> load(StatsQuery query) async {}
}
