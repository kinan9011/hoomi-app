import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_bar_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_chart_utils.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_donut_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_lent_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_line_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_list_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_section_shell.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/maintenance_alerts_section.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    show ItemSummary;

import 'dashboard_widget_test_utils.dart';

/// The layouts every widget must survive: small phone at 2x text (LTR and
/// RTL), a regular phone in dark mode and a tablet.
const _layouts = <({double width, Locale locale, double scale, Brightness b})>[
  (width: 320, locale: Locale('en'), scale: 2.0, b: Brightness.light),
  (width: 320, locale: Locale('ar'), scale: 2.0, b: Brightness.light),
  (width: 320, locale: Locale('de'), scale: 2.0, b: Brightness.dark),
  (width: 390, locale: Locale('en'), scale: 1.0, b: Brightness.dark),
  (width: 1024, locale: Locale('de'), scale: 1.0, b: Brightness.light),
];

Future<void> _expectSurvivesLayouts(
  WidgetTester tester,
  Widget Function() build,
) async {
  for (final l in _layouts) {
    await pumpDashboardWidget(
      tester,
      build(),
      width: l.width,
      locale: l.locale,
      textScale: l.scale,
      brightness: l.b,
    );
    expectNoCollapsedText(
      tester,
      reason: 'w=${l.width} ${l.locale} x${l.scale} ${l.b}',
    );
  }
}

ItemSummary _item(int i, {num? price, DateTime? warranty}) => ItemSummary(
  id: 'item-$i',
  assetId: '$i',
  name: 'A rather long item name number $i that keeps going',
  quantity: 1,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  purchasePrice: price,
  warrantyExpires: warranty,
);

