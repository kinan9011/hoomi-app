// Price observation history chart for a wishlist item (Wave 5). Pure
// widget — no provider, no fetch; the detail screen supplies the already-
// fetched (oldest-first) price log. Pattern copied from
// ExpensesExchangeRateHistoryChart.

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../models/wardrobe_secondary_models.dart';

class WardrobeWishlistPriceChart extends StatelessWidget {
  const WardrobeWishlistPriceChart({
    super.key,
    required this.priceLog,
    this.targetPriceMinor,
  });

  final List<WardrobePriceEvent> priceLog;

  /// Drawn as a horizontal reference line when set and positive — `0`/null
  /// means "no target set" (see [WardrobeWishlistItem.targetPriceMinor]).
  final int? targetPriceMinor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    final spots = [
      for (final event in priceLog)
        FlSpot(
          event.observedAt.millisecondsSinceEpoch.toDouble(),
          event.priceMinor / 100,
        ),
    ]..sort((a, b) => a.x.compareTo(b.x));

    final target = (targetPriceMinor ?? 0) > 0 ? targetPriceMinor! / 100 : null;

    final values = [...spots.map((s) => s.y), ?target];
    final minY = values.reduce((a, b) => a < b ? a : b);
    final maxY = values.reduce((a, b) => a > b ? a : b);
    final span = (maxY - minY).abs();
    final pad = span < 1e-9 ? maxY.abs() * 0.1 + 1 : span * 0.15;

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
                isCurved: false,
                color: theme.colorScheme.primary,
                barWidth: 2,
                dotData: const FlDotData(show: true),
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
            extraLinesData: target == null
                ? const ExtraLinesData()
                : ExtraLinesData(
                    horizontalLines: [
                      HorizontalLine(
                        y: target,
                        color: theme.colorScheme.tertiary,
                        strokeWidth: 1.5,
                        dashArray: const [6, 4],
                      ),
                    ],
                  ),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 26,
                  getTitlesWidget: (value, meta) {
                    final date = DateTime.fromMillisecondsSinceEpoch(
                      value.toInt(),
                    );
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(
                        DateFormat('MMM d').format(date),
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
                      NumberFormat.compact(locale: locale).format(value),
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
