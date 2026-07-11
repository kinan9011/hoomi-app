import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Pie chart of expenses grouped by category. Slices colored by the backend's
/// `color` field, with a side legend showing category name + percentage.
class ExpensesCategoriesPieChart extends StatelessWidget {
  const ExpensesCategoriesPieChart({
    super.key,
    required this.rows,
  });

  final List<CategoryStatRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsCategoriesEmpty);
    }

    final total = rows.fold<double>(
      0,
      (sum, r) => sum + r.displayAmount.abs(),
    );
    final fmt = NumberFormat.compact(locale: locale);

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
                      value: r.displayAmount.abs(),
                      title: total > 0
                          ? '${((r.displayAmount.abs() / total) * 100).toStringAsFixed(0)}%'
                          : '',
                      titleStyle: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onPrimary,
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
          child: ListView(
            shrinkWrap: true,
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
                        fmt.format(r.displayAmount.abs()),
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

class _EmptyLabel extends StatelessWidget {
  const _EmptyLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Center(
        child: Text(
          text,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
