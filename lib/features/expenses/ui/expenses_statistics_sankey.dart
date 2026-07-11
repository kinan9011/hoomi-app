import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Sankey-style stacked-bar approximation. fl_chart 0.70.2 has no Sankey
/// widget; we render one horizontal `BarChart` rod per unique source, with
/// each `SankeyFlowRow` as a stacked rod-segment sized by `value`.
class ExpensesSankeyChart extends StatelessWidget {
  const ExpensesSankeyChart({
    super.key,
    required this.rows,
  });

  final List<SankeyFlowRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsSankeyEmpty);
    }

    final sources = <String>{for (final r in rows) r.source}.toList()..sort();
    final targets = <String>{for (final r in rows) r.target}.toList()..sort();
    final bySource = <String, List<SankeyFlowRow>>{};
    for (final r in rows) {
      bySource.putIfAbsent(r.source, () => []).add(r);
    }

    final targetColors = <String, Color>{};
    const palette = <Color>[
      Color(0xFF1976D2),
      Color(0xFFD32F2F),
      Color(0xFF388E3C),
      Color(0xFFF57C00),
      Color(0xFF7B1FA2),
      Color(0xFF0288D1),
      Color(0xFFC2185B),
      Color(0xFF5D4037),
    ];
    for (var i = 0; i < targets.length; i++) {
      targetColors[targets[i]] = palette[i % palette.length];
    }

    final maxY = rows.fold<double>(0, (m, r) {
      final total = bySource[r.source]!
          .fold<double>(0, (sum, x) => sum + x.displayValue.abs());
      return total > m ? total : m;
    });
    final pad = (maxY * 0.1).clamp(1.0, double.infinity);

    final groups = <BarChartGroupData>[];
    for (var i = 0; i < sources.length; i++) {
      final source = sources[i];
      final flows = bySource[source]!;
      double cursor = 0;
      final rods = <BarChartRodStackItem>[];
      for (final flow in flows) {
        final h = flow.displayValue.abs();
        if (h <= 0) continue;
        rods.add(
          BarChartRodStackItem(
            cursor,
            cursor + h,
            targetColors[flow.target] ?? theme.colorScheme.primary,
          ),
        );
        cursor += h;
      }
      groups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: cursor,
              rodStackItems: rods,
              width: 18,
              borderRadius: BorderRadius.circular(2),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 240,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: Column(
          children: [
            Expanded(
              child: BarChart(
                BarChartData(
                  maxY: maxY + pad,
                  barGroups: groups,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 || i >= sources.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              sources[i],
                              style: theme.textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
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
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.xs,
              children: [
                for (final t in targets)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: targetColors[t],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        t,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
        ),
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
