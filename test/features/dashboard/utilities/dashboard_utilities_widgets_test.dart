import 'package:dio/dio.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/registry.dart';
import 'package:hoomi_app/features/dashboard/utilities/widget_consumption_trend.dart';
import 'package:hoomi_app/features/dashboard/utilities/widget_cost_breakdown.dart';
import 'package:hoomi_app/features/dashboard/utilities/widget_ingestion_health.dart';
import 'package:hoomi_app/features/dashboard/utilities/widget_meter_summary.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository({required this.meters, required this.stats})
    : super(Dio());

  final List<MeterOut> meters;
  final Map<String, MeterStatsOut> stats;
  final fetchedStats = <String>[];

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async =>
      meters;

  @override
  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    fetchedStats.add(meterId);
    return stats[meterId]!;
  }
}

MeterOut _meter({
  required String id,
  required String name,
  MeterType type = MeterType.electricity,
  DateTime? lastReadingAt,
}) {
  return MeterOut(
    id: id,
    groupId: 'g1',
    name: name,
    type: type,
    unit: type == MeterType.water ? 'm³' : 'kWh',
    lastReadingAt: lastReadingAt,
  );
}

MeterStatsOut _stats({
  required String meterId,
  double balance = 14.2,
  double total = 28.5,
  double base = 20,
  double overage = 5,
  double standing = 3.5,
  List<double> buckets = const [1, 2, 3, 4, 5, 6, 7],
}) {
  final start = DateTime.parse('2026-01-01T00:00:00Z');
  return MeterStatsOut(
    meterId: meterId,
    periodStart: start,
    periodEnd: start.add(const Duration(days: 30)),
    consumed: buckets.fold(0, (sum, v) => sum + v),
    costToDate: CostResult(
      baseCost: base,
      overageCost: overage,
      standingCost: standing,
      total: total,
    ),
    balance: balance,
    timeSeries: [
      for (var i = 0; i < buckets.length; i++)
        TimeSeriesBucket(
          at: start.add(Duration(days: i)),
          consumption: buckets[i],
        ),
    ],
  );
}

Widget _shell(Widget child, _FakeUtilitiesRepository repo) {
  return ProviderScope(
    overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

Widget _routerShell(Widget child, _FakeUtilitiesRepository repo) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            Scaffold(body: SingleChildScrollView(child: child)),
      ),
      GoRoute(
        path: '/utilities/meters/:id',
        builder: (context, state) =>
            Text('/utilities/meters/${state.pathParameters['id']}'),
      ),
    ],
  );
  return ProviderScope(
    overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

void main() {
  test('utilities dashboard registry mirrors module dashboard block', () {
    expect(utilitiesDashboardModule.component, 'Dashboard/Utilities.vue');
    expect(utilitiesDashboardModule.label, 'Energy & Utilities');
    expect(utilitiesDashboardModule.order, 23);
    expect(utilitiesDashboardModule.cols, 4);
    expect(utilitiesDashboardModule.section, 'main');
    expect(utilitiesDashboardWidgets.map((entry) => entry.id), [
      'utilities.meterSummary',
      'utilities.consumptionTrend',
      'utilities.costBreakdown',
      'utilities.ingestionHealth',
    ]);
    expect(utilitiesDashboardWidgets[0].builder(), isA<WidgetMeterSummary>());
    expect(
      utilitiesDashboardWidgets[1].builder(),
      isA<WidgetConsumptionTrend>(),
    );
    expect(utilitiesDashboardWidgets[2].builder(), isA<WidgetCostBreakdown>());
    expect(
      utilitiesDashboardWidgets[3].builder(),
      isA<WidgetIngestionHealth>(),
    );
  });

  testWidgets('meter summary lists stats and opens meter detail', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository(
      meters: [
        _meter(id: 'meter-1', name: 'Kitchen Power'),
        _meter(id: 'meter-2', name: 'Garden Water', type: MeterType.water),
      ],
      stats: {
        'meter-1': _stats(meterId: 'meter-1'),
        'meter-2': _stats(meterId: 'meter-2', balance: -3.5, total: 12),
      },
    );

    await tester.pumpWidget(_routerShell(const WidgetMeterSummary(), repo));
    await tester.pumpAndSettle();

    expect(find.text('Kitchen Power'), findsOneWidget);
    expect(find.text('Electricity'), findsOneWidget);
    expect(find.textContaining('28.50'), findsOneWidget);
    expect(find.textContaining('+14.20'), findsOneWidget);
    expect(find.text('On track'), findsOneWidget);
    expect(repo.fetchedStats, ['meter-1', 'meter-2']);

    await tester.tap(find.text('Kitchen Power'));
    await tester.pumpAndSettle();

    expect(find.text('/utilities/meters/meter-1'), findsOneWidget);
  });

  testWidgets(
    'consumption trend renders one sparkline using last six buckets',
    (tester) async {
      final repo = _FakeUtilitiesRepository(
        meters: [_meter(id: 'meter-1', name: 'Kitchen Power')],
        stats: {'meter-1': _stats(meterId: 'meter-1')},
      );

      await tester.pumpWidget(_shell(const WidgetConsumptionTrend(), repo));
      await tester.pumpAndSettle();

      final chart = tester.widget<LineChart>(find.byType(LineChart));
      final spots = chart.data.lineBarsData.single.spots;
      expect(spots.length, 6);
      expect(spots.first.y, 2);
      expect(spots.last.y, 7);
    },
  );

  testWidgets('cost breakdown renders selector, doughnut, total and legend', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository(
      meters: [
        _meter(id: 'meter-1', name: 'Kitchen Power'),
        _meter(id: 'meter-2', name: 'Garden Water', type: MeterType.water),
      ],
      stats: {
        'meter-1': _stats(meterId: 'meter-1'),
        'meter-2': _stats(meterId: 'meter-2'),
      },
    );

    await tester.pumpWidget(_shell(const WidgetCostBreakdown(), repo));
    await tester.pumpAndSettle();

    expect(find.byType(DropdownButton<String>), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Base'), findsOneWidget);
    expect(find.text('Overage'), findsOneWidget);
    expect(find.text('Standing'), findsOneWidget);
    expect(
      tester.widget<PieChart>(find.byType(PieChart)).data.sections.length,
      3,
    );
  });

  testWidgets('ingestion health marks fresh and stale meters', (tester) async {
    final now = DateTime.now();
    final repo = _FakeUtilitiesRepository(
      meters: [
        _meter(
          id: 'meter-1',
          name: 'Kitchen Power',
          lastReadingAt: now.subtract(const Duration(hours: 2)),
        ),
        _meter(
          id: 'meter-2',
          name: 'Garden Water',
          type: MeterType.water,
          lastReadingAt: now.subtract(const Duration(hours: 30)),
        ),
      ],
      stats: {
        'meter-1': _stats(meterId: 'meter-1'),
        'meter-2': _stats(meterId: 'meter-2'),
      },
    );

    await tester.pumpWidget(_shell(const WidgetIngestionHealth(), repo));
    await tester.pumpAndSettle();

    expect(find.text('Fresh'), findsOneWidget);
    expect(find.text('Stale > 24h'), findsOneWidget);
    expect(find.text('Last reading'), findsNWidgets(2));
  });
}
