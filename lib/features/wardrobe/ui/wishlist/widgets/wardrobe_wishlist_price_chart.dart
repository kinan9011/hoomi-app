// Price observation history chart for a wishlist item (Wave 5). Pure
// widget — no provider, no fetch; the detail screen supplies the already-
// fetched (oldest-first) price log. Pattern copied from
// ExpensesExchangeRateHistoryChart.
//
// Safe with any input: an empty log renders nothing, and a single point or
// a flat series still gets a sensible y range. Dates and numbers follow the
// app locale; the time axis always runs left to right (also in RTL).

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../_shared/module_definitions.dart';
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
    if (priceLog.isEmpty) return const SizedBox.shrink();
    final g = context.glass;
    // Charts pattern: module hue for the highlight, hair for the rest.
    final line = HoomiColors.oklch(0.66, 0.16, HoomiModule.wardrobe.hue);
    final axis = hText(context, 12, weight: FontWeight.w700, color: g.inkMuted);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat.MMMd(locale);

    final spots = [
      for (final event in priceLog)
        FlSpot(
          event.observedAt.millisecondsSinceEpoch.toDouble(),
          event.priceMinor / 100,
        ),
    ]..sort((a, b) => a.x.compareTo(b.x));

    final target = (targetPriceMinor ?? 0) > 0 ? targetPriceMinor! / 100 : null;

    final minX = spots.first.x;
    final maxX = spots.last.x;
    // About three date labels, never one per point (they overlapped).
    final xInterval = maxX > minX ? (maxX - minX) / 3 : 1.0;

    final values = [...spots.map((s) => s.y), ?target];
    final minY = values.reduce((a, b) => a < b ? a : b);
    final maxY = values.reduce((a, b) => a > b ? a : b);
    final span = (maxY - minY).abs();
    final pad = span < 1e-9 ? maxY.abs() * 0.1 + 1 : span * 0.15;

    final latest = priceLog.reduce(
      (a, b) => a.observedAt.isAfter(b.observedAt) ? a : b,
    );

    return Semantics(
      label: l10n.wardrobeWishlistPriceChartSemantics(
        priceLog.length,
        NumberFormat.decimalPatternDigits(
          locale: locale,
          decimalDigits: 2,
        ).format(latest.priceMinor / 100),
      ),
      excludeSemantics: true,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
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
                    color: line,
                    barWidth: 2.5,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          line.withValues(alpha: 0.3),
                          line.withValues(alpha: 0),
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
                            color: g.ok.fg,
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
                      interval: xInterval,
                      getTitlesWidget: (value, meta) {
                        final date = DateTime.fromMillisecondsSinceEpoch(
                          value.toInt(),
                        );
                        return SideTitleWidget(
                          meta: meta,
                          child: Text(dateFormat.format(date), style: axis),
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
                          style: axis,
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
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: g.hair, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
