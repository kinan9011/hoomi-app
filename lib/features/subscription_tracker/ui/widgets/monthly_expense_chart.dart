import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';

/// Bar chart showing 12-month expense history (fl_chart BarChart).
///
/// Mirrors the ShoppingSpendingChart pattern exactly — same BarChartData
/// structure, no grid, no border, accent color fill.
class MonthlyExpenseChart extends StatelessWidget {
  const MonthlyExpenseChart({
    super.key,
    required this.expenses,
    required this.density,
  });

  final List<MonthlySpend> expenses;
  final HoomiDensity density;

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const SizedBox.shrink();
    }

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.subTrackerMonthlyHistory,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              label: () {
                final pts = expenses
                    .take(5)
                    .map((e) => '${e.month} ${e.total.toStringAsFixed(0)}')
                    .join(', ');
                return '${l10n.semanticsBarChart}: ${l10n.subTrackerMonthlyHistory}, $pts';
              }(),
              excludeSemantics: true,
              child: SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    barGroups: expenses.asMap().entries.map((e) {
                      return BarChartGroupData(
                        x: e.key,
                        barRods: [
                          BarChartRodData(
                            toY: e.value.total,
                            color: colors.accent,
                            width: density.cardPad,
                          ),
                        ],
                      );
                    }).toList(),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 22,
                          getTitlesWidget: (val, meta) {
                            final i = val.toInt();
                            if (i < 0 || i >= expenses.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                expenses[i].month,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: colors.inkMuted),
                              ),
                            );
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    barTouchData: BarTouchData(enabled: true),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
