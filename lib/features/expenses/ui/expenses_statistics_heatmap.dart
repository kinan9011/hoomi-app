import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// 7×N heatmap (weekday rows × week columns, weeks start on Monday).
/// Intensity = `amount / maxAmount`. 0 values render as the surface color.
/// Empty when no rows.
class ExpensesHeatmapChart extends StatelessWidget {
  const ExpensesHeatmapChart({super.key, required this.rows});

  final List<HeatmapDayRow> rows;

  static const double _kCell = 16;
  static const double _kGap = 2;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final byDate = <String, HeatmapDayRow>{};
    for (final r in rows) {
      if (_parseDate(r.date) != null) byDate[r.date] = r;
    }
    if (byDate.isEmpty) {
      return EmptyStateView(
        icon: Icons.grid_on_outlined,
        title: l10n.expensesStatisticsHeatmapEmpty,
      );
    }

    final sortedKeys = byDate.keys.toList()..sort();
    final maxAmount = byDate.values.fold<double>(
      0,
      (m, r) => r.displayAmount.abs() > m ? r.displayAmount.abs() : m,
    );
    // Dates are UTC so day arithmetic never trips over a DST switch (a local
    // midnight + 24h can land on 23:00 of the same day).
    final firstDay = _parseDate(sortedKeys.first)!;
    final lastDate = _parseDate(sortedKeys.last)!;
    // Align the grid to the Monday on/before the first day so each row is a
    // real weekday (backend weekly buckets are ISO/Monday-based too).
    final gridStart = firstDay.subtract(
      Duration(days: firstDay.weekday - DateTime.monday),
    );
    final weeks = lastDate.difference(gridStart).inDays ~/ 7 + 1;

    final weekdayFmt = DateFormat.E(locale);
    final narrowFmt = DateFormat('EEEEE', locale);
    final dayFmt = DateFormat.yMMMd(locale);
    final amountFmt = NumberFormat.compact(locale: locale);
    // 2024-01-01 is a Monday: rows 0..6 map to Mon..Sun.
    final monday = DateTime.utc(2024, 1, 1);
    final labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return SizedBox(
      height: 7 * (_kCell + _kGap) + HoomiSpacing.sm,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                for (var d = 0; d < 7; d++)
                  SizedBox(
                    height: _kCell + _kGap,
                    child: Center(
                      child: d.isEven
                          ? Text(
                              narrowFmt.format(monday.add(Duration(days: d))),
                              semanticsLabel: weekdayFmt.format(
                                monday.add(Duration(days: d)),
                              ),
                              style: labelStyle,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                // Open on the most recent weeks (the end of the range).
                reverse: true,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var w = 0; w < weeks; w++)
                      Column(
                        children: [
                          for (var d = 0; d < 7; d++)
                            _cell(
                              theme: theme,
                              l10n: l10n,
                              date: gridStart.add(Duration(days: w * 7 + d)),
                              firstDay: firstDay,
                              lastDate: lastDate,
                              byDate: byDate,
                              maxAmount: maxAmount,
                              dayFmt: dayFmt,
                              amountFmt: amountFmt,
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell({
    required ThemeData theme,
    required AppLocalizations l10n,
    required DateTime date,
    required DateTime firstDay,
    required DateTime lastDate,
    required Map<String, HeatmapDayRow> byDate,
    required double maxAmount,
    required DateFormat dayFmt,
    required NumberFormat amountFmt,
  }) {
    const box = SizedBox.square(dimension: _kCell + _kGap);
    if (date.isBefore(firstDay) || date.isAfter(lastDate)) return box;
    final row = byDate[_formatDate(date)];
    final intensity = (maxAmount <= 0 || row == null)
        ? 0.0
        : row.displayAmount.abs() / maxAmount;
    final empty = theme.colorScheme.surfaceContainerHighest;
    final cell = Padding(
      padding: const EdgeInsets.all(_kGap / 2),
      child: Container(
        width: _kCell,
        height: _kCell,
        decoration: BoxDecoration(
          color: intensity == 0
              ? empty
              : Color.lerp(
                  empty,
                  theme.colorScheme.primary,
                  intensity.clamp(0.15, 1.0),
                ),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
    if (row == null) return cell;
    return Tooltip(
      message: l10n.expensesStatisticsHeatmapCellTooltip(
        dayFmt.format(date),
        row.count,
        // Wire amounts are int64 cents.
        amountFmt.format(row.displayAmount.abs() / 100),
      ),
      child: cell,
    );
  }

  static DateTime? _parseDate(String s) {
    final parts = s.split('-');
    if (parts.length != 3) return null;
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;
    return DateTime.utc(y, m, d);
  }

  static String _formatDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
