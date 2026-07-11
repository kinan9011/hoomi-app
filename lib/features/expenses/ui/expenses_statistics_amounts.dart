import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Grouped horizontal bar chart for `AmountsQueryRow`. Two rods per dimension:
/// income (primary color) + expense (error color).
class ExpensesAmountsChart extends StatelessWidget {
  const ExpensesAmountsChart({
    super.key,
    required this.rows,
  });

  final List<AmountsQueryRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsAmountsEmpty);
    }

    final groups = <BarChartGroupData>[];
    double maxY = 0;
    for (var i = 0; i < rows.length; i++) {
      final r = rows[i];
      final inc = r.displayIncome.abs();
      final exp = r.displayExpense.abs();
      if (inc > maxY) maxY = inc;
      if (exp > maxY) maxY = exp;
      groups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: inc,
              color: theme.colorScheme.primary,
              width: 8,
              borderRadius: BorderRadius.circular(2),
            ),
            BarChartRodData(
              toY: exp,
              color: theme.colorScheme.error,
              width: 8,
              borderRadius: BorderRadius.circular(2),
            ),
          ],
        ),
      );
    }
    final pad = (maxY * 0.1).clamp(1.0, double.infinity);
    final fmt = NumberFormat.compact(locale: locale);

    return SizedBox(
      height: 240,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: BarChart(
          BarChartData(
            maxY: maxY + pad,
            barGroups: groups,
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 48,
                  getTitlesWidget: (value, meta) {
                    final i = value.toInt();
                    if (i < 0 || i >= rows.length) {
                      return const SizedBox.shrink();
                    }
                    return SideTitleWidget(
                      meta: meta,
                      angle: -0.5,
                      child: Text(
                        fmt.format(
                          (rows[i].displayIncome.abs() +
                                  rows[i].displayExpense.abs()) /
                              2,
                        ),
                        style: theme.textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 60,
                  getTitlesWidget: (value, meta) => SideTitleWidget(
                    meta: meta,
                    child: Text(
                      rows[
                              (value / (maxY + pad) * rows.length)
                                  .clamp(0, rows.length - 1)
                                  .toInt()]
                          .dimensionName,
                      style: theme.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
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
              drawHorizontalLine: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(
                color: theme.colorScheme.outlineVariant,
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(show: false),
          ),
        ),
      ),
    );
  }
}

class _EmptyLabel extends StatelessWidget {
  const _EmptyLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Center(
        child: Text(
          text,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
