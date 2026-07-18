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

// ─── Period / Range ───────────────────────────────────────────────────────────

enum StatsPeriod {
  oneDay,
  sevenDays,
  oneMonth,
  threeMonths,
  oneYear,
  calendarYear,
  max,
  custom,
}

class _RangeSelection {
  const _RangeSelection({
    required this.from,
    required this.to,
    required this.granularity,
  });

  final DateTime from;
  final DateTime to;
  final StatsGranularity granularity;
}

StatsGranularity _autoGranularity(Duration range) {
  final days = range.inDays;
  if (days <= 90) return StatsGranularity.day;
  if (days <= 365) return StatsGranularity.week;
  final years = range.inDays / 365.0;
  if (years <= 3) return StatsGranularity.month;
  if (years <= 10) return StatsGranularity.quarter;
  return StatsGranularity.year;
}

_RangeSelection _rangeFor(StatsPeriod period, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  switch (period) {
    case StatsPeriod.oneDay:
      final from = today.subtract(const Duration(days: 1));
      return _RangeSelection(
        from: from,
        to: today,
        granularity: StatsGranularity.day,
      );
    case StatsPeriod.sevenDays:
      final from = today.subtract(const Duration(days: 7));
      return _RangeSelection(
        from: from,
        to: today,
        granularity: _autoGranularity(const Duration(days: 7)),
      );
    case StatsPeriod.oneMonth:
      final from = today.subtract(const Duration(days: 30));
      return _RangeSelection(
        from: from,
        to: today,
        granularity: _autoGranularity(const Duration(days: 30)),
      );
    case StatsPeriod.threeMonths:
      final from = today.subtract(const Duration(days: 90));
      return _RangeSelection(
        from: from,
        to: today,
        granularity: _autoGranularity(const Duration(days: 90)),
      );
    case StatsPeriod.oneYear:
      final from = today.subtract(const Duration(days: 365));
      return _RangeSelection(
        from: from,
        to: today,
        granularity: _autoGranularity(const Duration(days: 365)),
      );
    case StatsPeriod.calendarYear:
      final from = DateTime(today.year, 1, 1);
      return _RangeSelection(
        from: from,
        to: today,
        granularity: _autoGranularity(today.difference(from)),
      );
    case StatsPeriod.max:
      return _RangeSelection(
        from: DateTime(2000),
        to: today,
        granularity: _autoGranularity(today.difference(DateTime(2000))),
      );
    case StatsPeriod.custom:
      return _RangeSelection(
        from: today.subtract(const Duration(days: 30)),
        to: today,
        granularity: StatsGranularity.day,
      );
  }
}

String _granularityLabel(StatsGranularity g, AppLocalizations l10n) {
  return switch (g) {
    StatsGranularity.day => l10n.utilitiesStatsGranularityDay,
    StatsGranularity.week => l10n.utilitiesStatsGranularityWeek,
    StatsGranularity.month => l10n.utilitiesStatsGranularityMonth,
    StatsGranularity.quarter => l10n.utilitiesStatsGranularityQuarter,
    StatsGranularity.year => l10n.utilitiesStatsGranularityYear,
  };
}

// ─── Providers ────────────────────────────────────────────────────────────────

final _statsQueryProvider = StateProvider.autoDispose<_StatsQueryParams>(
  (ref) => const _StatsQueryParams(),
);

class _StatsQueryParams {
  const _StatsQueryParams({this.range, this.compare = false});

  final _RangeSelection? range;
  final bool compare;

  _StatsQueryParams copyWith({_RangeSelection? range, bool? compare}) {
    return _StatsQueryParams(
      range: range ?? this.range,
      compare: compare ?? this.compare,
    );
  }
}

final _meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut, String>((ref, meterId) async {
      final params = ref.watch(_statsQueryProvider);
      final repo = ref.watch(utilitiesRepositoryProvider);
      final range = params.range;
      if (range == null) {
        return repo.fetchMeterStats(meterId);
      }
      return repo.fetchMeterStats(
        meterId,
        query: StatsQuery(
          granularity: range.granularity,
          from: range.from,
          to: range.to,
        ),
      );
    });

