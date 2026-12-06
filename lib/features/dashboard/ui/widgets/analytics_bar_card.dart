import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/analytics_models.dart';
import 'analytics_chart_utils.dart';

/// Renders a BarChart of monthly maintenance costs.
///
/// Periods arrive as `YYYY-MM` and only for months that had costs; missing
/// months between the first and last one are filled with zero bars so the
/// x-axis stays evenly spaced in time.
class AnalyticsBarCard extends StatelessWidget {
  const AnalyticsBarCard({super.key, required this.costs, this.currencyCode});

  final List<MaintenanceCostByPeriod> costs;

  /// Household currency (ISO code) for the spoken summary; null = plain number.
  final String? currencyCode;

  /// Upper bound on bars drawn; older months are dropped beyond this.
  static const int maxBars = 36;

  static const double _baseHeight = 160;
  static const double _baseBottomReserve = 24;
  static const double _baseLeftReserve = 40;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;
    final rtl = chartIsRtl(context);
    final labelDirection = Directionality.of(context);

    final bars = _normalize(costs);
    final money = analyticsMoneyFormat(locale, currencyCode, compact: true);
    final axisNumber = NumberFormat.compact(locale: locale);
    final spansYears =
        bars.length > 1 && bars.first.month?.year != bars.last.month?.year;
    final labelFormat = spansYears
        ? DateFormat.yM(locale)
        : DateFormat.MMM(locale);
    final spokenFormat = DateFormat.yMMM(locale);

    String label(_Bar bar, DateFormat format) =>
        bar.month == null ? bar.period : format.format(bar.month!);

    final semanticsLabel = chartSemanticsSummary(
      l10n,
      kind: l10n.semanticsBarChart,
      title: bars.isEmpty
          ? l10n.analyticsMaintenanceCostsEmpty
          : l10n.analyticsMaintenanceCostsTitle,
      points: [
        for (final b in bars.reversed)
          '${label(b, spokenFormat)} ${money.format(b.total)}',
      ],
    );

    final bottomReserve = scaledChartExtent(context, _baseBottomReserve);
    final valueReserve = scaledChartExtent(context, _baseLeftReserve, max: 72);
    final scale = chartYScale(bars.map((b) => b.total));

    // RTL: months run right → left, so slot x holds the bar at the mirrored
    // data index (the oldest month sits in the right-most slot).
    int dataIndex(int x) => rtl ? bars.length - 1 - x : x;

    return AnalyticsChartFrame(
      semanticsLabel: semanticsLabel,
      height: _baseHeight + (bottomReserve - _baseBottomReserve),
      child: bars.isEmpty
          ? const SizedBox.shrink()
          : LayoutBuilder(
              builder: (context, constraints) {
                final plotWidth = math.max(
                  1.0,
                  constraints.maxWidth - valueReserve,
                );
                final slot = plotWidth / bars.length;
                final barWidth = (slot * 0.6).clamp(2.0, 20.0).toDouble();
                final maxLabels = math.max(
                  1,
                  (plotWidth / scaledChartExtent(context, 40, max: 96)).floor(),
                );
                final labelStride = (bars.length / maxLabels).ceil();

                return BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    minY: scale.minY,
                    maxY: scale.maxY,
                    barGroups: [
                      for (var i = 0; i < bars.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: [
                            BarChartRodData(
                              toY: bars[dataIndex(i)].total,
                              color: colors.accent,
                              width: barWidth,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(math.min(4, barWidth / 2)),
                              ),
                            ),
                          ],
                        ),
                    ],
                    titlesData: chartTitles(
                      rtl: rtl,
                      bottom: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: bottomReserve,
                          getTitlesWidget: (value, meta) {
                            final x = value.toInt();
                            if (x < 0 || x >= bars.length) {
                              return const SizedBox.shrink();
                            }
                            // Stride over the data index so the same months
                            // are labelled in both directions.
                            final index = dataIndex(x);
                            if (index % labelStride != 0) {
                              return const SizedBox.shrink();
                            }
                            return SideTitleWidget(
                              meta: meta,
                              child: ChartAxisLabel(
                                label(bars[index], labelFormat),
                                textDirection: labelDirection,
                              ),
                            );
                          },
                        ),
                      ),
                      valueAxis: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: valueReserve,
                          interval: scale.interval,
                          getTitlesWidget: (value, meta) => SideTitleWidget(
                            meta: meta,
                            child: ChartAxisLabel(
                              axisNumber.format(value),
                              textDirection: labelDirection,
                            ),
                          ),
                        ),
                      ),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: scale.interval,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: theme.colorScheme.outlineVariant,
                        strokeWidth: 1,
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barTouchData: BarTouchData(enabled: false),
                  ),
                );
              },
            ),
    );
  }

  /// Parses periods, fills month gaps, drops non-finite totals and caps the
  /// series at [maxBars]. Unparseable periods are kept as-is (no gap fill).
  static List<_Bar> _normalize(List<MaintenanceCostByPeriod> costs) {
    final parsed = <_Bar>[
      for (final c in costs)
        _Bar(
          period: c.period,
          month: _parseMonth(c.period),
          total: c.total.isFinite ? c.total : 0,
        ),
    ];
    if (parsed.isEmpty) return parsed;
    if (parsed.any((b) => b.month == null)) {
      return parsed.length > maxBars
          ? parsed.sublist(parsed.length - maxBars)
          : parsed;
    }

    parsed.sort((a, b) => a.month!.compareTo(b.month!));
    final byMonth = <DateTime, double>{};
    for (final b in parsed) {
      byMonth[b.month!] = (byMonth[b.month!] ?? 0) + b.total;
    }
    final first = parsed.first.month!;
    final last = parsed.last.month!;
    final filled = <_Bar>[];
    for (var m = first; !m.isAfter(last); m = DateTime(m.year, m.month + 1)) {
      filled.add(
        _Bar(
          period: '${m.year}-${m.month.toString().padLeft(2, '0')}',
          month: m,
          total: byMonth[m] ?? 0,
        ),
      );
    }
    return filled.length > maxBars
        ? filled.sublist(filled.length - maxBars)
        : filled;
  }

  static DateTime? _parseMonth(String period) {
    final match = RegExp(r'^(\d{4})-(\d{1,2})').firstMatch(period.trim());
    if (match == null) return null;
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    if (month < 1 || month > 12) return null;
    return DateTime(year, month);
  }
}

class _Bar {
  const _Bar({required this.period, required this.month, required this.total});

  final String period;
  final DateTime? month;
  final double total;
}
