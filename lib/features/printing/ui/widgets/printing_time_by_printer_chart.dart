import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';

/// Bar chart for total print-time per printer.
///
/// Handles the three-state divergence #24:
/// - `hasPrinters == false` → "No printers registered" empty state
/// - `hasPrinters && byPrinter.isEmpty` → "No completed prints" empty state
/// - otherwise → bar chart of `totalDurationMins` by `printerName`
class PrintingTimeByPrinterChart extends StatelessWidget {
  const PrintingTimeByPrinterChart({super.key, required this.data});

  final TimeBreakdownResponse data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (!data.hasPrinters) {
      return PrintingChartEmptyBody(
        icon: Icons.precision_manufacturing_outlined,
        title: l10n.printingWidgetTimeByPrinterNoPrinters,
      );
    }

    if (data.byPrinter.isEmpty) {
      return PrintingChartEmptyBody(
        icon: Icons.timer_off_outlined,
        title: l10n.printingWidgetTimeByPrinterNoCompleted,
      );
    }

    final theme = Theme.of(context);
    final items = data.byPrinter;

    final maxValue = items
        .map((e) => e.totalDurationMins.toDouble())
        .fold<double>(0, (a, b) => a > b ? a : b);
    final chartMax = maxValue <= 0 ? 1.0 : maxValue * 1.15;

    return Semantics(
      label:
          '${l10n.printingWidgetTimeByPrinterTitle}, '
          '${items.length} ${l10n.printingPrintersTitle}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              maxY: chartMax,
              barGroups: [
                for (var i = 0; i < items.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: items[i].totalDurationMins.toDouble(),
                        color: colors.warning,
                        width: 18,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(2),
                        ),
                      ),
                    ],
                  ),
              ],
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 36,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      if (i < 0 || i >= items.length) {
                        return const SizedBox.shrink();
                      }
                      final name = items[i].printerName.isEmpty
                          ? items[i].printerId
                          : items[i].printerName;
                      return SideTitleWidget(
                        meta: meta,
                        space: 4,
                        child: Text(
                          name,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                          overflow: TextOverflow.ellipsis,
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
                      final mins = value.toInt();
                      final hours = mins ~/ 60;
                      final rem = mins % 60;
                      final label = hours > 0 ? '${hours}h${rem}m' : '${mins}m';
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(label, style: theme.textTheme.bodySmall),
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
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      ),
    );
  }
}

/// Placeholder for a dashboard chart with nothing to plot, so its section
/// header never sits above an empty gap. [title] defaults to "No data yet".
class PrintingChartEmptyBody extends StatelessWidget {
  const PrintingChartEmptyBody({
    super.key,
    this.icon = Icons.insights_outlined,
    this.title,
  });

  final IconData icon;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).extension<HoomiColors>()!.inkMuted;
    final title =
        this.title ?? AppLocalizations.of(context)!.printingChartNoData;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: color),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
