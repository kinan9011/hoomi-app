import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';

/// Bar chart showing 12-month expense history (fl_chart BarChart).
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
    // Ensure we don't crash if expenses are empty by keeping the container visible

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        border: Border.all(color: colors.hairlineSoft),
        boxShadow: [
          BoxShadow(
            color: colors.ink.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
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
                          gradient: LinearGradient(
                            colors: [colors.accent, colors.accentSoft],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                          width: density.cardPad * 1.2,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: expenses.isEmpty
                                ? 100
                                : expenses
                                          .map((e) => e.total)
                                          .reduce((a, b) => a > b ? a : b) *
                                      1.1,
                            color: colors.bgRaised,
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
                        getTitlesWidget: (val, meta) {
                          final i = val.toInt();
                          if (i < 0 || i >= expenses.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              expenses[i].month,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: colors.inkMuted,
                                    fontSize: 11,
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
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => colors.ink,
                      tooltipPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      tooltipMargin: 4,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          rod.toY.toStringAsFixed(0),
                          TextStyle(
                            color: colors.bg,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
