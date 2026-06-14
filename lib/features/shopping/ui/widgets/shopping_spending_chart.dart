import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

/// Bar chart showing spending by month (fl_chart BarChart).
class ShoppingSpendingChart extends StatelessWidget {
  const ShoppingSpendingChart({super.key, required this.spending});

  final ShoppingSpendingAnalytics spending;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    if (spending.byMonth.isEmpty) {
      return Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Center(
            child: Text(
              'No spending data.',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
            ),
          ),
        ),
      );
    }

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
              'Spending by period',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              label: () {
                final pts = spending.byMonth
                    .take(5)
                    .map((m) => '${m.month} ${m.amount}')
                    .join(', ');
                return '${l10n.semanticsBarChart}: Spending by period, $pts';
              }(),
              excludeSemantics: true,
              child: SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    barGroups: _buildBarGroups(spending, colors),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) =>
                              _bottomTitle(value, meta, spending, colors),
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

  List<BarChartGroupData> _buildBarGroups(
    ShoppingSpendingAnalytics spending,
    HoomiColors colors,
  ) {
    return spending.byMonth.asMap().entries.map((entry) {
      final index = entry.key;
      final month = entry.value;
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: month.amount.toDouble(),
            color: colors.accent,
            width: 16,
          ),
        ],
      );
    }).toList();
  }

  Widget _bottomTitle(
    double value,
    TitleMeta meta,
    ShoppingSpendingAnalytics spending,
    HoomiColors colors,
  ) {
    final index = value.toInt();
    if (index < 0 || index >= spending.byMonth.length) {
      return const SizedBox.shrink();
    }
    final label = spending.byMonth[index].month;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: colors.inkMuted,
        ),
      ),
    );
  }
}
