import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Line chart: one line per account over a shared date axis. Empty when no
/// points. [accountNames] (id → name) feeds the legend; unknown ids fall back
/// to a short id.
class ExpensesAssetTrendsLineChart extends StatelessWidget {
  const ExpensesAssetTrendsLineChart({
    super.key,
    required this.rows,
    this.accountNames = const {},
  });

  final List<AssetTrendPoint> rows;
  final Map<String, String> accountNames;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    // The backend only emits a point on days an account changed, so accounts
    // have different date sets. Plot every line against the union of dates
    // (not per-account indexes) or the lines drift apart.
    final dates = <String>{
      for (final r in rows)
        if (_parseDate(r.date) != null) r.date,
    }.toList()..sort();
    if (dates.isEmpty) {
      return EmptyStateView(
        icon: Icons.show_chart,
        title: l10n.expensesStatisticsAssetTrendsEmpty,
      );
    }
    final xOf = <String, int>{
      for (var i = 0; i < dates.length; i++) dates[i]: i,
    };

    final byAccount = <String, List<AssetTrendPoint>>{};
    for (final r in rows) {
      if (!xOf.containsKey(r.date)) continue;
      byAccount.putIfAbsent(r.accountId, () => []).add(r);
    }
    final palette = _accountPalette(byAccount.keys.toSet());
    final lines = <LineChartBarData>[];
    double minY = double.infinity;
    double maxY = -double.infinity;
    for (final entry in byAccount.entries) {
      final points = [...entry.value]..sort((a, b) => a.date.compareTo(b.date));
      final spots = <FlSpot>[
        for (final p in points)
          // Wire balances are int64 cents — chart in major units.
          FlSpot(xOf[p.date]!.toDouble(), p.displayBalance / 100),
      ];
      for (final s in spots) {
        if (s.y < minY) minY = s.y;
        if (s.y > maxY) maxY = s.y;
      }
      lines.add(
        LineChartBarData(
          spots: spots,
          isCurved: false,
          color: palette[entry.key]!,
          barWidth: 2,
          // A lone point has no line segment — draw its dot so it's visible.
          dotData: FlDotData(show: spots.length == 1),
        ),
      );
    }

    final pad = ((maxY - minY).abs() * 0.1).clamp(1.0, double.infinity);
    final lastX = (dates.length - 1).toDouble();
    // A single date would give minX == maxX (zero-width axis); widen it.
    final minX = dates.length == 1 ? -1.0 : 0.0;
    final maxX = dates.length == 1 ? 1.0 : lastX;
    final labelInterval = dates.length <= 6
        ? 1.0
        : (dates.length / 5).ceilToDouble();
    final dateFmt = DateFormat.Md(locale);
    final amountFmt = NumberFormat.compact(locale: locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 220,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: LineChart(
              LineChartData(
                minY: minY - pad,
                maxY: maxY + pad,
                minX: minX,
                maxX: maxX,
                lineBarsData: lines,
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24,
                      interval: labelInterval,
                      getTitlesWidget: (value, meta) {
                        final i = value.round();
                        if (value != i.toDouble() ||
                            i < 0 ||
                            i >= dates.length) {
                          return const SizedBox.shrink();
                        }
                        return SideTitleWidget(
                          meta: meta,
                          child: Text(
                            dateFmt.format(_parseDate(dates[i])!),
                            style: theme.textTheme.bodySmall,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 48,
                      getTitlesWidget: (value, meta) => SideTitleWidget(
                        meta: meta,
                        child: Text(
                          amountFmt.format(value),
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: theme.colorScheme.outlineVariant,
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.xs,
          children: [
            for (final id in byAccount.keys)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: palette[id],
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      accountNames[id] ??
                          (id.length > 8 ? id.substring(0, 8) : id),
                      style: theme.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

DateTime? _parseDate(String s) {
  final parts = s.split('-');
  if (parts.length != 3) return null;
  final y = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  final d = int.tryParse(parts[2]);
  if (y == null || m == null || d == null) return null;
  return DateTime(y, m, d);
}

Map<String, Color> _accountPalette(Set<String> accountIds) {
  const base = <Color>[
    Color(0xFF1976D2),
    Color(0xFFD32F2F),
    Color(0xFF388E3C),
    Color(0xFFF57C00),
    Color(0xFF7B1FA2),
    Color(0xFF0288D1),
    Color(0xFFC2185B),
  ];
  final sorted = accountIds.toList()..sort();
  return <String, Color>{
    for (var i = 0; i < sorted.length; i++) sorted[i]: base[i % base.length],
  };
}
