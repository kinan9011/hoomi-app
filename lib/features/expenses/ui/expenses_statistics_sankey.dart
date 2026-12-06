import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';
import 'widgets/expenses_chart_style.dart';

/// Sankey-style stacked-bar approximation. fl_chart 0.70.2 has no Sankey
/// widget; we render one horizontal `BarChart` rod per unique source, with
/// each `SankeyFlowRow` as a stacked rod-segment sized by `value`.
class ExpensesSankeyChart extends StatelessWidget {
  const ExpensesSankeyChart({super.key, required this.rows});

  final List<SankeyFlowRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return EmptyStateView(
        icon: Icons.account_tree_outlined,
        title: l10n.expensesStatisticsSankeyEmpty,
      );
    }

    final sources = <String>{for (final r in rows) r.source}.toList()..sort();
    final targets = <String>{for (final r in rows) r.target}.toList()..sort();
    final bySource = <String, List<SankeyFlowRow>>{};
    for (final r in rows) {
      bySource.putIfAbsent(r.source, () => []).add(r);
    }

    final targetColors = <String, Color>{};
    for (var i = 0; i < targets.length; i++) {
      targetColors[targets[i]] = expensesChartSeriesColor(i);
    }
    final axis = expensesChartAxisStyle(context);

    final maxY = rows.fold<double>(0, (m, r) {
      final total = bySource[r.source]!.fold<double>(
        0,
        // Wire values are int64 cents — chart in major units.
        (sum, x) => sum + x.displayValue.abs() / 100,
      );
      return total > m ? total : m;
    });
    final pad = (maxY * 0.1).clamp(1.0, double.infinity);

    final groups = <BarChartGroupData>[];
    for (var i = 0; i < sources.length; i++) {
      final source = sources[i];
      final flows = bySource[source]!;
      double cursor = 0;
      final rods = <BarChartRodStackItem>[];
      for (final flow in flows) {
        final h = flow.displayValue.abs() / 100;
        if (h <= 0) continue;
        rods.add(
          BarChartRodStackItem(
            cursor,
            cursor + h,
            targetColors[flow.target] ?? expensesChartHighlight(),
          ),
        );
        cursor += h;
      }
      groups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: cursor,
              rodStackItems: rods,
              width: 18,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 240,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: Column(
          children: [
            Expanded(
              child: BarChart(
                BarChartData(
                  maxY: maxY + pad,
                  barGroups: groups,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 || i >= sources.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: SizedBox(
                              width: 72,
                              child: Text(
                                sources[i],
                                style: axis,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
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
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.xs,
              children: [
                for (final t in targets)
                  ExpensesChartLegendItem(color: targetColors[t]!, label: t),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
        ),
      ),
    );
  }
}
