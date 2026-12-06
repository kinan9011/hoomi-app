import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/utilities_repository.dart';
import '../data/utilities_stats_preferences.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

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
        ),
      );
    });

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesStatsScreen extends ConsumerStatefulWidget {
  const UtilitiesStatsScreen({super.key, required this.meterId});

  final String meterId;
  // final bool showAppBar;
  // Future constructor integration: this.showAppBar = true,

  @override
  ConsumerState<UtilitiesStatsScreen> createState() =>
      _UtilitiesStatsScreenState();
}

class _UtilitiesStatsScreenState extends ConsumerState<UtilitiesStatsScreen> {
  late StatsPeriod _period;
  late bool _showCost;
  late bool _comparePrior;
  late bool _isCumulative;
  DateTime? _customFrom;
  DateTime? _customTo;
  late StatsGranularity? _granularityOverride;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(utilitiesStatsPreferencesProvider);
    _period = prefs.period;
    _showCost = prefs.showCost;
    _comparePrior = prefs.comparePrior;
    _isCumulative = prefs.isCumulative;
    _granularityOverride = prefs.granularity;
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
    ref.read(utilitiesStatsPreferencesProvider).setPeriod(StatsPeriod.custom);
    ref.read(utilitiesStatsPreferencesProvider).setGranularity(null);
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
    ref.read(utilitiesStatsPreferencesProvider).setPeriod(period);
    ref.read(utilitiesStatsPreferencesProvider).setGranularity(null);
    _syncQuery();
  }

  void _toggleCompare(bool value) {
    setState(() => _comparePrior = value);
    ref.read(utilitiesStatsPreferencesProvider).setComparePrior(value);
    _syncQuery();
  }

  void _setGranularity(StatsGranularity? value) {
    setState(() => _granularityOverride = value);
    ref.read(utilitiesStatsPreferencesProvider).setGranularity(value);
    _syncQuery();
  }

  void _toggleShowCost(bool value) {
    setState(() => _showCost = value);
    ref.read(utilitiesStatsPreferencesProvider).setShowCost(value);
  }

  void _toggleCumulative(bool value) {
    setState(() => _isCumulative = value);
    ref.read(utilitiesStatsPreferencesProvider).setIsCumulative(value);
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _FilterSheet(
        showCost: _showCost,
        comparePrior: _comparePrior,
        isCumulative: _isCumulative,
        granularityOverride: _granularityOverride,
        period: _period,
        onShowCostChanged: _toggleShowCost,
        onCompareChanged: _toggleCompare,
        onCumulativeChanged: _toggleCumulative,
        onGranularityChanged: _setGranularity,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final statsAsync = ref.watch(_meterStatsProvider(widget.meterId));
    final comparisonAsync = ref.watch(_comparisonStatsProvider(widget.meterId));

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(
        context,
        title: l10n.utilitiesStatsTitle,
        actions: [
          HIconButton(
            icon: Icons.tune_rounded,
            label: l10n.utilitiesStatsFilterTitle,
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.defaultMaxContentWidth,
            padding: EdgeInsets.zero,
            child: statsAsync.when(
              loading: () => const LoadingView(),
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
                isCumulative: _isCumulative,
                granularityOverride: _granularityOverride,
                onPeriodSelected: _setPeriod,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Filter Sheet ─────────────────────────────────────────────────────────────

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({
    required this.showCost,
    required this.comparePrior,
    required this.isCumulative,
    required this.granularityOverride,
    required this.period,
    required this.onShowCostChanged,
    required this.onCompareChanged,
    required this.onCumulativeChanged,
    required this.onGranularityChanged,
  });

  final bool showCost;
  final bool comparePrior;
  final bool isCumulative;
  final StatsGranularity? granularityOverride;
  final StatsPeriod period;
  final ValueChanged<bool> onShowCostChanged;
  final ValueChanged<bool> onCompareChanged;
  final ValueChanged<bool> onCumulativeChanged;
  final ValueChanged<StatsGranularity?> onGranularityChanged;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late bool _showCost;
  late bool _comparePrior;
  late bool _isCumulative;
  late StatsGranularity? _granularityOverride;

  @override
  void initState() {
    super.initState();
    _showCost = widget.showCost;
    _comparePrior = widget.comparePrior;
    _isCumulative = widget.isCumulative;
    _granularityOverride = widget.granularityOverride;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final actualGranularity =
        _granularityOverride ?? _rangeGranularity(widget.period);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.utilitiesStatsFilterTitle,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.lg),

            // Granularity Setting
            _FilterSection(
              title: l10n.utilitiesStatsGranularityLabel(
                _granularityLabel(actualGranularity, l10n),
              ),
              instruction: l10n.utilitiesStatsInstructionGranularity,
              child: _GranularitySelector(
                granularity: _granularityOverride,
                onChanged: (val) {
                  setState(() => _granularityOverride = val);
                  widget.onGranularityChanged(val);
                },
              ),
            ),
            const Divider(),

            // Compare Prior Setting
            _FilterSection(
              title: l10n.utilitiesStatsComparePrior,
              instruction: l10n.utilitiesStatsInstructionCompare,
              trailing: Switch(
                value: _comparePrior,
                onChanged: (val) {
                  setState(() => _comparePrior = val);
                  widget.onCompareChanged(val);
                },
              ),
            ),
            const Divider(),

            // Cumulative Setting
            _FilterSection(
              title: l10n.utilitiesStatsIsCumulative,
              instruction: l10n.utilitiesStatsInstructionCumulative,
              trailing: Switch(
                value: _isCumulative,
                onChanged: (val) {
                  setState(() => _isCumulative = val);
                  widget.onCumulativeChanged(val);
                },
              ),
            ),
            const Divider(),

            // Show Cost Setting
            _FilterSection(
              title: l10n.utilitiesStatsShowCost,
              instruction: l10n.utilitiesStatsInstructionCost,
              trailing: Switch(
                value: _showCost,
                onChanged: (val) {
                  setState(() => _showCost = val);
                  widget.onShowCostChanged(val);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  StatsGranularity _rangeGranularity(StatsPeriod p) {
    if (p == StatsPeriod.custom) return StatsGranularity.day;
    final r = _rangeFor(p, DateTime.now());
    return r.granularity;
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.instruction,
    this.trailing,
    this.child,
  });

  final String title;
  final String instruction;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
              ?trailing,
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            instruction,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
          if (child != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            child!,
          ],
        ],
      ),
    );
  }
}

class _GranularitySelector extends StatelessWidget {
  const _GranularitySelector({
    required this.granularity,
    required this.onChanged,
  });

  final StatsGranularity? granularity;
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

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ChoiceChip(
            label: Text(l10n.utilitiesStatsGranularityAuto),
            selected: granularity == null,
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
    required this.isCumulative,
    required this.granularityOverride,
    required this.onPeriodSelected,
  });

  final MeterStatsOut stats;
  final AsyncValue<MeterStatsOut?> comparisonAsync;
  final StatsPeriod period;
  final bool showCost;
  final bool comparePrior;
  final bool isCumulative;
  final StatsGranularity? granularityOverride;
  final ValueChanged<StatsPeriod> onPeriodSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    final series = stats.timeSeries;

    StatsGranularity actualGranularity;
    if (period == StatsPeriod.custom) {
      actualGranularity = granularityOverride ?? StatsGranularity.day;
    } else {
      actualGranularity =
          granularityOverride ?? _rangeFor(period, DateTime.now()).granularity;
    }

    return SingleChildScrollView(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PeriodTabs(current: period, onSelected: onPeriodSelected),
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
                  child: EmptyStateView(
                    icon: Icons.bar_chart_outlined,
                    title: l10n.utilitiesStatsEmpty,
                  ),
                )
              else ...[
                _TilesRow(stats: stats),
                _ChartCard(
                  series: series,
                  showCost: showCost,
                  isCumulative: isCumulative,
                  granularity: actualGranularity,
                  currency: stats.currency,
                ),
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

              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _DeviceBreakdown(items: stats.deviceBreakdown),
                    ),
                    Expanded(
                      child: _AnomaliesSection(anomalies: stats.anomalies),
                    ),
                  ],
                )
              else ...[
                _DeviceBreakdown(items: stats.deviceBreakdown),
                _AnomaliesSection(anomalies: stats.anomalies),
              ],
              const SizedBox(height: HoomiSpacing.lg),
            ],
          );
        },
      ),
    );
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmall = constraints.maxWidth < 600;
          return Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              SizedBox(
                width: isSmall
                    ? constraints.maxWidth
                    : (constraints.maxWidth / 3) - HoomiSpacing.sm,
                child: _Tile(
                  label: l10n.utilitiesStatsTotalUsage,
                  value: stats.consumed.toStringAsFixed(2),
                ),
              ),
              SizedBox(
                width: isSmall
                    ? (constraints.maxWidth / 2) - (HoomiSpacing.sm / 2)
                    : (constraints.maxWidth / 3) - HoomiSpacing.sm,
                child: _Tile(
                  label: l10n.utilitiesStatsAverageBucket,
                  value: avg.toStringAsFixed(2),
                ),
              ),
              SizedBox(
                width: isSmall
                    ? (constraints.maxWidth / 2) - (HoomiSpacing.sm / 2)
                    : (constraints.maxWidth / 3) - HoomiSpacing.sm,
                child: _Tile(
                  label: l10n.utilitiesStatsPeakUsage,
                  value: peak == null
                      ? '—'
                      : peak.consumption.toStringAsFixed(2),
                  semanticsLabel: peak == null
                      ? l10n.utilitiesStatsPeakUsage
                      : l10n.utilitiesStatsPeakOn(
                          peak.consumption.toStringAsFixed(2),
                          DateFormat(
                            'dd MMM yyyy',
                            l10n.localeName,
                          ).format(peak.at),
                        ),
                  color: colors.warning,
                ),
              ),
            ],
          );
        },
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
      label:
          semanticsLabel ??
          AppLocalizations.of(context)!.utilitiesMetricSemantics(label, value),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors.hairline),
          boxShadow: [
            BoxShadow(
              color: colors.ink.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: color ?? colors.ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Chart ────────────────────────────────────────────────────────────────────

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.series,
    required this.showCost,
    required this.isCumulative,
    required this.granularity,
    this.currency,
  });

  final List<TimeSeriesBucket> series;
  final bool showCost;
  final bool isCumulative;
  final StatsGranularity granularity;

  /// Stats currency (D9) for cost tooltips.
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    double runningConsumption = 0;
    final consumptionSpots = series.map((b) {
      if (isCumulative) runningConsumption += b.consumption;
      return FlSpot(
        b.at.millisecondsSinceEpoch.toDouble(),
        isCumulative ? runningConsumption : b.consumption,
      );
    }).toList();

    double runningCost = 0;
    final costSpots = series.where((b) => b.cost != null).map((b) {
      if (isCumulative) runningCost += b.cost!;
      return FlSpot(
        b.at.millisecondsSinceEpoch.toDouble(),
        isCumulative ? runningCost : b.cost!,
      );
    }).toList();

    final bars = <LineChartBarData>[
      LineChartBarData(
        spots: consumptionSpots,
        isCurved: true,
        color: colors.accent,
        barWidth: 3,
        dotData: const FlDotData(show: true),
        belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colors.accent.withValues(alpha: 0.4),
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
          dashArray: const [6, 4],
          dotData: const FlDotData(show: true),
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
        child: Container(
          height: 300,
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.hairline),
            boxShadow: [
              BoxShadow(
                color: colors.ink.withValues(alpha: 0.03),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: LineChart(
            LineChartData(
              lineBarsData: bars,
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) {
                      final date = DateTime.fromMillisecondsSinceEpoch(
                        value.toInt(),
                      );
                      String text;
                      switch (granularity) {
                        case StatsGranularity.day:
                        case StatsGranularity.week:
                          text = DateFormat(
                            'MMM d',
                            Localizations.localeOf(context).toLanguageTag(),
                          ).format(date);
                          break;
                        case StatsGranularity.month:
                        case StatsGranularity.quarter:
                          text = DateFormat(
                            'MMM yyyy',
                            Localizations.localeOf(context).toLanguageTag(),
                          ).format(date);
                          break;
                        case StatsGranularity.year:
                          text = DateFormat(
                            'yyyy',
                            Localizations.localeOf(context).toLanguageTag(),
                          ).format(date);
                          break;
                      }

                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          text,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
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
                          reservedSize: 56,
                          getTitlesWidget: (value, meta) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                NumberFormat.compact(
                                  locale: locale,
                                ).format(value),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.warning,
                                ),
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
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              gridData: FlGridData(
                show: true,
                drawHorizontalLine: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: colors.hairline,
                  strokeWidth: 1,
                  dashArray: [4, 4],
                ),
              ),
              borderData: FlBorderData(show: false),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => colors.surface,
                  tooltipBorderRadius: BorderRadius.circular(8),
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      final isCost = spot.barIndex == 1;
                      return LineTooltipItem(
                        isCost
                            ? utilitiesMoney(context, spot.y, currency)
                            : spot.y.toStringAsFixed(2),
                        TextStyle(
                          color: isCost ? colors.warning : colors.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmall = constraints.maxWidth < 400;
          return Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              SizedBox(
                width: isSmall
                    ? constraints.maxWidth
                    : (constraints.maxWidth / 2) - (HoomiSpacing.sm / 2),
                child: _DeltaChip(
                  label: l10n.utilitiesStatsDeltaConsumption,
                  pct: consumptionPct,
                  positiveColor: colors.danger,
                  negativeColor: colors.success,
                ),
              ),
              SizedBox(
                width: isSmall
                    ? constraints.maxWidth
                    : (constraints.maxWidth / 2) - (HoomiSpacing.sm / 2),
                child: _DeltaChip(
                  label: l10n.utilitiesStatsDeltaCost,
                  pct: costPct,
                  positiveColor: colors.danger,
                  negativeColor: colors.success,
                ),
              ),
            ],
          );
        },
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

    final icon = value == null
        ? Icons.remove
        : value >= 0
        ? Icons.trending_up
        : Icons.trending_down;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: color == colors.inkMuted
            ? colors.surface
            : color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color == colors.inkMuted
              ? colors.hairline
              : color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.inkMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 4),
              Text(
                text,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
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
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.hairline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.utilitiesStatsDeviceBreakdown,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  l10n.utilitiesStatsNoDevices,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              )
            else
              for (final item in items)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs,
                  ),
                  child: _DeviceRow(item: item, total: total),
                ),
          ],
        ),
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
              child: Text(
                item.deviceName,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              item.consumed.toStringAsFixed(2),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.inkMuted,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 8,
            backgroundColor: colors.hairline,
            valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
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
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.hairline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  l10n.utilitiesStatsAnomaliesHeading,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.warning.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    l10n.utilitiesStatsAnomaliesBadge(anomalies.length),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.warning,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (anomalies.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  l10n.utilitiesStatsNoAnomalies,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              )
            else
              ...anomalies.map(
                (a) => Container(
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  decoration: BoxDecoration(
                    color: colors.warning.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: colors.warning.withValues(alpha: 0.2),
                    ),
                  ),
                  child: _AnomalyRow(anomaly: a),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AnomalyRow extends StatelessWidget {
  const _AnomalyRow({required this.anomaly});

  final AnomalyOut anomaly;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: 4,
      ),
      dense: true,
      leading: Icon(Icons.warning_amber_rounded, color: colors.warning),
      title: Text(
        anomaly.value.toStringAsFixed(2),
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        '${anomaly.mean.toStringAsFixed(2)} ${l10n.utilitiesStatsAnomalyPlusMinus} ${anomaly.stdDev.toStringAsFixed(2)} '
        '(${anomaly.deviation.toStringAsFixed(2)}${l10n.utilitiesStatsAnomalySigma})',
        style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
      ),
      trailing: Text(
        DateFormat('dd MMM yyyy', l10n.localeName).format(anomaly.readingAt),
        style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }
}
