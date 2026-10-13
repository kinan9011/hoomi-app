import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Pie chart of expenses grouped by category. Slices colored by the backend's
/// `color` field, with a side legend showing category name + percentage.
class ExpensesCategoriesPieChart extends StatelessWidget {
  const ExpensesCategoriesPieChart({super.key, required this.rows});

  final List<CategoryStatRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: AspectRatio(
            aspectRatio: 1,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 32,
                sections: [
                  for (final r in rows)
                    PieChartSectionData(
                      color: _parseColor(r.color, theme),
                      value: major(r),
                      // Labels on slivers under 5% overlap their neighbours.
                      title: major(r) / total >= 0.05
                          ? NumberFormat.percentPattern(
                              locale,
                            ).format(major(r) / total)
                          : '',
                      // Category colours are user-picked: pick the label
                      // ink by slice luminance, not by theme.
                      titleStyle: theme.textTheme.bodySmall?.copyWith(
                        color:
                            _parseColor(r.color, theme).computeLuminance() > 0.5
                            ? Colors.black87
                            : Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                      radius: 60,
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: HoomiSpacing.md),
        Expanded(
          flex: 2,
          // A Column (not a nested ListView) so drags on the legend still
          // scroll the dashboard.
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final r in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _parseColor(r.color, theme),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Text(
                          r.categoryName,
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        fmt.format(major(r)),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

Color _parseColor(String hex, ThemeData theme) {
  final cleaned = hex.replaceAll('#', '');
  if (cleaned.length != 6) {
    return theme.colorScheme.primary;
  }
  final value = int.tryParse('FF$cleaned', radix: 16);
  if (value == null) return theme.colorScheme.primary;
  return Color(value);
}
