import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/analytics_models.dart';

/// Renders a LineChart with gradient area fill for the [ValueOverTime] data.
///
/// NOTE: Period chip row is NOT included here — it is rendered as [headerExtra]
/// in the parent AnalyticsSectionShell (plan 05, analytics_screen.dart).
/// This ensures chips remain visible during reload without being hidden by shimmer.
class AnalyticsLineCard extends StatelessWidget {
  const AnalyticsLineCard({super.key, required this.data});

  final ValueOverTime data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    final validEntries = data.entries.where((e) => e.date != null).toList();
    final spots = validEntries
        .map((e) => FlSpot(e.date!.millisecondsSinceEpoch.toDouble(), e.value))
        .toList();

    final semanticsLabel = validEntries.isEmpty
        ? '${l10n.semanticsLineChart}: ${l10n.analyticsValueOverTimeEmpty}'
        : () {
            final pts = validEntries
                .take(5)
                .map(
                  (e) =>
                      '${DateFormat('MMM yyyy').format(e.date!)} ${NumberFormat.compact(locale: locale).format(e.value)}',
                )
                .join(', ');
            return '${l10n.semanticsLineChart}: ${l10n.analyticsTotalValueOverTimeTitle}, $pts';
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
          height: 180,
          child: spots.isEmpty
              ? const SizedBox.shrink()
              : LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: theme.colorScheme.primary,
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              theme.colorScheme.primary.withValues(alpha: 0.3),
                              theme.colorScheme.primary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            final date = DateTime.fromMillisecondsSinceEpoch(
                              value.toInt(),
                            );
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                DateFormat('MMM').format(date),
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
                  ),
                ),
        ),
      ),
    );
  }
}
