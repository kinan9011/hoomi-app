import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Renders a simple line chart of [RateHistoryOut] over time. Pure widget —
/// no provider, no fetch; the parent screen supplies the data.
class ExpensesExchangeRateHistoryChart extends StatelessWidget {
  const ExpensesExchangeRateHistoryChart({super.key, required this.history});

  final List<RateHistoryOut> history;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final l10n = AppLocalizations.of(context)!;

    if (history.isEmpty) {
      return EmptyStateView(
        icon: Icons.show_chart,
        title: l10n.expensesExchangeRateHistoryEmpty,
      );
    }

    final spots = <FlSpot>[];
    for (final point in history) {
      final ms = point.fetchedAtMs;
      if (ms <= 0) continue;
      spots.add(FlSpot(ms.toDouble(), point.displayRate));
    }
    if (spots.isEmpty) {
      return EmptyStateView(
        icon: Icons.show_chart,
        title: l10n.expensesExchangeRateHistoryEmpty,
      );
    }
    spots.sort((a, b) => a.x.compareTo(b.x));

    final minY = spots.map((s) => s.y).reduce((a, b) => a < b ? a : b);
    final maxY = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
    final span = (maxY - minY).abs();
    final pad = span < 1e-9 ? maxY.abs() * 0.01 : span * 0.1;
    // Hour labels for intraday ranges, locale day labels otherwise; ~4 ticks
    // so labels never overlap on a phone.
    final xSpan = spots.last.x - spots.first.x;
    final xLabel = xSpan <= const Duration(hours: 36).inMilliseconds
        ? DateFormat.Hm(locale)
        : DateFormat.MMMd(locale);
    final xInterval = xSpan > 0 ? xSpan / 3 : null;
    final yFormat = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: maxY.abs() >= 100 ? 0 : (maxY.abs() >= 1 ? 2 : 4),
    );

    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: LineChart(
          LineChartData(
            minY: minY - pad,
            maxY: maxY + pad,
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
                  reservedSize: 26,
                  interval: xInterval,
                  getTitlesWidget: (value, meta) {
                    final date = DateTime.fromMillisecondsSinceEpoch(
                      value.toInt(),
                    );
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(
                        xLabel.format(date),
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
                  getTitlesWidget: (value, meta) => SideTitleWidget(
                    meta: meta,
                    child: Text(
                      yFormat.format(value),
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
    );
  }
}
