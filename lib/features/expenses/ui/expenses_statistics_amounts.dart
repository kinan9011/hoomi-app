import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';
import 'widgets/expenses_chart_style.dart';

/// Grouped bar chart for `AmountsQueryRow`. Two rods per dimension:
/// income (primary color) + expense (error color); the dimension name sits
/// under each group and the Y axis carries the amount.
class ExpensesAmountsChart extends StatelessWidget {
  const ExpensesAmountsChart({super.key, required this.rows});

  final List<AmountsQueryRow> rows;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return EmptyStateView(
        icon: Icons.bar_chart_outlined,
        title: l10n.expensesStatisticsAmountsEmpty,
      );
    }

    final income = expensesChartHighlight();
    final expense = expensesChartExpense();
    final axis = expensesChartAxisStyle(context);
    final groups = <BarChartGroupData>[];
    double maxY = 0;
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

    return SizedBox(
      height: 260,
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
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 || i >= rows.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            angle: rows.length > 4 ? -0.5 : 0,
                            child: SizedBox(
                              width: 72,
                              child: Text(
                                rows[i].dimensionName,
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