final _comparisonStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut?, String>((ref, meterId) async {
      final params = ref.watch(_statsQueryProvider);
      if (!params.compare || params.range == null) return null;
      final repo = ref.watch(utilitiesRepositoryProvider);
      final range = params.range;
      final span = range!.to.difference(range.from);
      final priorTo = range.from.subtract(const Duration(seconds: 1));
      final priorFrom = priorTo.subtract(span);
      return repo.fetchMeterStats(
        meterId,
        query: StatsQuery(
          granularity: range.granularity,
          from: priorFrom,
          to: priorTo,
          compare: 'prior',
        ),
      );
    });

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesStatsScreen extends ConsumerWidget {
  const UtilitiesStatsScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.utilitiesStatsTitle)),
      body: SafeArea(child: _StatsBody(meterId: meterId)),
    );
  }
}

class _StatsBody extends ConsumerStatefulWidget {
  const _StatsBody({required this.meterId});

  final String meterId;

  @override
  ConsumerState<_StatsBody> createState() => _StatsBodyState();
}

class _StatsBodyState extends ConsumerState<_StatsBody> {
  StatsPeriod _period = StatsPeriod.sevenDays;
  bool _showCost = false;
  bool _comparePrior = false;
  DateTime? _customFrom;
  DateTime? _customTo;
  StatsGranularity? _granularityOverride;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncQuery());
  }

  void _syncQuery() {
    final now = DateTime.now();
    _RangeSelection? range;
    if (_period == StatsPeriod.custom &&
        _customFrom != null &&
        _customTo != null) {
      final auto = _autoGranularity(_customTo!.difference(_customFrom!));
      range = _RangeSelection(
        from: _customFrom!,
        to: _customTo!,
        granularity: _granularityOverride ?? auto,
      );
    } else if (_period != StatsPeriod.custom) {
      final r = _rangeFor(_period, now);
      range = _RangeSelection(
        from: r.from,
        to: r.to,
        granularity: _granularityOverride ?? r.granularity,
      );
    }
    if (range != null) {
      ref.read(_statsQueryProvider.notifier).state = _StatsQueryParams(
        range: range,
        compare: _comparePrior,
      );
    }
  }

  Future<void> _pickCustomRange() async {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initialFrom = _customFrom ?? today.subtract(const Duration(days: 30));
    final initialTo = _customTo ?? today;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: today,
      initialDateRange: DateTimeRange(start: initialFrom, end: initialTo),
      helpText: l10n.utilitiesStatsCustomRangeTitle,
    );
    if (picked == null) return;
    if (picked.start.isAfter(picked.end) ||
        picked.start.isAfter(today) ||
        picked.end.isAfter(today)) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesStatsCustomInvalid)));
      return;
    }
    setState(() {
      _customFrom = picked.start;
      _customTo = picked.end;
      _period = StatsPeriod.custom;
      _granularityOverride = null;
    });
    _syncQuery();
  }

  void _setPeriod(StatsPeriod period) {
    if (period == StatsPeriod.custom) {
      _pickCustomRange();
      return;
    }
    setState(() {
      _period = period;
      _granularityOverride = null;
    });
    _syncQuery();
  }

  void _toggleCompare(bool value) {
    setState(() => _comparePrior = value);
    _syncQuery();
  }

  void _setGranularity(StatsGranularity? value) {
    setState(() => _granularityOverride = value);
    _syncQuery();
  }

  void _toggleShowCost(bool value) {
    setState(() => _showCost = value);
  }

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(_meterStatsProvider(widget.meterId));
    final comparisonAsync = ref.watch(_comparisonStatsProvider(widget.meterId));
    final l10n = AppLocalizations.of(context)!;

    return statsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => ErrorView(
        message: l10n.utilitiesStatsLoadError,
        retryLabel: l10n.retry,
        onRetry: () => ref.refresh(_meterStatsProvider(widget.meterId)),
      ),
      data: (stats) => _StatsView(
        stats: stats,
        comparisonAsync: comparisonAsync,
        period: _period,
        showCost: _showCost,
        comparePrior: _comparePrior,
        granularityOverride: _granularityOverride,
        onPeriodSelected: _setPeriod,
        onShowCostChanged: _toggleShowCost,
        onCompareChanged: _toggleCompare,
        onGranularityChanged: _setGranularity,
      ),
    );
  }
}

// ─── View ─────────────────────────────────────────────────────────────────────

