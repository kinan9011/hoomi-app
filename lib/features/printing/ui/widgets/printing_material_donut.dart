import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_time_by_printer_chart.dart';

/// Renders a donut PieChart + legend for material usage by type.
///
/// Data source: [MaterialBreakdown] list — [material] as legend label, [weightG] as value.
/// Returns [SizedBox.shrink] when [data] is empty.
class PrintingMaterialDonut extends StatelessWidget {
  const PrintingMaterialDonut({super.key, required this.data});

  final List<MaterialBreakdown> data;

  @override
  Widget build(BuildContext context) {
    // PITFALL-03: guard empty list before PieChartData sections assertion
    if (data.isEmpty) return const PrintingChartEmptyBody();

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    final grandTotal = data.fold<double>(0, (sum, e) => sum + e.weightG);
    final totalFormatted = NumberFormat.compact(
      locale: locale,
    ).format(grandTotal);

    final semanticsLabel = () {
      final pts = data
          .take(5)
          .map(
            (e) =>
                '${e.material} ${NumberFormat.compact(locale: locale).format(e.weightG)}g',
          )
          .join(', ');
      return '${l10n.semanticsDonutChart}: ${l10n.printingMaterialDonutSemantics}, $pts';
    }();

    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sections: List.generate(data.length, (i) {
                      return PieChartSectionData(
                        value: data[i].weightG,
                        color: _segmentColor(i, colors),
                        radius: 60,
                        title: '',
                      );
                    }),
                    centerSpaceRadius: 60,
                    centerSpaceColor: Colors.transparent,
                    sectionsSpace: 2,
                    startDegreeOffset: -90,
                    pieTouchData: PieTouchData(enabled: false),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(totalFormatted, style: theme.textTheme.titleLarge),
                    Text(
                      l10n.printingMaterialDonutGramsTotal,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: Column(
              children: List.generate(data.length, (i) {
                final entry = data[i];
                final color = _segmentColor(i, colors);
                final valueFormatted = NumberFormat.compact(
                  locale: locale,
                ).format(entry.weightG);
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs / 2,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color,
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.xs),
                      Expanded(
                        child: Text(
                          entry.material,
                          style: theme.textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${valueFormatted}g',
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Color _segmentColor(int index, HoomiColors colors) {
    const palette = <Color Function(HoomiColors)>[
      _accent,
      _success,
      _info,
      _warning,
      _danger,
    ];
    return palette[index % palette.length](colors);
  }

  static Color _accent(HoomiColors c) => c.accent;
  static Color _success(HoomiColors c) => c.success;
  static Color _info(HoomiColors c) => c.info;
  static Color _warning(HoomiColors c) => c.warning;
  static Color _danger(HoomiColors c) => c.danger;
}
