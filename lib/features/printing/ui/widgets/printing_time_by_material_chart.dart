import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';

/// Bar chart for total print-time per material.
///
/// Data source: [TimeBreakdownItem] — `material` as x label,
/// `totalDurationMins` as y value.
class PrintingTimeByMaterialChart extends StatelessWidget {
  const PrintingTimeByMaterialChart({super.key, required this.data});

  final List<TimeBreakdownItem> data;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final maxValue = data
        .map((e) => e.totalDurationMins.toDouble())
        .fold<double>(0, (a, b) => a > b ? a : b);
    final chartMax = maxValue <= 0 ? 1.0 : maxValue * 1.15;

    return Semantics(
      label:
          '${l10n.printingWidgetTimeByMaterialTitle}, '
          '${data.length} ${l10n.printingAnalyticsMaterialsLabel}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              maxY: chartMax,
              barGroups: [
                for (var i = 0; i < data.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: data[i].totalDurationMins.toDouble(),
                        color: colors.info,
                        width: 18,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(2),
                        ),
                      ),
                    ],
                  ),
              ],
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 36,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      if (i < 0 || i >= data.length) {
                        return const SizedBox.shrink();
                      }
                      return SideTitleWidget(
                        meta: meta,
                        space: 4,
                        child: Text(
                          data[i].material,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 48,
                    getTitlesWidget: (value, meta) {
                      final mins = value.toInt();
                      final hours = mins ~/ 60;
                      final rem = mins % 60;
                      final label = hours > 0 ? '${hours}h${rem}m' : '${mins}m';
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          label,
                          style: theme.textTheme.bodySmall,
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
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      ),
    );
  }
}