class _StatsView extends StatelessWidget {
  const _StatsView({
    required this.stats,
    required this.comparisonAsync,
    required this.period,
    required this.showCost,
    required this.comparePrior,
    required this.granularityOverride,
    required this.onPeriodSelected,
    required this.onShowCostChanged,
    required this.onCompareChanged,
    required this.onGranularityChanged,
  });

  final MeterStatsOut stats;
  final AsyncValue<MeterStatsOut?> comparisonAsync;
  final StatsPeriod period;
  final bool showCost;
  final bool comparePrior;
  final StatsGranularity? granularityOverride;
  final ValueChanged<StatsPeriod> onPeriodSelected;
  final ValueChanged<bool> onShowCostChanged;
  final ValueChanged<bool> onCompareChanged;
  final ValueChanged<StatsGranularity?> onGranularityChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    final series = stats.timeSeries;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PeriodTabs(current: period, onSelected: onPeriodSelected),
          _GranularityRow(
            granularity: granularityOverride ?? _rangeGranularity(period),
            onChanged: onGranularityChanged,
          ),
          _StatsHeader(
            showCost: showCost,
            comparePrior: comparePrior,
            onShowCostChanged: onShowCostChanged,
            onCompareChanged: onCompareChanged,
          ),
          if (comparePrior)
            comparisonAsync.maybeWhen(
              data: (prior) => prior == null
                  ? const SizedBox.shrink()
                  : _DeltaStrip(current: stats, prior: prior),
              orElse: () => const SizedBox.shrink(),
            ),
          if (series.isEmpty)
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.xl),
              child: Center(
                child: Text(
                  l10n.utilitiesStatsEmpty,
                  style: TextStyle(color: colors.inkMuted),
                ),
              ),
            )
          else ...[
            _TilesRow(stats: stats),
            _ChartCard(series: series, showCost: showCost),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              child: Text(
                l10n.utilitiesStatsBucketCount(series.length),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            ),
          ],
          _DeviceBreakdown(items: stats.deviceBreakdown),
          _AnomaliesSection(anomalies: stats.anomalies),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    );
  }

  StatsGranularity _rangeGranularity(StatsPeriod period) {
    if (period == StatsPeriod.custom) return StatsGranularity.day;
    final r = _rangeFor(period, DateTime.now());
    return r.granularity;
  }
}

// ─── Period Tabs ──────────────────────────────────────────────────────────────

class _PeriodTabs extends StatelessWidget {
  const _PeriodTabs({required this.current, required this.onSelected});