void main() {
  group('chart helpers', () {
    test('y scale survives empty, all-zero, negative and huge data', () {
      final empty = chartYScale(const []);
      expect(empty.maxY, greaterThan(empty.minY));
      expect(empty.interval, greaterThan(0));

      final zeros = chartYScale(const [0, 0, 0]);
      expect(zeros.maxY, greaterThan(zeros.minY));

      final mixed = chartYScale(const [-50, 120]);
      expect(mixed.minY, lessThanOrEqualTo(-50));
      expect(mixed.maxY, greaterThanOrEqualTo(120));

      final huge = chartYScale(const [1e12, double.infinity, double.nan]);
      expect(huge.maxY, greaterThanOrEqualTo(1e12));
      expect(huge.maxY.isFinite, isTrue);
      expect((huge.maxY - huge.minY) / huge.interval, lessThanOrEqualTo(10));
    });

    test('money format falls back on unknown currency codes', () {
      expect(analyticsMoneyFormat('de', 'EUR').format(1234.5), contains('€'));
      expect(analyticsMoneyFormat('en', null).format(3), '3.00');
      expect(() => analyticsMoneyFormat('en', '??').format(1), returnsNormally);
    });
  });

  testWidgets('collapsed-text detector flags a one-letter-per-line column', (
    tester,
  ) async {
    await pumpDashboardWidget(
      tester,
      const Row(
        children: [
          SizedBox(width: 12, child: Text('Lowest balance')),
          Expanded(child: Text('fine')),
        ],
      ),
    );
    expect(() => expectNoCollapsedText(tester), throwsA(isA<TestFailure>()));
  });

  group('AnalyticsBarCard', () {
    testWidgets('empty data renders no chart, summary says empty', (
      tester,
    ) async {
      await pumpDashboardWidget(tester, const AnalyticsBarCard(costs: []));
      expect(find.byType(BarChart), findsNothing);
      expect(
        find.bySemanticsLabel(RegExp('No maintenance costs recorded')),
        findsOneWidget,
      );
    });

    testWidgets('fills month gaps and handles a single bar / zeros', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        const AnalyticsBarCard(
          costs: [
            MaintenanceCostByPeriod(period: '2026-01', total: 0),
            MaintenanceCostByPeriod(period: '2026-04', total: 0),
          ],
        ),
      );
      final chart = tester.widget<BarChart>(find.byType(BarChart));
      // Jan..Apr = 4 bars even though only 2 periods came back.
      expect(chart.data.barGroups, hasLength(4));
      expect(chart.data.maxY, greaterThan(chart.data.minY));
      expect(tester.takeException(), isNull);

      await pumpDashboardWidget(
        tester,
        const AnalyticsBarCard(
          costs: [MaintenanceCostByPeriod(period: '2026-02', total: 42)],
        ),
      );
      expect(
        tester.widget<BarChart>(find.byType(BarChart)).data.barGroups,
        hasLength(1),
      );
    });

    testWidgets('huge values and many periods at narrow widths', (
      tester,
    ) async {
      final costs = [
        for (var i = 0; i < 48; i++)
          MaintenanceCostByPeriod(
            period:
                '${2022 + i ~/ 12}-${(i % 12 + 1).toString().padLeft(2, '0')}',
            total: i * 1e9,
          ),
      ];
      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsBarCard(costs: costs, currencyCode: 'EUR'),
      );
      expect(
        tester.widget<BarChart>(find.byType(BarChart)).data.barGroups,
        hasLength(AnalyticsBarCard.maxBars),
      );
    });
  });

  group('AnalyticsLineCard', () {
    ValueOverTime vot(List<(DateTime?, double)> points) => ValueOverTime(
      priceAtStart: 0,
      priceAtEnd: 0,
      start: null,
      end: null,
      entries: [
        for (final p in points)
          ValueOverTimeEntry(date: p.$1, value: p.$2, name: ''),
      ],
    );

    testWidgets('empty and null-dated entries render no chart', (tester) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsLineCard(data: vot([(null, 5)])),
      );
      expect(find.byType(LineChart), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a single point gets a non-zero x range', (tester) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsLineCard(data: vot([(DateTime(2026, 3, 1), 0)])),
      );
      final data = tester.widget<LineChart>(find.byType(LineChart)).data;
      expect(data.maxX, greaterThan(data.minX));
      expect(data.maxY, greaterThan(data.minY));
      expect(tester.takeException(), isNull);
    });

    testWidgets('unsorted, huge and all-zero series at narrow widths', (
      tester,
    ) async {
      final huge = vot([
        for (var i = 24; i > 0; i--) (DateTime(2024, i), i * 1e10),
      ]);
      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsLineCard(data: huge, currencyCode: 'USD'),
      );
      final spots = tester
          .widget<LineChart>(find.byType(LineChart))
          .data
          .lineBarsData
          .single
          .spots;
      expect(spots.first.x, lessThan(spots.last.x));

      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsLineCard(
          data: vot([(DateTime(2026, 1), 0), (DateTime(2026, 2), 0)]),
        ),
      );
    });
  });

  group('AnalyticsDonutCard', () {
    testWidgets('folds many categories into Other', (tester) async {
      final stats = [
        for (var i = 0; i < 12; i++)
          (name: 'Category with a long name $i', total: (i + 1) * 100.0),
      ];
      await pumpDashboardWidget(
        tester,
        AnalyticsDonutCard(stats: stats, currencyCode: 'EUR'),
      );
      final pie = tester.widget<PieChart>(find.byType(PieChart));
      expect(pie.data.sections, hasLength(AnalyticsDonutCard.maxSlices));
      expect(find.text('Other'), findsOneWidget);
      // Largest category first.
      expect(find.text('Category with a long name 11'), findsOneWidget);
      expect(find.text('Category with a long name 0'), findsNothing);

      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsDonutCard(stats: stats, currencyCode: 'EUR'),
      );
    });

    testWidgets('all-zero and negative totals draw a neutral ring', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        const AnalyticsDonutCard(
          stats: [(name: 'A', total: 0), (name: 'B', total: -20)],
        ),
      );
      final pie = tester.widget<PieChart>(find.byType(PieChart));
      expect(pie.data.sections, hasLength(1));
      expect(pie.data.sections.single.value, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('ring fits inside its box', (tester) async {
      await pumpDashboardWidget(
        tester,
        const AnalyticsDonutCard(stats: [(name: 'A', total: 10)]),
        width: 320,
      );
      final pie = tester.widget<PieChart>(find.byType(PieChart));
      final box = tester.getSize(find.byType(PieChart));
      expect(
        pie.data.centerSpaceRadius + pie.data.sections.single.radius,
        lessThanOrEqualTo(box.shortestSide / 2),
      );
    });

    testWidgets('screen-reader summary includes total and categories', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pumpDashboardWidget(
        tester,
        const AnalyticsDonutCard(
          title: 'Value by Category',
          stats: [(name: 'Tools', total: 30), (name: 'Books', total: 10)],
        ),
      );
      expect(
        find.bySemanticsLabel(
          RegExp(r'Donut chart: Value by Category, Total .*Tools .*75%'),
        ),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('AnalyticsSectionShell', () {
    testWidgets('empty status shows the message', (tester) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsSectionShell<List<int>>(
          title: 'Maintenance Costs',
          section: DashboardSection.empty(data: const []),
          builder: (_) => const Text('DATA'),
          onRetry: () {},
          emptyMessage: 'Nothing here yet',
        ),
      );
      expect(find.text('Nothing here yet'), findsOneWidget);
      expect(find.text('DATA'), findsNothing);
    });

    testWidgets('failure without data shows retry', (tester) async {
      var retries = 0;
      await pumpDashboardWidget(
        tester,
        AnalyticsSectionShell<List<int>>(
          title: 'Maintenance Costs',
          section: DashboardSection.failure('boom'),
          builder: (_) => const Text('DATA'),
          onRetry: () => retries++,
        ),
      );
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });
  });

  group('AnalyticsListCard', () {
    testWidgets('warranty badges are localized and dated by calendar day', (
      tester,
    ) async {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      await pumpDashboardWidget(
        tester,
        AnalyticsListCard(
          showRank: false,
          warrantyMode: true,
          items: [
            _item(1, warranty: today.add(const Duration(days: 3))),
            _item(2, warranty: today.subtract(const Duration(days: 2))),
            _item(3, warranty: today),
          ],
        ),
      );
      expect(find.text('3 days left'), findsOneWidget);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.text('Expires today'), findsOneWidget);
    });

    testWidgets('prices use the household currency; rows navigate', (
      tester,
    ) async {
      final visited = await pumpDashboardWidget(
        tester,
        AnalyticsListCard(
          currencyCode: 'EUR',
          items: [_item(1, price: 1299.5)],
        ),
        locale: const Locale('de'),
      );
      expect(find.textContaining('1.299,50'), findsOneWidget);
      expect(find.textContaining('€'), findsOneWidget);
      await tester.tap(find.byType(InkWell).first);
      await tester.pumpAndSettle();
      expect(visited, ['/items/item-1']);
    });

    testWidgets('ranks 10 and long badges survive narrow widths', (
      tester,
    ) async {
      final now = DateTime.now();
      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsListCard(
          currencyCode: 'USD',
          items: [for (var i = 0; i < 10; i++) _item(i, price: 1e9 * i)],
        ),
      );
      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsListCard(
          warrantyMode: true,
          showRank: false,
          items: [
            for (var i = 0; i < 3; i++)
              _item(i, warranty: now.add(Duration(days: 20 + i))),
          ],
        ),
      );
    });
  });

  group('AnalyticsLentCard', () {
    const lent = ActiveLendingResponse(
      count: 12,
      items: [
        LendingSummary(
          id: 'l1',
          itemId: 'item-9',
          borrowerName: 'Alexandra Montgomery-Smithson',
          lentDate: null,
        ),
      ],
    );

    testWidgets('failure shows a retry when one is provided', (tester) async {
      var retries = 0;
      await pumpDashboardWidget(
        tester,
        AnalyticsLentCard(
          title: 'Lent Items',
          section: DashboardSection.failure('boom'),
          onRetry: () => retries++,
        ),
      );
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });

    testWidgets('count and action survive narrow widths', (tester) async {
      await _expectSurvivesLayouts(
        tester,
        () => AnalyticsLentCard(
          title: 'Lent Items',
          section: DashboardSection.loaded(lent),
        ),
      );
    });
  });

  group('MaintenanceAlertsSection', () {
    final alerts = [
      MaintenanceAlert(
        id: 'm1',
        itemId: 'item-1',
        itemName: 'Washing machine in the basement',
        name: 'Replace the inlet filter and descale the drum',
        scheduledDate: DateTime(2020, 1, 1),
        description: 'Use the descaler under the sink.',
      ),
      const MaintenanceAlert(
        id: 'm2',
        itemId: 'item-2',
        itemName: 'Boiler',
        name: 'Annual service',
        scheduledDate: null,
      ),
    ];

    testWidgets('missing dates are localized, rows navigate', (tester) async {
      final visited = await pumpDashboardWidget(
        tester,
        MaintenanceAlertsSection(
          section: DashboardSection.loaded(alerts),
          onRetry: () {},
        ),
      );
      expect(find.text('No date'), findsOneWidget);
      expect(find.text('--'), findsNothing);
      await tester.tap(find.text('Annual service'));
      await tester.pumpAndSettle();
      expect(visited, ['/items/item-2']);
    });

    testWidgets('see all opens the maintenance module', (tester) async {
      final visited = await pumpDashboardWidget(
        tester,
        MaintenanceAlertsSection(
          section: DashboardSection.loaded(alerts),
          onRetry: () {},
        ),
      );
      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();
      expect(visited, ['/maintenance']);
    });

    testWidgets('survives narrow widths, RTL and large text', (tester) async {
      await _expectSurvivesLayouts(
        tester,
        () => MaintenanceAlertsSection(
          section: DashboardSection.loaded(alerts),
          onRetry: () {},
        ),
      );
    });
  });
}
