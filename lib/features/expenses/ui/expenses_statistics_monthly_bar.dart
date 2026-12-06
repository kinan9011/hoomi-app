import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';
import 'widgets/expenses_chart_style.dart';

/// Grouped bar chart (income vs expense) per month. Months are derived from
/// the wire `month` string (YYYY-MM) and shown abbreviated on the X-axis.
class ExpensesMonthlyBarChart extends StatelessWidget {
  const ExpensesMonthlyBarChart({super.key, required this.rows});

  final List<MonthlyTrendRow> rows;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return EmptyStateView(
        icon: Icons.bar_chart_outlined,
        title: l10n.expensesStatisticsMonthlyEmpty,
      );
    }

    final income = expensesChartHighlight();
    final expense = expensesChartExpense();
    final axis = expensesChartAxisStyle(context);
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
              color: income,
              width: 10,
              borderRadius: BorderRadius.circular(4),
            ),
            BarChartRodData(
              toY: exp,
              color: expense,
              width: 10,
              borderRadius: BorderRadius.circular(4),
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
            Wrap(
              alignment: WrapAlignment.center,
              spacing: HoomiSpacing.md,
              children: [
                ExpensesChartLegendItem(
                  color: income,
                  label: l10n.expensesStatisticsMonthlyLegendIncome,
                ),
                ExpensesChartLegendItem(
                  color: expense,
                  label: l10n.expensesStatisticsMonthlyLegendExpense,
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
                              style: axis,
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
                          child: Text(fmt.format(value), style: axis),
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
                    getDrawingHorizontalLine: (_) =>
                        expensesChartGridLine(context),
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
