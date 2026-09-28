import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/data/utilities_repository.dart';
import '../../utilities/models/utilities_models.dart';

class WidgetConsumptionTrend extends ConsumerWidget {
  const WidgetConsumptionTrend({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_consumptionTrendProvider);
    return _TrendCard(
      title: l10n.utilitiesWidgetTrendTitle,
      child: async.when(
        loading: () => const SizedBox(height: 120, child: LoadingView()),
        error: (error, _) => ErrorView(
          message: l10n.utilitiesErrorState,
          onRetry: () => ref.invalidate(_consumptionTrendProvider),
          retryLabel: l10n.retry,
        ),
        data: (rows) => rows.isEmpty
            ? Text(l10n.utilitiesEmptyHeading)
            : Column(
                children: [
                  for (var i = 0; i < rows.length; i++) ...[
                    _TrendRow(row: rows[i]),
                    if (i != rows.length - 1)
                      const SizedBox(height: HoomiSpacing.sm),
                  ],
                ],
              ),
      ),
    );
  }
}

final _consumptionTrendProvider =
    FutureProvider.autoDispose<List<_TrendRowData>>((ref) async {
      final repo = ref.watch(utilitiesRepositoryProvider);
      final meters = await repo.fetchMeters();
      final rows = await Future.wait(
        meters.map((meter) async {
          MeterStatsOut? stats;
          try {
            stats = await repo.fetchMeterStats(
              meter.id,
              query: const StatsQuery(granularity: StatsGranularity.month),
            );
          } catch (_) {}
          return _TrendRowData(meter: meter, stats: stats);
        }),
      );
      return rows;
    });

class _TrendRowData {
  const _TrendRowData({required this.meter, required this.stats});

  final MeterOut meter;
  final MeterStatsOut? stats;
}

class _TrendCard extends StatelessWidget {
  const _TrendCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.show_chart_outlined, color: colors.accent, size: 20),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _TrendRow extends StatelessWidget {
  const _TrendRow({required this.row});

  final _TrendRowData row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final buckets =
        row.stats?.timeSeries.takeLast(6).toList(growable: false) ??
        const <TimeSeriesBucket>[];
    final spots = [
      for (var i = 0; i < buckets.length; i++)
        FlSpot(i.toDouble(), buckets[i].consumption),
    ];

    return Row(
      children: [
        SizedBox(
          width: 112,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                row.meter.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                row.meter.unit,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: SizedBox(
            height: 52,
            child: spots.length < 2
                ? Center(
                    child: Text(
                      l10n.utilitiesWidgetNoData,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  )
                : LineChart(
                    LineChartData(
                      minY: 0,
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: colors.accent,
                          barWidth: 2,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            color: colors.accent.withValues(alpha: 0.12),
                          ),
                        ),
                      ],
                      titlesData: const FlTitlesData(show: false),
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      lineTouchData: const LineTouchData(enabled: false),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

extension _LastBuckets on List<TimeSeriesBucket> {
  Iterable<TimeSeriesBucket> takeLast(int count) {
    if (length <= count) return this;
    return skip(length - count);
  }
}