  final StatsPeriod current;
  final ValueChanged<StatsPeriod> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = <(StatsPeriod, String)>[
      (StatsPeriod.oneDay, l10n.utilitiesStatsPeriod1d),
      (StatsPeriod.sevenDays, l10n.utilitiesStatsPeriod7d),
      (StatsPeriod.oneMonth, l10n.utilitiesStatsPeriod1m),
      (StatsPeriod.threeMonths, l10n.utilitiesStatsPeriod3m),
      (StatsPeriod.oneYear, l10n.utilitiesStatsPeriod1y),
      (StatsPeriod.calendarYear, l10n.utilitiesStatsPeriodYear),
      (StatsPeriod.max, l10n.utilitiesStatsPeriodMax),
      (StatsPeriod.custom, l10n.utilitiesStatsPeriodCustom),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Semantics(
        label: l10n.utilitiesStatsPeriodTabsSemantics,
        excludeSemantics: true,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final (p, label) in entries) ...[
                Semantics(
                  label: l10n.utilitiesStatsPeriodTabSemantics(label),
                  button: true,
                  selected: p == current,
                  child: ChoiceChip(
                    label: Text(label),
                    selected: p == current,
                    onSelected: (_) => onSelected(p),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Granularity Row ──────────────────────────────────────────────────────────

class _GranularityRow extends StatelessWidget {
  const _GranularityRow({required this.granularity, required this.onChanged});

  final StatsGranularity granularity;
  final ValueChanged<StatsGranularity?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final options = <StatsGranularity>[
      StatsGranularity.day,
      StatsGranularity.week,
      StatsGranularity.month,
      StatsGranularity.quarter,
      StatsGranularity.year,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Text(
            l10n.utilitiesStatsGranularityLabel(
              _granularityLabel(granularity, l10n),
            ),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('Auto'),
                    selected: false,
                    onSelected: (_) => onChanged(null),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  for (final g in options) ...[
                    ChoiceChip(
                      label: Text(_granularityLabel(g, l10n)),
                      selected: g == granularity,
                      onSelected: (_) => onChanged(g),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stats Header (Show Cost / Compare) ───────────────────────────────────────

class _StatsHeader extends StatelessWidget {
  const _StatsHeader({
    required this.showCost,
    required this.comparePrior,
    required this.onShowCostChanged,
    required this.onCompareChanged,
  });

  final bool showCost;
  final bool comparePrior;
  final ValueChanged<bool> onShowCostChanged;
  final ValueChanged<bool> onCompareChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Wrap(
        spacing: HoomiSpacing.md,
        runSpacing: HoomiSpacing.xs,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Switch(value: showCost, onChanged: onShowCostChanged),
              Text(l10n.utilitiesStatsShowCost),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: comparePrior,
                onChanged: (v) => onCompareChanged(v ?? false),
              ),
              Text(l10n.utilitiesStatsComparePrior),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Tiles Row ────────────────────────────────────────────────────────────────

class _TilesRow extends StatelessWidget {
  const _TilesRow({required this.stats});

  final MeterStatsOut stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final buckets = stats.timeSeries;
    final peak = _peakBucket(buckets);
    final avg = buckets.isEmpty
        ? 0.0
        : buckets.map((b) => b.consumption).reduce((a, b) => a + b) /
              buckets.length;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: _Tile(
              label: l10n.utilitiesStatsTotalUsage,
              value: stats.consumed.toStringAsFixed(2),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: _Tile(
              label: l10n.utilitiesStatsAverageBucket,
              value: avg.toStringAsFixed(2),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: _Tile(
              label: l10n.utilitiesStatsPeakUsage,
              value: peak == null ? '—' : peak.consumption.toStringAsFixed(2),
              semanticsLabel: peak == null
                  ? l10n.utilitiesStatsPeakUsage
                  : l10n.utilitiesStatsPeakOn(
                      peak.consumption.toStringAsFixed(2),
                      DateFormat('dd MMM yyyy').format(peak.at),
                    ),
              color: colors.warning,
            ),
          ),
        ],
      ),
    );
  }

  TimeSeriesBucket? _peakBucket(List<TimeSeriesBucket> buckets) {
    if (buckets.isEmpty) return null;
    return buckets.reduce((a, b) => a.consumption >= b.consumption ? a : b);
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.value,
    this.semanticsLabel,
    this.color,
  });

  final String label;
  final String value;
  final String? semanticsLabel;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Semantics(
      label: semanticsLabel ?? '$label: $value',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colors.hairline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Chart ────────────────────────────────────────────────────────────────────

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.series, required this.showCost});

  final List<TimeSeriesBucket> series;
  final bool showCost;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    final consumptionSpots = series
        .map(
          (b) => FlSpot(b.at.millisecondsSinceEpoch.toDouble(), b.consumption),
        )
        .toList();
    final costSpots = series
        .where((b) => b.cost != null)
        .map((b) => FlSpot(b.at.millisecondsSinceEpoch.toDouble(), b.cost!))
        .toList();

    final bars = <LineChartBarData>[
      LineChartBarData(
        spots: consumptionSpots,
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
    ];

    if (showCost && costSpots.isNotEmpty) {
      bars.add(
        LineChartBarData(
          spots: costSpots,
          isCurved: false,
          color: colors.warning,
          barWidth: 2,
          dashArray: const [4, 4],
          dotData: const FlDotData(show: false),
        ),
      );
    }

    final semanticsLabel = showCost
        ? '${l10n.semanticsLineChart}: ${l10n.utilitiesStatsTotalUsage} + '
              '${l10n.utilitiesStatsShowCost}'
        : '${l10n.semanticsLineChart}: ${l10n.utilitiesStatsTotalUsage}';

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Semantics(
        label: semanticsLabel,
        excludeSemantics: true,
        child: SizedBox(
          height: 240,
          child: LineChart(
            LineChartData(
              lineBarsData: bars,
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
                rightTitles: showCost
                    ? AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 48,
                          getTitlesWidget: (value, meta) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                NumberFormat.compact(
                                  locale: locale,
                                ).format(value),
                                style: theme.textTheme.bodySmall,
                              ),
                            );
                          },
                        ),
                      )
                    : const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 48,
                    getTitlesWidget: (value, meta) {
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          NumberFormat.compact(locale: locale).format(value),
                          style: theme.textTheme.bodySmall,
                        ),
                      );
                    },
                  ),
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
    );
  }
}

// ─── Delta Strip ──────────────────────────────────────────────────────────────

class _DeltaStrip extends StatelessWidget {
  const _DeltaStrip({required this.current, required this.prior});

