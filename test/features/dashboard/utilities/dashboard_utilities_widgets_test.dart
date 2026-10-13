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
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_ui_helpers.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository({
    required this.meters,
    required this.stats,
    this.fail = false,
  }) : super(Dio());

  final List<MeterOut> meters;
  final Map<String, MeterStatsOut> stats;
  final bool fail;
  final fetchedStats = <String>[];
  var fetchMetersCalls = 0;

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async {
    fetchMetersCalls++;
    if (fail) throw Exception('offline');
    return meters;
  }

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
  String? currency,
}) {
  final start = DateTime.parse('2026-01-01T00:00:00Z');
  return MeterStatsOut(
    meterId: meterId,
    currency: currency,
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

Widget _shell(
  Widget child,
  _FakeUtilitiesRepository repo, {
  String? currency = 'EUR',
  Locale locale = const Locale('en'),
  double textScale = 1,
}) {
  return ProviderScope(
    overrides: [
      utilitiesRepositoryProvider.overrideWithValue(repo),
      shoppingCurrencyProvider.overrideWithValue(currency),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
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
    overrides: [
      utilitiesRepositoryProvider.overrideWithValue(repo),
      shoppingCurrencyProvider.overrideWithValue('EUR'),
    ],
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
    expect(find.text('Cost €28.50'), findsOneWidget);
    expect(find.text('Balance +€14.20'), findsOneWidget);
    expect(find.text('Balance -€3.50'), findsOneWidget);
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

  testWidgets('consumption trend runs right to left in Arabic', (tester) async {
    final repo = _FakeUtilitiesRepository(
      meters: [_meter(id: 'meter-1', name: 'Kitchen Power')],
      stats: {'meter-1': _stats(meterId: 'meter-1')},
    );

    await tester.pumpWidget(
      _shell(const WidgetConsumptionTrend(), repo, locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    final spots = tester
        .widget<LineChart>(find.byType(LineChart))
        .data
        .lineBarsData
        .single
        .spots;
    // Oldest of the last six buckets (2) on the right, newest (7) on the left.
    expect([for (final s in spots) s.x], [0, 1, 2, 3, 4, 5]);
    expect([for (final s in spots) s.y], [7, 6, 5, 4, 3, 2]);
    expect(tester.takeException(), isNull);
  });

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
    expect(find.textContaining('Base'), findsOneWidget);
    expect(find.textContaining('Overage'), findsOneWidget);
    expect(find.textContaining('Standing'), findsOneWidget);
    expect(find.text('€28.50'), findsOneWidget); // server total, EUR household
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
    expect(find.textContaining('Last reading: '), findsNWidgets(2));
  });

  testWidgets('all four widgets share one meters + stats fetch', (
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

    await tester.pumpWidget(
      _shell(
        const Column(
          children: [
            WidgetMeterSummary(),
            WidgetConsumptionTrend(),
            WidgetCostBreakdown(),
            WidgetIngestionHealth(),
          ],
        ),
        repo,
      ),
    );
    await tester.pumpAndSettle();

    expect(repo.fetchMetersCalls, 1);
    expect(repo.fetchedStats, ['meter-1', 'meter-2']);
  });

  testWidgets('amounts use the household currency', (tester) async {
    final repo = _FakeUtilitiesRepository(
      meters: [_meter(id: 'meter-1', name: 'Kitchen Power')],
      stats: {'meter-1': _stats(meterId: 'meter-1')},
    );

    await tester.pumpWidget(
      _shell(const WidgetMeterSummary(), repo, currency: 'USD'),
    );
    await tester.pumpAndSettle();

    expect(find.text(r'Cost $28.50'), findsOneWidget);
    expect(find.textContaining('€'), findsNothing);
  });

  testWidgets('amounts use the meter stats currency when sent (D9)', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository(
      meters: [_meter(id: 'meter-1', name: 'Kitchen Power')],
      stats: {'meter-1': _stats(meterId: 'meter-1', currency: 'USD')},
    );

    await tester.pumpWidget(_shell(const WidgetMeterSummary(), repo));
    await tester.pumpAndSettle();

    expect(find.text(r'Cost $28.50'), findsOneWidget);
    expect(find.textContaining('€'), findsNothing);
  });

  testWidgets('empty state offers to add a meter', (tester) async {
    final repo = _FakeUtilitiesRepository(meters: const [], stats: const {});

    await tester.pumpWidget(_shell(const WidgetMeterSummary(), repo));
    await tester.pumpAndSettle();

    expect(find.text('No meters yet'), findsOneWidget);
    expect(find.text('Add Meter'), findsOneWidget);
  });

  testWidgets('error state offers a retry', (tester) async {
    final repo = _FakeUtilitiesRepository(
      meters: const [],
      stats: const {},
      fail: true,
    );

    await tester.pumpWidget(_shell(const WidgetIngestionHealth(), repo));
    await tester.pumpAndSettle();

    expect(find.text('Could not load utilities. Pull to refresh.'), findsOne);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(repo.fetchMetersCalls, 2);
  });

  for (final locale in const [Locale('en'), Locale('ar'), Locale('de')]) {
    testWidgets(
      'utilities widgets fit 320px at 200% text (${locale.languageCode})',
      (tester) async {
        tester.view.physicalSize = const Size(320, 4000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final repo = _FakeUtilitiesRepository(
          meters: [
            _meter(
              id: 'meter-1',
              name: 'Main building electricity meter in the basement',
              lastReadingAt: DateTime.now().subtract(const Duration(days: 3)),
            ),
            _meter(id: 'meter-2', name: 'Garden Water', type: MeterType.water),
          ],
          stats: {
            'meter-1': _stats(meterId: 'meter-1', total: 123456.78),
            'meter-2': _stats(meterId: 'meter-2', balance: -3.5),
          },
        );

        await tester.pumpWidget(
          _shell(
            const Column(
              children: [
                WidgetMeterSummary(),
                WidgetConsumptionTrend(),
                WidgetCostBreakdown(),
                WidgetIngestionHealth(),
              ],
            ),
            repo,
            locale: locale,
            textScale: 2,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Every meter-name label keeps a usable width: a collapsed row
        // rendered it one letter per line (~20px wide).
        final names = find.text(
          'Main building electricity meter in the basement',
          skipOffstage: false,
        );
        expect(names, findsWidgets);
        for (var i = 0; i < names.evaluate().length; i++) {
          final size = tester.getSize(names.at(i));
          expect(size.width, greaterThan(90));
        }
      },
    );
  }
}
