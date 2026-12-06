import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/models/utilities_models.dart';
import '../ui/widgets/dashboard_module_card.dart';
import 'utilities_dashboard_data.dart';
import 'utilities_dashboard_states.dart';

class WidgetConsumptionTrend extends StatelessWidget {
  const WidgetConsumptionTrend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DashboardModuleCard(
      icon: Icons.show_chart_outlined,
      title: l10n.utilitiesWidgetTrendTitle,
      child: UtilitiesDashboardAsync(
        builder: (rows) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: HoomiSpacing.sm),
              _TrendRow(row: rows[i]),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrendRow extends StatelessWidget {
  const _TrendRow({required this.row});

  final DashboardMeterRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final timeSeries = row.stats?.timeSeries ?? const <TimeSeriesBucket>[];
    final buckets = timeSeries
        .skip(math.max(0, timeSeries.length - 6))
        .toList(growable: false);
    // fl_chart never mirrors its plot, so in RTL the buckets are laid out
    // newest-left / oldest-right by hand: time reads right → left.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final last = buckets.length - 1;
    final spots = [
      for (var x = 0; x < buckets.length; x++)
        FlSpot(x.toDouble(), buckets[rtl ? last - x : x].consumption),
    ];
    final latest = buckets.isEmpty
        ? null
        : l10n.utilitiesCardConsumed(
            (NumberFormat.decimalPattern(
              Localizations.localeOf(context).toLanguageTag(),
            )..maximumFractionDigits = 1).format(buckets.last.consumption),
            row.meter.unit,
          );

    return Semantics(
      container: true,
      label: [row.meter.name, latest ?? l10n.utilitiesWidgetNoData].join(', '),
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The label column takes at most 40% so the sparkline never
          // collapses on a narrow card.
          final labelWidth = math.min(128.0, constraints.maxWidth * 0.4);
          return Row(
            children: [
              SizedBox(
                width: labelWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row.meter.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      latest ?? row.meter.unit,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: spots.length < 2
                      ? Center(
                          child: Text(
                            l10n.utilitiesWidgetNoData,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkMuted,
                            ),
                          ),
                        )
                      : LineChart(
                          LineChartData(
                            minY: 0,
                            lineBarsData: [
                              LineChartBarData(
                                spots: spots,
                                isCurved: true,
                                preventCurveOverShooting: true,
                                color: colors.accent,
                                barWidth: 2,
                                dotData: const FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: colors.accent.withValues(alpha: 0.12),
                                ),
                              ),
                            ],
                            titlesData: const FlTitlesData(show: false),
                            gridData: const FlGridData(show: false),
                            borderData: FlBorderData(show: false),
                            lineTouchData: const LineTouchData(enabled: false),
                          ),
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
