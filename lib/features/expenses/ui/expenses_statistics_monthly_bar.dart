import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Grouped bar chart (income vs expense) per month. Months are derived from
/// the wire `month` string (YYYY-MM) and shown abbreviated on the X-axis.
class ExpensesMonthlyBarChart extends StatelessWidget {
  const ExpensesMonthlyBarChart({super.key, required this.rows});

  final List<MonthlyTrendRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return EmptyStateView(
        icon: Icons.bar_chart_outlined,
        title: l10n.expensesStatisticsMonthlyEmpty,
      );
    }

    final groups = <BarChartGroupData>[];
    var maxY = 0.0;
    for (var i = 0; i < rows.length; i++) {
      final r = rows[i];
      // Wire amounts are int64 cents — chart in major units.
      final inc = r.displayIncome.abs() / 100;
      final exp = r.displayExpense.abs() / 100;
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
    // A year of months fits; beyond that thin the labels so they don't
    // collide on phone widths.
    final labelStep = (rows.length / 12).ceil().clamp(1, rows.length);

    return SizedBox(
      height: 220,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(color: theme.colorScheme.primary),
                Text(
                  l10n.expensesStatisticsMonthlyLegendIncome,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(width: HoomiSpacing.md),
                _LegendDot(color: theme.colorScheme.error),
                Text(
                  l10n.expensesStatisticsMonthlyLegendExpense,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: BarChart(
                BarChartData(
                  maxY: maxY + pad,
                  barGroups: groups,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 || i >= rows.length || i % labelStep != 0) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              _bucketLabel(rows, i, locale),
                              style: theme.textTheme.bodySmall,
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text(
                            fmt.format(value),
                            style: theme.textTheme.bodySmall,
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
          ],
        ),
      ),
    );
  }
}

/// Localized X-axis label for a `/statistics/monthly` bucket. Months
/// (`YYYY-MM`) render as the locale's short month name (with the year when
/// the range spans several years); yearly (`YYYY`) or other buckets render
/// verbatim.
String _bucketLabel(List<MonthlyTrendRow> rows, int i, String locale) {
  final month = _parseMonth(rows[i].month);
  if (month == null) return rows[i].month;
  final first = _parseMonth(rows.first.month);
  final last = _parseMonth(rows.last.month);
  final multiYear = first != null && last != null && first.year != last.year;
  return multiYear && (i == 0 || month.month == 1)
      ? DateFormat.yMMM(locale).format(month)
      : DateFormat.MMM(locale).format(month);
}

DateTime? _parseMonth(String value) {
  final parts = value.split('-');
  if (parts.length != 2) return null;
  final y = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (y == null || m == null || m < 1 || m > 12) return null;
  return DateTime(y, m);
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
