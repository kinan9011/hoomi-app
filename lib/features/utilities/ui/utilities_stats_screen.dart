import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final _meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut, ({String meterId, MeterStatsPeriod period})>(
  (ref, params) => ref
      .watch(utilitiesRepositoryProvider)
      .fetchMeterStats(params.meterId, params.period),
);

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesStatsScreen extends ConsumerWidget {
  const UtilitiesStatsScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.utilitiesStatsTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.utilitiesStatsPeriod7d),
              Tab(text: l10n.utilitiesStatsPeriod1m),
              Tab(text: l10n.utilitiesStatsPeriod3m),
              Tab(text: l10n.utilitiesStatsPeriod1y),
            ],
          ),
        ),
        body: _StatsTabBody(meterId: meterId),
      ),
    );
  }
}

// ─── Tab Body ─────────────────────────────────────────────────────────────────

class _StatsTabBody extends ConsumerStatefulWidget {
  const _StatsTabBody({required this.meterId});

  final String meterId;

  @override
  ConsumerState<_StatsTabBody> createState() => _StatsTabBodyState();
}

class _StatsTabBodyState extends ConsumerState<_StatsTabBody> {
  TabController? _tabController;

  static const _periods = [
    MeterStatsPeriod.d7,
    MeterStatsPeriod.m1,
    MeterStatsPeriod.m3,
    MeterStatsPeriod.y1,
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newController = DefaultTabController.of(context);
    if (_tabController != newController) {
      _tabController?.removeListener(_onTabChange);
      _tabController = newController;
      _tabController?.addListener(_onTabChange);
    }
  }

  void _onTabChange() {
    if (_tabController?.indexIsChanging ?? true) return;
    setState(() {});
  }

  @override
  void dispose() {
    _tabController?.removeListener(_onTabChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabIndex = DefaultTabController.of(context).index;
    final period = _periods[tabIndex];
    final statsAsync = ref.watch(
      _meterStatsProvider((meterId: widget.meterId, period: period)),
    );

    return statsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => ErrorView(
        message: l10n.utilitiesStatsLoadError,
        retryLabel: l10n.retry,
        onRetry: () => ref.refresh(
          _meterStatsProvider((meterId: widget.meterId, period: period)),
        ),
      ),
      data: (stats) => _buildStatsView(context, stats, l10n),
    );
  }

  Widget _buildStatsView(
    BuildContext context,
    MeterStatsOut stats,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    if (stats.readings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.xl),
          child: Text(
            l10n.utilitiesStatsEmpty,
            style: TextStyle(color: colors.inkMuted),
          ),
        ),
      );
    }

    final spots = stats.readings
        .where((r) => r.recordedAt != null)
        .map(
          (r) => FlSpot(
            r.recordedAt!.millisecondsSinceEpoch.toDouble(),
            r.value,
          ),
        )
        .toList();

    final anomalies = stats.readings.where((r) => r.isAnomaly).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (spots.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: colors.accent,
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              colors.accent.withValues(alpha: 0.3),
                              colors.accent.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            final date = DateTime.fromMillisecondsSinceEpoch(
                              value.toInt(),
                            );
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                DateFormat('MMM d').format(date),
                                style: theme.textTheme.bodySmall,
                              ),
                            );
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    gridData: const FlGridData(
                      show: true,
                      drawHorizontalLine: true,
                      drawVerticalLine: false,
                    ),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Text(
              l10n.utilitiesStatsAnomaliesHeading,
              style: theme.textTheme.titleMedium,
            ),
          ),
          if (anomalies.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Text(
                l10n.utilitiesStatsNoAnomalies,
                style: TextStyle(color: colors.inkMuted),
              ),
            )
          else
            ...anomalies.map(
              (r) => Container(
                color: colors.warning.withValues(alpha: 0.12),
                child: _ReadingRow(reading: r),
              ),
            ),
          const Divider(),
          ...stats.readings.map((r) => _ReadingRow(reading: r)),
        ],
      ),
    );
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

class _ReadingRow extends StatelessWidget {
  const _ReadingRow({required this.reading});

  final AnnotatedReading reading;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: Text(reading.value.toStringAsFixed(2)),
      subtitle: Text(reading.mode.name),
      trailing: reading.recordedAt != null
          ? Text(
              DateFormat('dd MMM yyyy').format(reading.recordedAt!),
              style: Theme.of(context).textTheme.bodySmall,
            )
          : null,
    );
  }
}