  final MeterStatsOut current;
  final MeterStatsOut prior;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final consumptionPct = prior.consumed == 0
        ? null
        : (current.consumed - prior.consumed) / prior.consumed * 100.0;
    final currentCost = current.costToDate.total;
    final priorCost = prior.costToDate.total;
    final costPct = priorCost == 0
        ? null
        : (currentCost - priorCost) / priorCost * 100.0;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: _DeltaChip(
              label: l10n.utilitiesStatsDeltaConsumption,
              pct: consumptionPct,
              positiveColor: colors.danger,
              negativeColor: colors.success,
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: _DeltaChip(
              label: l10n.utilitiesStatsDeltaCost,
              pct: costPct,
              positiveColor: colors.danger,
              negativeColor: colors.success,
            ),
          ),
        ],
      ),
    );
  }
}

class _DeltaChip extends StatelessWidget {
  const _DeltaChip({
    required this.label,
    required this.pct,
    required this.positiveColor,
    required this.negativeColor,
  });

  final String label;
  final double? pct;
  final Color positiveColor;
  final Color negativeColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final value = pct;
    final text = value == null
        ? '—'
        : '${value >= 0 ? '+' : ''}${value.toStringAsFixed(1)}%';
    final color = value == null
        ? colors.inkMuted
        : value >= 0
        ? positiveColor
        : negativeColor;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            text,
            style: theme.textTheme.titleMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

// ─── Device Breakdown ─────────────────────────────────────────────────────────

class _DeviceBreakdown extends StatelessWidget {
  const _DeviceBreakdown({required this.items});

  final List<DeviceBreakdownItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    final total = items.fold<double>(0, (a, b) => a + b.consumed);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.utilitiesStatsDeviceBreakdown,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (items.isEmpty)
            Text(
              l10n.utilitiesStatsNoDevices,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            )
          else
            for (final item in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
                child: _DeviceRow(item: item, total: total),
              ),
        ],
      ),
    );
  }
}

class _DeviceRow extends StatelessWidget {
  const _DeviceRow({required this.item, required this.total});

  final DeviceBreakdownItem item;
  final double total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final pct = total <= 0 ? 0.0 : (item.consumed / total).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(item.deviceName, style: theme.textTheme.bodyMedium),
            ),
            Text(
              item.consumed.toStringAsFixed(2),
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 6,
            backgroundColor: colors.hairline,
            valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
          ),
        ),
      ],
    );
  }
}

// ─── Anomalies ────────────────────────────────────────────────────────────────

class _AnomaliesSection extends StatelessWidget {
  const _AnomaliesSection({required this.anomalies});

  final List<AnomalyOut> anomalies;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.utilitiesStatsAnomaliesHeading,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.warning.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  l10n.utilitiesStatsAnomaliesBadge(anomalies.length),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.warning,
                  ),
                ),
              ),
            ],
          ),
          if (anomalies.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesStatsNoAnomalies,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            )
          else
            ...anomalies.map(
              (a) => Container(
                color: colors.warning.withValues(alpha: 0.12),
                child: _AnomalyRow(anomaly: a),
              ),
            ),
        ],
      ),
    );
  }
}

class _AnomalyRow extends StatelessWidget {
  const _AnomalyRow({required this.anomaly});

  final AnomalyOut anomaly;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: Text(anomaly.value.toStringAsFixed(2)),
      subtitle: Text(
        '${anomaly.mean.toStringAsFixed(2)} ± ${anomaly.stdDev.toStringAsFixed(2)} '
        '(${anomaly.deviation.toStringAsFixed(2)}σ)',
      ),
      trailing: Text(
        DateFormat('dd MMM yyyy').format(anomaly.readingAt),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
