import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Line chart: one line per account. Empty when no points.
class ExpensesAssetTrendsLineChart extends StatelessWidget {
  const ExpensesAssetTrendsLineChart({
    super.key,
    required this.rows,
  });

  final List<AssetTrendPoint> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (rows.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsAssetTrendsEmpty);
    }

    final palette = _accountPalette(rows.map((r) => r.accountId).toSet());
    final byAccount = <String, List<AssetTrendPoint>>{};
    for (final r in rows) {
      byAccount.putIfAbsent(r.accountId, () => []).add(r);
    }
    final lines = <LineChartBarData>[];
    for (final entry in byAccount.entries) {
      final points = entry.value
        ..sort((a, b) => a.date.compareTo(b.date));
      final spots = <FlSpot>[];
      for (var i = 0; i < points.length; i++) {
        spots.add(FlSpot(i.toDouble(), points[i].displayBalance));
      }
      if (spots.isEmpty) continue;
      lines.add(
        LineChartBarData(
          spots: spots,
          isCurved: false,
          color: palette[entry.key]!,
          barWidth: 2,
          dotData: const FlDotData(show: false),
        ),
      );
    }
    if (lines.isEmpty) {
      return _EmptyLabel(text: l10n.expensesStatisticsAssetTrendsEmpty);
    }
    double minY = double.infinity;
    double maxY = -double.infinity;
    for (final l in lines) {
      for (final s in l.spots) {
        if (s.y < minY) minY = s.y;
        if (s.y > maxY) maxY = s.y;
      }
    }
    final pad = ((maxY - minY).abs() * 0.1).clamp(1.0, double.infinity);
    final maxX = lines
        .map((l) => l.spots.length)
        .fold<int>(0, (a, b) => a > b ? a : b);

    return SizedBox(
      height: 220,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        child: LineChart(
          LineChartData(
            minY: minY - pad,
            maxY: maxY + pad,
            minX: 0,
            maxX: (maxX - 1).toDouble().clamp(0.0, double.infinity),
            lineBarsData: lines,
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 24,
                  getTitlesWidget: (value, meta) {
                    final anyAccount = byAccount.values.first;
                    final i = value.round();
                    if (i < 0 || i >= anyAccount.length) {
                      return const SizedBox.shrink();
                    }
                    final date = _parseDate(anyAccount[i].date);
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(
                        DateFormat('MM/dd').format(date),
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
                      NumberFormat.compact(
                        locale: Localizations.localeOf(context).toString(),
                      ).format(value),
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
    );
  }
}

DateTime _parseDate(String s) {
  final parts = s.split('-');
  if (parts.length != 3) return DateTime.fromMillisecondsSinceEpoch(0);
  final y = int.tryParse(parts[0]) ?? 1970;
  final m = int.tryParse(parts[1]) ?? 1;
  final d = int.tryParse(parts[2]) ?? 1;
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
    for (var i = 0; i < sorted.length; i++)
      sorted[i]: base[i % base.length],
  };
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
