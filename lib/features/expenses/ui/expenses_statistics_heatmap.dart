import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// 7×N heatmap (weekday × week). Intensity = `amount / maxAmount`. 0 values
/// render as the surface color. Empty when no rows.
class ExpensesHeatmapChart extends StatelessWidget {
  const ExpensesHeatmapChart({super.key, required this.rows});

  final List<HeatmapDayRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsHeatmapEmpty);
    }

    final sorted = <HeatmapDayRow>[...rows]
      ..sort((a, b) => a.date.compareTo(b.date));
    final maxAmount = sorted.fold<double>(
      0,
      (m, r) => r.displayAmount.abs() > m ? r.displayAmount.abs() : m,
    );

    final byDate = <String, HeatmapDayRow>{for (final r in sorted) r.date: r};
    final firstDate = _parseDate(sorted.first.date);
    final lastDate = _parseDate(sorted.last.date);
    if (firstDate == null || lastDate == null) {
      return _EmptyLabel(text: l10n.expensesStatisticsHeatmapEmpty);
    }
    final days = lastDate.difference(firstDate).inDays;
    final weeks = (days ~/ 7) + 1;

    return SizedBox(
      height: 180,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _WeekdayLabel('M'),
                _WeekdayLabel('W'),
                _WeekdayLabel('F'),
                _WeekdayLabel('S'),
              ],
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var w = 0; w < weeks; w++)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1),
                        child: Column(
                          children: [
                            for (var d = 0; d < 7; d++)
                              () {
                                final cellDate = firstDate.add(
                                  Duration(days: w * 7 + d),
                                );
                                if (cellDate.isAfter(lastDate)) {
                                  return const SizedBox.square(
                                    dimension: _kCell,
                                  );
                                }
                                final key = _formatDate(cellDate);
                                final row = byDate[key];
                                final intensity =
                                    (maxAmount <= 0 || row == null)
                                    ? 0.0
                                    : row.displayAmount.abs() / maxAmount;
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 1,
                                  ),
                                  child: Container(
                                    width: _kCell,
                                    height: _kCell,
                                    decoration: BoxDecoration(
                                      color: intensity == 0
                                          ? theme
                                                .colorScheme
                                                .surfaceContainerHighest
                                          : Color.lerp(
                                              theme
                                                  .colorScheme
                                                  .surfaceContainerHighest,
                                              theme.colorScheme.primary,
                                              intensity.clamp(0.05, 1.0),
                                            ),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                );
                              }(),
                          ],
                        ),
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

  static const double _kCell = 16;

  DateTime? _parseDate(String s) {
    final parts = s.split('-');
    if (parts.length != 3) return null;
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;
    return DateTime(y, m, d);
  }

  String _formatDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

class _WeekdayLabel extends StatelessWidget {
  const _WeekdayLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      label,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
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
