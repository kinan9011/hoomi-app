import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_time_by_printer_chart.dart';

enum SpendFilter {
  oneYear(4),
  twoYears(8),
  allTime(-1);

  final int quarters;
  const SpendFilter(this.quarters);

  String label(AppLocalizations l10n) => switch (this) {
    SpendFilter.oneYear => l10n.printingSpendFilterOneYear,
    SpendFilter.twoYears => l10n.printingSpendFilterTwoYears,
    SpendFilter.allTime => l10n.printingSpendFilterAll,
  };
}

/// Renders a LineChart with area fill for quarterly spending.
///
/// Data source: [QuarterlySpend] list — [quarter] label on x-axis, [amount] as y-value.
/// Returns [SizedBox.shrink] when [data] is empty.
class PrintingSpendChart extends StatefulWidget {
  const PrintingSpendChart({super.key, required this.data});

  final List<QuarterlySpend> data;

  @override
  State<PrintingSpendChart> createState() => _PrintingSpendChartState();
}

class _PrintingSpendChartState extends State<PrintingSpendChart> {
  SpendFilter _filter = SpendFilter.oneYear;

  List<QuarterlySpend> _getFilteredData() {
    if (_filter == SpendFilter.allTime ||
        widget.data.length <= _filter.quarters) {
      return widget.data;
    }
    return widget.data.sublist(widget.data.length - _filter.quarters);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return const PrintingChartEmptyBody();

    final filteredData = _getFilteredData();
    if (filteredData.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    final spots = filteredData
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.amount))
        .toList();

    final semanticsLabel = () {
      final pts = filteredData
          .take(5)
          .map(
            (e) =>
                '${e.quarter} ${NumberFormat.compact(locale: locale).format(e.amount)}',
          )
          .join(', ');
      return '${l10n.semanticsLineChart}: ${l10n.printingSpendChartSemantics}, $pts';
    }();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SegmentedButton<SpendFilter>(
                segments: SpendFilter.values
                    .map(
                      (f) =>
                          ButtonSegment(value: f, label: Text(f.label(l10n))),
                    )
                    .toList(),
                selected: {_filter},
                onSelectionChanged: (set) {
                  setState(() {
                    _filter = set.first;
                  });
                },
                style: SegmentedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  textStyle: theme.textTheme.labelSmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Semantics(
          label: semanticsLabel,
          excludeSemantics: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (touchedSpot) => colors.bgRaised,
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((touchedSpot) {
                          final amount = touchedSpot.y;
                          final index = touchedSpot.x.toInt();
                          if (index < 0 || index >= filteredData.length) {
                            return null;
                          }
                          final quarter = filteredData[index].quarter;
                          return LineTooltipItem(
                            '$quarter\n',
                            theme.textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colors.ink,
                            ),
                            children: [
                              TextSpan(
                                text: NumberFormat.compact(
                                  locale: locale,
                                ).format(amount),
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: colors.accent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          );
                        }).toList();
                      },
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: colors.accent,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 4,
                            color: colors.bg,
                            strokeWidth: 2,
                            strokeColor: colors.accent,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            colors.accentSoft.withValues(alpha: 0.35),
                            colors.accentSoft.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= filteredData.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              filteredData[index].quarter,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.inkMuted,
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 42,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Text(
                              NumberFormat.compact(
                                locale: locale,
                              ).format(value),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.inkMuted,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: colors.inkMuted.withValues(alpha: 0.15),
                        strokeWidth: 1,
                        dashArray: [4, 4],
                      );
                    },
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
