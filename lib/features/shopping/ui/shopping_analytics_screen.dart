import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_analytics_controller.dart';
import '../models/shopping_models.dart';

/// Displays shopping analytics driven by the three split providers
/// ([spendingProvider], [frequencyProvider], [seasonalProvider]).
class ShoppingAnalyticsScreen extends ConsumerStatefulWidget {
  const ShoppingAnalyticsScreen({super.key});

  @override
  ConsumerState<ShoppingAnalyticsScreen> createState() =>
      _ShoppingAnalyticsScreenState();
}

class _ShoppingAnalyticsScreenState
    extends ConsumerState<ShoppingAnalyticsScreen> {
  static const _periods = <String>['week', 'month', 'year'];

  String _period = 'month';

  void _setPeriod(String next) {
    if (next == _period) return;
    setState(() => _period = next);
  }

  void _reload() {
    ref.invalidate(spendingProvider);
    ref.invalidate(frequencyProvider);
    ref.invalidate(seasonalProvider);
  }

  int? _monthsForPeriod(String p) => switch (p) {
    'week' => 1,
    'month' => 3,
    'year' => 12,
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spendingArgs = (
      period: _period,
      months: _monthsForPeriod(_period),
    );
    final spendingAsync = ref.watch(spendingProvider(spendingArgs));
    final frequencyAsync = ref.watch(frequencyProvider(20));
    final seasonalAsync = ref.watch(seasonalProvider(DateTime.now().month));

    // Cold load: every endpoint is still in-flight and nothing is cached.
    // Once any endpoint returns (data or error), we render sections
    // individually so a single failure doesn't hide the rest.
    final anyLoading =
        spendingAsync.isLoading ||
        frequencyAsync.isLoading ||
        seasonalAsync.isLoading;
    final anyHasValue =
        spendingAsync.hasValue ||
        frequencyAsync.hasValue ||
        seasonalAsync.hasValue;
    final initialLoading = anyLoading && !anyHasValue;

    void reloadSpending() => ref.invalidate(spendingProvider(spendingArgs));
    void reloadFrequency() => ref.invalidate(frequencyProvider(20));
    void reloadSeasonal() =>
        ref.invalidate(seasonalProvider(DateTime.now().month));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.shoppingAnalyticsTitle)),
      body: SafeArea(
        child: initialLoading
            ? LoadingView(message: l10n.dashboardLoading)
            : RefreshIndicator(
                onRefresh: () async => _reload(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _PeriodSelector(
                        value: _period,
                        options: _periods,
                        onChanged: _setPeriod,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _SpendingSection(
                        asyncSpending: spendingAsync,
                        onRetry: reloadSpending,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _FrequencySection(
                        asyncFrequency: frequencyAsync,
                        onRetry: reloadFrequency,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _SeasonalSection(
                        asyncSeasonal: seasonalAsync,
                        onRetry: reloadSeasonal,
                      ),
                      const SizedBox(height: HoomiSpacing.xl2),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  static const _labels = <String, String>{
    'week': 'Week',
    'month': 'Month',
    'year': 'Year',
  };

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<String>(
      segments: options
          .map(
            (p) =>
                ButtonSegment<String>(value: p, label: Text(_labels[p] ?? p)),
          )
          .toList(),
      selected: {value},
      onSelectionChanged: (sel) => onChanged(sel.first),
    );
  }
}

class _SpendingSection extends StatelessWidget {
  const _SpendingSection({required this.asyncSpending, required this.onRetry});

  final AsyncValue<SpendingOverview> asyncSpending;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (asyncSpending.isLoading && !asyncSpending.hasValue) {
      return const _SectionShell(child: _SectionLoading());
    }
    if (asyncSpending.hasError && !asyncSpending.hasValue) {
      return _SectionShell(child: _SectionFailure(onRetry: onRetry));
    }
    final overview = asyncSpending.value ?? const SpendingOverview();
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Spending'),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Totals',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SizedBox(
                  height: 180,
                  child: overview.totals.isEmpty
                      ? _EmptyChart(message: 'No totals yet.')
                      : Semantics(
                          label:
                              '${l10n.semanticsLineChart}: ${overview.totals.take(5).map((p) => '${p.period} ${p.total}').join(', ')}',
                          excludeSemantics: true,
                          child: LineChart(_buildLineData(overview, colors)),
                        ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'By store',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SizedBox(
                  height: 180,
                  child: overview.byStore.isEmpty
                      ? _EmptyChart(message: 'No store breakdown yet.')
                      : Semantics(
                          label:
                              '${l10n.semanticsDonutChart}: ${overview.byStore.take(5).map((s) => '${s.storeName} ${s.total}').join(', ')}',
                          excludeSemantics: true,
                          child: PieChart(
                            _buildDonutData(overview.byStore, colors),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Top items',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SizedBox(
                  height: 180,
                  child: overview.topItems.isEmpty
                      ? _EmptyChart(message: 'No top items yet.')
                      : Semantics(
                          label:
                              '${l10n.semanticsBarChart}: ${overview.topItems.take(5).map((t) => '${t.name} ${t.total}').join(', ')}',
                          excludeSemantics: true,
                          child: BarChart(
                            _buildBarData(overview.topItems, colors),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  LineChartData _buildLineData(SpendingOverview overview, HoomiColors colors) {
    final spots = <FlSpot>[];
    for (var i = 0; i < overview.totals.length; i++) {
      spots.add(FlSpot(i.toDouble(), overview.totals[i].total.toDouble()));
    }
    return LineChartData(
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: colors.accent,
          barWidth: 2,
          dotData: const FlDotData(show: true),
          belowBarData: BarAreaData(
            show: true,
            color: colors.accent.withValues(alpha: 0.2),
          ),
        ),
      ],
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            getTitlesWidget: (value, meta) {
              final i = value.toInt();
              if (i < 0 || i >= overview.totals.length) {
                return const SizedBox.shrink();
              }
              return SideTitleWidget(
                meta: meta,
                child: Text(
                  overview.totals[i].period,
                  style: TextStyle(fontSize: 11, color: colors.inkMuted),
                ),
              );
            },
          ),
        ),
        leftTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: 36),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
    );
  }

  PieChartData _buildDonutData(List<StoreSpending> stores, HoomiColors colors) {
    return PieChartData(
      sections: List.generate(stores.length, (i) {
        final s = stores[i];
        return PieChartSectionData(
          value: s.total.toDouble(),
          color: _segmentColor(i, colors),
          radius: 50,
          title: '',
        );
      }),
      centerSpaceRadius: 40,
      sectionsSpace: 2,
      startDegreeOffset: -90,
      pieTouchData: PieTouchData(enabled: false),
    );
  }

  BarChartData _buildBarData(List<TopItem> items, HoomiColors colors) {
    return BarChartData(
      barGroups: items.asMap().entries.map((entry) {
        return BarChartGroupData(
          x: entry.key,
          barRods: [
            BarChartRodData(
              toY: entry.value.total.toDouble(),
              color: colors.accent,
              width: 14,
            ),
          ],
        );
      }).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 36,
            getTitlesWidget: (value, meta) {
              final i = value.toInt();
              if (i < 0 || i >= items.length) return const SizedBox.shrink();
              return SideTitleWidget(
                meta: meta,
                child: Text(
                  items[i].name,
                  style: TextStyle(fontSize: 10, color: colors.inkMuted),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            },
          ),
        ),
        leftTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: 36),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      barTouchData: BarTouchData(enabled: false),
    );
  }

  static const _palette = <Color Function(HoomiColors)>[
    _primary,
    _secondary,
    _info,
    _success,
    _warning,
    _danger,
  ];

  Color _segmentColor(int index, HoomiColors colors) =>
      _palette[index % _palette.length](colors);

  static Color _primary(HoomiColors c) => c.primary;
  static Color _secondary(HoomiColors c) => c.secondary;
  static Color _info(HoomiColors c) => c.info;
  static Color _success(HoomiColors c) => c.success;
  static Color _warning(HoomiColors c) => c.warning;
  static Color _danger(HoomiColors c) => c.danger;
}

class _FrequencySection extends StatelessWidget {
  const _FrequencySection({required this.asyncFrequency, required this.onRetry});

  final AsyncValue<FrequencyResult> asyncFrequency;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (asyncFrequency.isLoading && !asyncFrequency.hasValue) {
      return const _SectionShell(child: _SectionLoading());
    }
    if (asyncFrequency.hasError && !asyncFrequency.hasValue) {
      return _SectionShell(child: _SectionFailure(onRetry: onRetry));
    }
    final result = asyncFrequency.value ?? const FrequencyResult();
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Purchase Frequency'),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: result.items.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Text(
                      'No frequency data yet.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Item')),
                        DataColumn(label: Text('Count'), numeric: true),
                        DataColumn(label: Text('Avg days'), numeric: true),
                        DataColumn(label: Text('Prediction')),
                      ],
                      rows: result.items
                          .map(
                            (it) => DataRow(
                              cells: [
                                DataCell(Text(it.name)),
                                DataCell(Text('${it.purchaseCount}')),
                                DataCell(Text('${it.avgDaysBetween}')),
                                DataCell(
                                  _PredictionLabel(predicted: it.predictedNext),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _PredictionLabel extends StatelessWidget {
  const _PredictionLabel({required this.predicted});

  final DateTime? predicted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    DateTime? dateOnly;
    if (predicted != null) {
      dateOnly = DateTime(predicted!.year, predicted!.month, predicted!.day);
    }
    final daysUntil = dateOnly?.difference(today).inDays;
    final label = daysUntil == null
        ? 'unknown'
        : daysUntil < 0
        ? 'overdue'
        : daysUntil == 0
        ? 'today'
        : '${daysUntil}d';
    final color = daysUntil == null
        ? colors.info
        : daysUntil < 0
        ? colors.danger
        : daysUntil == 0
        ? colors.warning
        : colors.info;
    final dateText = dateOnly == null
        ? ''
        : DateFormat.yMMMd().format(dateOnly);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        dateText.isEmpty ? label : '$label · $dateText',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _SeasonalSection extends StatelessWidget {
  const _SeasonalSection({required this.asyncSeasonal, required this.onRetry});

  final AsyncValue<SeasonalResult> asyncSeasonal;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (asyncSeasonal.isLoading && !asyncSeasonal.hasValue) {
      return const _SectionShell(child: _SectionLoading());
    }
    if (asyncSeasonal.hasError && !asyncSeasonal.hasValue) {
      return _SectionShell(child: _SectionFailure(onRetry: onRetry));
    }
    final result = asyncSeasonal.value ?? const SeasonalResult();
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Seasonal Suggestions'),
        if (result.suggestions.isEmpty)
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
            ),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                'No seasonal suggestions.',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
              ),
            ),
          )
        else
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
            ),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: result.suggestions
                    .map((s) => _SeasonalPill(item: s))
                    .toList(),
              ),
            ),
          ),
      ],
    );
  }
}

class _SeasonalPill extends StatelessWidget {
  const _SeasonalPill({required this.item});

  final SeasonalItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final lastBoughtLabel = item.lastBought == null
        ? null
        : DateFormat.yMMMd().format(item.lastBought!);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        border: Border.all(color: colors.accent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          if (lastBoughtLabel != null)
            Text(
              'last $lastBoughtLabel · ${item.yearsBought}y',
              style: TextStyle(fontSize: 11, color: colors.inkMuted),
            ),
        ],
      ),
    );
  }
}

class _EmptyChart extends StatelessWidget {
  const _EmptyChart({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Center(
      child: Text(
        message,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: colors.inkMuted,
        ),
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  const _SectionShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionHeader(label: ''),
        child,
      ],
    );
  }
}

class _SectionLoading extends StatelessWidget {
  const _SectionLoading();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 180,
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _SectionFailure extends StatelessWidget {
  const _SectionFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colors.danger),
            const SizedBox(width: HoomiSpacing.sm),
            const Expanded(
              child: Text('Could not load this section.'),
            ),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
