import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/analytics_models.dart';

/// Renders a BarChart of monthly maintenance costs.
class AnalyticsBarCard extends StatelessWidget {
  const AnalyticsBarCard({super.key, required this.costs});

  final List<MaintenanceCostByPeriod> costs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    final semanticsLabel = costs.isEmpty
        ? '${l10n.semanticsBarChart}: ${l10n.analyticsMaintenanceCostsEmpty}'
        : () {
            final pts = costs
                .take(5)
                .map(
                  (c) =>
                      '${c.period} ${NumberFormat.compact(locale: locale).format(c.total)}',
                )
                .join(', ');
            return '${l10n.semanticsBarChart}: ${l10n.analyticsMaintenanceCostsTitle}, $pts';
          }();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.md,
      ),
      child: Semantics(
        label: semanticsLabel,
        excludeSemantics: true,
        child: SizedBox(
          height: 160,
          child: costs.isEmpty
              ? const SizedBox.shrink()
              : BarChart(
                  BarChartData(
                    barGroups: costs.asMap().entries.map((e) {
                      return BarChartGroupData(
                        x: e.key,
                        barRods: [
                          BarChartRodData(
                            toY: e.value.total,
                            color: theme.colorScheme.secondary,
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
                            if (index < 0 || index >= costs.length) {
                              return const SizedBox.shrink();
                            }
                            final period = costs[index].period;
                            String label = period;
                            try {
                              label = DateFormat(
                                'MMM',
                              ).format(DateFormat('yyyy-MM').parse(period));
                            } catch (e) {
                              printLog(
                                '[AnalyticsBarCard] date parse failed: $e',
                              );
                            }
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
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 48,
                          getTitlesWidget: (value, meta) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                NumberFormat.compact(
                                  locale: locale,
                                ).format(value),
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
                    barTouchData: BarTouchData(enabled: false),
                  ),
                ),
        ),
      ),
    );
  }
}
