import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_time_by_printer_chart.dart';

/// Renders a BarChart of monthly filament consumption.
///
/// Data source: [ConsumptionMonth] list — [month] label on x-axis, [weightUsedG] as bar height.
/// Returns [SizedBox.shrink] when [data] is empty.
class PrintingConsumptionChart extends StatelessWidget {
  const PrintingConsumptionChart({super.key, required this.data});

  final List<ConsumptionMonth> data;

  @override
  Widget build(BuildContext context) {
    // PITFALL-03: guard empty list before building PieChart/BarChart data
    if (data.isEmpty) return const PrintingChartEmptyBody();

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    final l10n = AppLocalizations.of(context)!;

    final semanticsLabel = () {
      final pts = data
          .take(5)
          .map((e) => '${e.month} ${e.weightUsedG.toStringAsFixed(0)}g')
          .join(', ');
      return '${l10n.semanticsBarChart}: ${l10n.printingConsumptionChartSemantics}, $pts';
    }();

    return Semantics(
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
          height: 160,
          child: BarChart(
            BarChartData(
              barGroups: data.asMap().entries.map((e) {
                return BarChartGroupData(
                  x: e.key,
                  barRods: [
                    BarChartRodData(
                      toY: e.value.weightUsedG,
                      color: colors.accent,
                      width: 16,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4),
                      ),
                    ),
                  ],
                );
              }).toList(),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= data.length) {
                        return const SizedBox.shrink();
                      }
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          data[index].month,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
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
              barTouchData: BarTouchData(enabled: false),
            ),
          ),
        ),
      ),
    );
  }
}
