import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/analytics_models.dart';
import 'analytics_chart_utils.dart';

/// Renders a LineChart with gradient area fill for the [ValueOverTime] data.
///
/// NOTE: Period chip row is NOT included here — it is rendered as [headerExtra]
/// in the parent AnalyticsSectionShell (plan 05, analytics_screen.dart).
/// This ensures chips remain visible during reload without being hidden by shimmer.
class AnalyticsLineCard extends StatelessWidget {
  const AnalyticsLineCard({super.key, required this.data, this.currencyCode});

  final ValueOverTime data;

  /// Household currency (ISO code) for the spoken summary; null = plain number.
  final String? currencyCode;

  static const double _baseHeight = 180;
  static const double _baseBottomReserve = 24;
  static const double _baseLeftReserve = 40;
  static const int _dayMs = 24 * 60 * 60 * 1000;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;
    final rtl = chartIsRtl(context);
    final labelDirection = Directionality.of(context);

    final entries =
        data.entries
            .where((e) => e.date != null && e.value.isFinite)
            .toList(growable: false)
          ..sort((a, b) => a.date!.compareTo(b.date!));
    final spots = [
      for (final e in entries)
        FlSpot(e.date!.millisecondsSinceEpoch.toDouble(), e.value),
    ];

    final money = analyticsMoneyFormat(locale, currencyCode, compact: true);
    final spokenDate = DateFormat.yMMMd(locale);
    final semanticsLabel = chartSemanticsSummary(
      l10n,
      kind: l10n.semanticsLineChart,
      title: entries.isEmpty
          ? l10n.analyticsValueOverTimeEmpty
          : l10n.analyticsTotalValueOverTimeTitle,
      // Latest values first — that is what a listener cares about.
      points: [
        for (final e in entries.reversed)
          '${spokenDate.format(e.date!)} ${money.format(e.value)}',
      ],
    );

    final bottomReserve = scaledChartExtent(context, _baseBottomReserve);
    final valueReserve = scaledChartExtent(context, _baseLeftReserve, max: 72);

    // A single point has no x-range: pad it by a day on each side so the
    // chart has a non-zero width and the point sits in the middle.
    var minX = spots.isEmpty ? 0.0 : spots.first.x;
    var maxX = spots.isEmpty ? 1.0 : spots.last.x;
    if (maxX <= minX) {
      minX -= _dayMs;
      maxX += _dayMs;
    }
    final rangeDays = (maxX - minX) / _dayMs;
    final axisDate = rangeDays <= 62
        ? DateFormat.MMMd(locale)
        : rangeDays <= 330
        ? DateFormat.MMM(locale)
        : DateFormat.yM(locale);
    final axisNumber = NumberFormat.compact(locale: locale);
    final scale = chartYScale(spots.map((s) => s.y));

    // RTL: time runs right → left. Mirror x within [minX, maxX] (and keep the
    // list ascending in x); the bottom labels map back with the same mirror.
    final plotted = rtl
        ? [
            for (final s in spots.reversed)
              FlSpot(mirrorChartX(s.x, minX, maxX), s.y),
          ]
        : spots;
    int dataMs(double value) =>
        rtl ? mirrorChartX(value, minX, maxX).round() : value.toInt();

    return AnalyticsChartFrame(
      semanticsLabel: semanticsLabel,
      height: _baseHeight + (bottomReserve - _baseBottomReserve),
      child: spots.isEmpty
          ? const SizedBox.shrink()
          : LayoutBuilder(
              builder: (context, constraints) {
                final plotWidth = math.max(
                  1.0,
                  constraints.maxWidth - valueReserve,
                );
                final labelCount =
                    (plotWidth / scaledChartExtent(context, 72, max: 160))
                        .floor()
                        .clamp(2, 5);
                final xInterval = (maxX - minX) / (labelCount - 1);

                return LineChart(
                  LineChartData(
                    minX: minX,
                    maxX: maxX,
                    minY: scale.minY,
                    maxY: scale.maxY,
                    lineBarsData: [
                      LineChartBarData(
                        spots: plotted,
                        isCurved: spots.length > 2,
                        preventCurveOverShooting: true,
                        color: colors.accent,
                        barWidth: 2,
                        dotData: FlDotData(show: spots.length <= 12),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              colors.accent.withValues(alpha: 0.3),
                              colors.accent.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                    titlesData: chartTitles(
                      rtl: rtl,
                      bottom: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: bottomReserve,
                          interval: xInterval,
                          getTitlesWidget: (value, meta) => SideTitleWidget(
                            meta: meta,
                            fitInside: SideTitleFitInsideData.fromTitleMeta(
                              meta,
                            ),
                            child: ChartAxisLabel(
                              axisDate.format(
                                DateTime.fromMillisecondsSinceEpoch(
                                  dataMs(value),
                                ),
                              ),
                              textDirection: labelDirection,
                            ),
                          ),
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
                    lineTouchData: const LineTouchData(enabled: false),
                  ),
                );
              },
            ),
    );
  }
}
