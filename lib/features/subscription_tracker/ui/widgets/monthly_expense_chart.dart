import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';
import 'subscription_list_enums.dart';

/// Bar chart of monthly subscription spend (fl_chart BarChart).
///
/// Month labels are localized ("Okt", "أكتوبر") and thinned out when the
/// bars are too narrow for them, so they never overlap at large text sizes.
class MonthlyExpenseChart extends StatelessWidget {
  const MonthlyExpenseChart({
    super.key,
    required this.expenses,
    required this.density,
    this.currency,
  });

  final List<MonthlySpend> expenses;
  final HoomiDensity density;

  /// Shared currency of every subscription, or null for mixed currencies.
  final String? currency;

  /// Short month name for a backend `YYYY-MM` key; other formats pass through.
  static String monthLabel(String month, String locale) {
    final match = RegExp(r'^(\d{4})-(\d{1,2})').firstMatch(month);
    if (match == null) return month;
    final date = DateTime(int.parse(match[1]!), int.parse(match[2]!));
    return DateFormat.MMM(locale).format(date);
  }

  static double _widestLabel(
    List<String> labels,
    TextStyle? style,
    TextScaler scaler,
    TextDirection direction,
  ) {
    var widest = 0.0;
    for (final label in labels.toSet()) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: direction,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    return widest;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = subscriptionIntlLocale(context);
    final scaler = MediaQuery.textScalerOf(context);

    String amountText(double value) => currency == null
        ? formatSubscriptionNumber(context, value)
        : formatSubscriptionMoney(context, value, currency!);

    final maxTotal = expenses.isEmpty
        ? 0.0
        : expenses.map((e) => e.total).reduce(math.max);
    final backdropTop = maxTotal <= 0 ? 1.0 : maxTotal * 1.1;
    final labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: colors.inkMuted,
      fontSize: 11,
    );
    final labelHeight = scaler.scale(11) * 1.4;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        border: Border.all(color: colors.hairlineSoft),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.subTrackerMonthlyHistory,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Semantics(
            label: [
              '${l10n.semanticsBarChart}: ${l10n.subTrackerMonthlyHistory}',
              for (final e in expenses)
                '${monthLabel(e.month, locale)} ${amountText(e.total)}',
            ].join(', '),
            excludeSemantics: true,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final count = math.max(expenses.length, 1);
                final slot = constraints.maxWidth / count;
                // Skip labels that would collide with their neighbours.
                final labelWidth =
                    _widestLabel(
                      [for (final e in expenses) monthLabel(e.month, locale)],
                      labelStyle,
                      scaler,
                      Directionality.of(context),
                    ) +
                    HoomiSpacing.xs;
                final step = math.max(1, (labelWidth / slot).ceil());
                final barWidth = math.min(density.cardPad * 1.2, slot * 0.6);

                return SizedBox(
                  height: 200 + labelHeight,
                  child: BarChart(
                    BarChartData(
                      maxY: backdropTop,
                      barGroups: [
                        for (var i = 0; i < expenses.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: expenses[i].total,
                                gradient: LinearGradient(
                                  colors: [colors.accent, colors.accentSoft],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                                width: barWidth,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(4),
                                ),
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: true,
                                  toY: backdropTop,
                                  color: colors.bgRaised,
                                ),
                              ),
                            ],
                          ),
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: labelHeight + HoomiSpacing.sm,
                            getTitlesWidget: (val, meta) {
                              final i = val.toInt();
                              if (i < 0 ||
                                  i >= expenses.length ||
                                  (expenses.length - 1 - i) % step != 0) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(
                                  top: HoomiSpacing.sm,
                                ),
                                child: Text(
                                  monthLabel(expenses[i].month, locale),
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.visible,
                                  style: labelStyle,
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
                            horizontal: HoomiSpacing.sm,
                            vertical: HoomiSpacing.xs,
                          ),
                          tooltipMargin: 4,
                          getTooltipItem: (group, groupIndex, rod, rodIndex) {
                            return BarTooltipItem(
                              amountText(rod.toY),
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
