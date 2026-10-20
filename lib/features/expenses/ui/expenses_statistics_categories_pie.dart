import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';
import 'widgets/expenses_chart_style.dart';

/// Pie chart of expenses grouped by category. Slices keep the category's own
/// (user-picked) `color`; a missing or invalid colour falls back to the
/// module chart palette. Side legend with category name + amount; stacked
/// under the pie when the card is narrow.
class ExpensesCategoriesPieChart extends StatelessWidget {
  const ExpensesCategoriesPieChart({super.key, required this.rows});

  final List<CategoryStatRow> rows;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    // Wire amounts are int64 cents — chart in major units.
    double major(CategoryStatRow r) => r.displayAmount.abs() / 100;
    final total = rows.fold<double>(0, (sum, r) => sum + major(r));

    // An all-zero breakdown would hand fl_chart a 0-sum pie (NaN angles).
    if (rows.isEmpty || total <= 0) {
      return EmptyStateView(
        icon: Icons.pie_chart_outline,
        title: l10n.expensesStatisticsCategoriesEmpty,
      );
    }

    final currencies = {
      for (final r in rows)
        if (r.currency.isNotEmpty) r.currency.toUpperCase(),
    };
    // Only attach a symbol when every row shares one currency; mixed
    // currencies are listed per row by the backend and can't share a symbol.
    final fmt = currencies.length == 1
        ? NumberFormat.compactSimpleCurrency(
            locale: locale,
            name: currencies.first,
          )
        : NumberFormat.compact(locale: locale);

    final colors = [
      for (var i = 0; i < rows.length; i++) _parseColor(rows[i].color, i),
    ];
    final pie = AspectRatio(
      aspectRatio: 1,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 32,
          sections: [
            for (var i = 0; i < rows.length; i++)
              PieChartSectionData(
                color: colors[i],
                value: major(rows[i]),
                // Labels on slivers under 5% overlap their neighbours.
                title: major(rows[i]) / total >= 0.05
                    ? NumberFormat.percentPattern(
                        locale,
                      ).format(major(rows[i]) / total)
                    : '',
                // Category colours are user-picked: pick the label ink by
                // slice luminance, not by theme.
                titleStyle: hText(
                  context,
                  12,
                  weight: FontWeight.w700,
                  color: colors[i].computeLuminance() > 0.5
                      ? Colors.black87
                      : Colors.white,
                ),
                radius: 60,
              ),
          ],
        ),
      ),
    );
    // A Column (not a nested ListView) so drags on the legend still scroll
    // the dashboard.
    final legend = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < rows.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: colors[i],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    rows[i].categoryName,
                    style: expensesChartLegendStyle(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  fmt.format(major(rows[i])),
                  style: expensesChartAxisStyle(context),
                ),
              ],
            ),
          ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < 360) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: SizedBox(
                  width: box.maxWidth.clamp(0, 220).toDouble(),
                  child: pie,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              legend,
            ],
          );
        }
        return Row(
          children: [
            Expanded(flex: 3, child: pie),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(flex: 2, child: legend),
          ],
        );
      },
    );
  }
}

Color _parseColor(String hex, int index) {
  final cleaned = hex.replaceAll('#', '');
  final value = cleaned.length == 6
      ? int.tryParse('FF$cleaned', radix: 16)
      : null;
  return value == null ? expensesChartSeriesColor(index) : Color(value);
}
