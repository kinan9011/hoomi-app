import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../_shared/module_definitions.dart';

/// Charts pattern for the Money module (`00-overview.md` "Charts"): the
/// highlight is the module hue at `oklch(0.66 0.16 hue)`, quiet marks are
/// hair, axis text is 12/700 inkMuted.
double get _hue => HoomiModule.expenses.hue;

/// Income / primary series: the module highlight.
Color expensesChartHighlight() => HoomiColors.oklch(0.66, 0.16, _hue);

/// Expense series: the glass danger hue at the highlight's lightness, so
/// income vs expense keeps the app's green / red reading.
Color expensesChartExpense() => HoomiColors.oklch(0.66, 0.16, 25);

/// Quiet fill (empty heatmap cells, grid): white 16 % in dark, hue-tinted
/// 20 % in light (design `MeterDetail` bars).
Color expensesChartHair(HoomiGlass g) => g.dark
    ? HoomiColors.oklch(1, 0, 0, 0.16)
    : HoomiColors.oklch(0.5, 0.05, _hue, 0.2);

/// Hue offsets from the module hue for series 1.., widest gaps first.
const _seriesHueOffsets = <double>[180, 60, 240, 120, 300, 90, 210, 150, 270];

/// Colour of series [index] (wallets, flow targets, uncoloured categories):
/// the highlight first, then hues well away from it at one lightness.
Color expensesChartSeriesColor(int index) {
  if (index == 0) return expensesChartHighlight();
  final slot = index - 1;
  final lap = slot ~/ _seriesHueOffsets.length;
  return HoomiColors.oklch(
    0.6,
    lap.isEven ? 0.14 : 0.09,
    (_hue + _seriesHueOffsets[slot % _seriesHueOffsets.length]) % 360,
  );
}

/// Axis label style (12/700 inkMuted).
TextStyle expensesChartAxisStyle(BuildContext context) =>
    hText(context, 12, weight: FontWeight.w700, color: context.glass.inkMuted);

/// Legend / small label style (13/600 inkSoft).
TextStyle expensesChartLegendStyle(BuildContext context) =>
    hText(context, 13, weight: FontWeight.w600, color: context.glass.inkSoft);

/// Horizontal grid line in hair.
FlLine expensesChartGridLine(BuildContext context) =>
    FlLine(color: context.glass.hair, strokeWidth: 1);

/// Round legend swatch + label.
class ExpensesChartLegendItem extends StatelessWidget {
  const ExpensesChartLegendItem({
    super.key,
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: expensesChartLegendStyle(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
