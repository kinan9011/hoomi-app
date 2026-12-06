import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_bar_card.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_chart_utils.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/analytics_line_card.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import 'dashboard_widget_test_utils.dart';

const _ar = Locale('ar');
const _en = Locale('en');

ValueOverTime _vot(List<(DateTime, double)> points) => ValueOverTime(
  priceAtStart: 0,
  priceAtEnd: 0,
  start: null,
  end: null,
  entries: [
    for (final p in points)
      ValueOverTimeEntry(date: p.$1, value: p.$2, name: ''),
  ],
);

final _series = _vot([
  (DateTime(2026, 3, 1), 30),
  (DateTime(2026, 1, 1), 10), // unsorted on purpose
  (DateTime(2026, 2, 1), 20),
]);

const _costs = [
  MaintenanceCostByPeriod(period: '2026-01', total: 10),
  MaintenanceCostByPeriod(period: '2026-02', total: 20),
  MaintenanceCostByPeriod(period: '2026-03', total: 30),
];

/// Horizontal center of the chart axis label showing [text].
double _labelX(WidgetTester tester, String text) => tester
    .getCenter(
      find.descendant(
        of: find.byType(ChartAxisLabel),
        matching: find.text(text),
      ),
    )
    .dx;

void _expectValueAxis(FlTitlesData titles, {required bool onRight}) {
  expect(titles.rightTitles.sideTitles.showTitles, onRight);
  expect(titles.leftTitles.sideTitles.showTitles, !onRight);
  expect(titles.bottomTitles.sideTitles.showTitles, isTrue);
}

void main() {
  test('mirrorChartX maps the range onto itself, reversed', () {
    expect(mirrorChartX(0, 0, 10), 10);
    expect(mirrorChartX(10, 0, 10), 0);
    expect(mirrorChartX(3, 2, 8), 7);
  });

  group('AnalyticsLineCard direction', () {
    testWidgets('LTR: oldest point on the left, value axis on the left', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsLineCard(data: _series),
        locale: _en,
      );
      final data = tester.widget<LineChart>(find.byType(LineChart)).data;
      final spots = data.lineBarsData.single.spots;
      expect([for (final s in spots) s.y], [10, 20, 30]);
      expect(spots.first.x, data.minX);
      expect(spots.last.x, data.maxX);
      expect(spots.first.x, DateTime(2026, 1).millisecondsSinceEpoch);
      _expectValueAxis(data.titlesData, onRight: false);

      final zero = NumberFormat.compact(locale: 'en').format(0);
      final chartCenter = tester.getCenter(find.byType(LineChart)).dx;
      expect(_labelX(tester, zero), lessThan(chartCenter));
    });

    testWidgets('RTL: oldest point on the right, value axis on the right', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsLineCard(data: _series),
        locale: _ar,
      );
      final data = tester.widget<LineChart>(find.byType(LineChart)).data;
      final spots = data.lineBarsData.single.spots;
      // Still ascending in x, but newest first: time runs right → left.
      expect([for (final s in spots) s.y], [30, 20, 10]);
      expect(spots.first.x, lessThan(spots.last.x));
      expect(spots.last.x, data.maxX); // the first (oldest) point
      expect(spots.first.x, data.minX); // the latest point
      // The middle point mirrors onto itself only when evenly spaced; check
      // it maps back to its own date.
      final feb = DateTime(2026, 2).millisecondsSinceEpoch.toDouble();
      expect(spots[1].x, mirrorChartX(feb, data.minX, data.maxX));
      _expectValueAxis(data.titlesData, onRight: true);

      final zero = NumberFormat.compact(locale: 'ar').format(0);
      final chartCenter = tester.getCenter(find.byType(LineChart)).dx;
      expect(_labelX(tester, zero), greaterThan(chartCenter));

      // Bottom labels follow the mirrored x: January sits right of March.
      final format = DateFormat.MMMd('ar');
      expect(
        _labelX(tester, format.format(DateTime(2026, 1, 1))),
        greaterThan(_labelX(tester, format.format(DateTime(2026, 3, 1)))),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('RTL fits 320px at 200% text', (tester) async {
      await pumpDashboardWidget(
        tester,
        AnalyticsLineCard(data: _series, currencyCode: 'EUR'),
        locale: _ar,
        width: 320,
        textScale: 2,
      );
      expectNoCollapsedText(tester, reason: 'ar 320 x2');
    });
  });

  group('AnalyticsBarCard direction', () {
    testWidgets('LTR: January in the left-most slot, axis on the left', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        const AnalyticsBarCard(costs: _costs),
        locale: _en,
      );
      final data = tester.widget<BarChart>(find.byType(BarChart)).data;
      expect([for (final g in data.barGroups) g.x], [0, 1, 2]);
      expect(
        [for (final g in data.barGroups) g.barRods.single.toY],
        [10, 20, 30],
      );
      _expectValueAxis(data.titlesData, onRight: false);

      final format = DateFormat.MMM('en');
      expect(
        _labelX(tester, format.format(DateTime(2026, 1))),
        lessThan(_labelX(tester, format.format(DateTime(2026, 3)))),
      );
    });

    testWidgets('RTL: January in the right-most slot, axis on the right', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        const AnalyticsBarCard(costs: _costs),
        locale: _ar,
      );
      final data = tester.widget<BarChart>(find.byType(BarChart)).data;
      expect([for (final g in data.barGroups) g.x], [0, 1, 2]);
      expect(
        [for (final g in data.barGroups) g.barRods.single.toY],
        [30, 20, 10],
      );
      _expectValueAxis(data.titlesData, onRight: true);

      // Each label sits under its own bar: January (10) right of March (30).
      final format = DateFormat.MMM('ar');
      expect(
        _labelX(tester, format.format(DateTime(2026, 1))),
        greaterThan(_labelX(tester, format.format(DateTime(2026, 3)))),
      );
      final zero = NumberFormat.compact(locale: 'ar').format(0);
      expect(
        _labelX(tester, zero),
        greaterThan(tester.getCenter(find.byType(BarChart)).dx),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('RTL fits 320px at 200% text with many months', (tester) async {
      final costs = [
        for (var i = 0; i < 30; i++)
          MaintenanceCostByPeriod(
            period:
                '${2024 + i ~/ 12}-${(i % 12 + 1).toString().padLeft(2, '0')}',
            total: i * 1e6,
          ),
      ];
      await pumpDashboardWidget(
        tester,
        AnalyticsBarCard(costs: costs, currencyCode: 'EUR'),
        locale: _ar,
        width: 320,
        textScale: 2,
      );
      expectNoCollapsedText(tester, reason: 'ar 320 x2');
    });
  });
}
