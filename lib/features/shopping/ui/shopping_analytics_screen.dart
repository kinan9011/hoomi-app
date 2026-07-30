import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_analytics_controller.dart';
import '../models/shopping_models.dart';

/// Displays shopping analytics driven by the three split providers
/// ([spendingProvider], [frequencyProvider], [seasonalProvider]).
class ShoppingAnalyticsScreen extends ConsumerStatefulWidget {
  const ShoppingAnalyticsScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<ShoppingAnalyticsScreen> createState() =>
      _ShoppingAnalyticsScreenState();
}

class _ShoppingAnalyticsScreenState
    extends ConsumerState<ShoppingAnalyticsScreen> {
  static const _frequencyLimit = 20;

  String _period = 'month';
  bool _refreshingAll = false;

  void _setPeriod(String next) {
    if (next == _period) return;
    setState(() => _period = next);
  }

  int? _monthsForPeriod(String period) => switch (period) {
    'week' => 1,
    'month' => 3,
    'year' => 12,
    _ => null,
  };

  ({String period, int? months}) get _spendingArgs => (
  period: _period,
  months: _monthsForPeriod(_period),
  );

  Future<void> _reloadAll(int seasonalMonth) async {
    if (_refreshingAll) return;
    setState(() => _refreshingAll = true);
    final spendingArgs = _spendingArgs;
    try {
      await Future.wait<void>([
        _awaitIgnoringFailure(
          ref.refresh(spendingProvider(spendingArgs).future),
        ),
        _awaitIgnoringFailure(
          ref.refresh(frequencyProvider(_frequencyLimit).future),
        ),
        _awaitIgnoringFailure(
          ref.refresh(seasonalProvider(seasonalMonth).future),
        ),
      ]);
    } finally {
      if (mounted) setState(() => _refreshingAll = false);
    }
  }

  Future<void> _awaitIgnoringFailure(Future<Object?> request) async {
    try {
      await request;
    } catch (_) {
      // The provider keeps the error state and the relevant section renders it.
    }
  }

  @override
  Widget build(BuildContext context) {
    final spendingArgs = _spendingArgs;
    final seasonalMonth = DateTime.now().month;
    final spendingAsync = ref.watch(spendingProvider(spendingArgs));
    final frequencyAsync = ref.watch(frequencyProvider(_frequencyLimit));
    final seasonalAsync = ref.watch(seasonalProvider(seasonalMonth));

    void reloadSpending() => ref.invalidate(spendingProvider(spendingArgs));
    void reloadFrequency() =>
        ref.invalidate(frequencyProvider(_frequencyLimit));
    void reloadSeasonal() =>
        ref.invalidate(seasonalProvider(seasonalMonth));

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final pane = _AnalyticsPane.resolve(
              context,
              constraints.maxWidth,
            );
            final windowClass = _AnalyticsWindowClass.fromWidth(pane.width);
            final horizontalPadding = switch (windowClass) {
              _AnalyticsWindowClass.compact =>
                HoomiOneUi.minimumSideMargin,
              _AnalyticsWindowClass.medium => HoomiSpacing.lg,
              _AnalyticsWindowClass.expanded => HoomiSpacing.xl2,
            };

            return Align(
              alignment: pane.alignment,
              child: SizedBox(
                width: pane.width,
                child: RefreshIndicator(
                  onRefresh: () => _reloadAll(seasonalMonth),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          horizontalPadding,
                          HoomiSpacing.lg,
                          horizontalPadding,
                          HoomiSpacing.xl2,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Align(
                            alignment: AlignmentDirectional.topCenter,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1240),
                              child: _AnalyticsContent(
                                windowClass: windowClass,
                                period: _period,
                                onPeriodChanged: _setPeriod,
                                onRefresh: () => _reloadAll(seasonalMonth),
                                isRefreshingAll:
                                _refreshingAll ||
                                    spendingAsync.isLoading ||
                                    frequencyAsync.isLoading ||
                                    seasonalAsync.isLoading,
                                spendingAsync: spendingAsync,
                                frequencyAsync: frequencyAsync,
                                seasonalAsync: seasonalAsync,
                                onRetrySpending: reloadSpending,
                                onRetryFrequency: reloadFrequency,
                                onRetrySeasonal: reloadSeasonal,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context
      ) {
    return AppBar(leading: const BackButton());
  }
}

class _AnalyticsPane {
  const _AnalyticsPane({required this.width, required this.alignment});

  final double width;
  final Alignment alignment;

  factory _AnalyticsPane.resolve(BuildContext context, double availableWidth) {
    final mediaQuery = MediaQuery.of(context);
    for (final feature in mediaQuery.displayFeatures) {
      final bounds = feature.bounds;
      final splitsVertically =
          bounds.top <= 0 &&
              bounds.bottom >= mediaQuery.size.height * 0.75 &&
              bounds.left > 0 &&
              bounds.right < mediaQuery.size.width;
      if (!splitsVertically) continue;

      final leadingPaneWidth = bounds.left
          .clamp(0.0, availableWidth)
          .toDouble();
      final trailingPaneWidth = (availableWidth - bounds.right)
          .clamp(0.0, availableWidth)
          .toDouble();
      if (leadingPaneWidth >= trailingPaneWidth) {
        return _AnalyticsPane(
          width: leadingPaneWidth,
          alignment: Alignment.topLeft,
        );
      }
      return _AnalyticsPane(
        width: trailingPaneWidth,
        alignment: Alignment.topRight,
      );
    }

    return _AnalyticsPane(
      width: availableWidth,
      alignment: Alignment.topCenter,
    );
  }
}

enum _AnalyticsWindowClass {
  compact,
  medium,
  expanded;

  factory _AnalyticsWindowClass.fromWidth(double width) {
    if (width >= 840) return _AnalyticsWindowClass.expanded;
    if (width >= 600) return _AnalyticsWindowClass.medium;
    return _AnalyticsWindowClass.compact;
  }
}

class _AnalyticsContent extends StatelessWidget {
  const _AnalyticsContent({
    required this.windowClass,
    required this.period,
    required this.onPeriodChanged,
    required this.onRefresh,
    required this.isRefreshingAll,
    required this.spendingAsync,
    required this.frequencyAsync,
    required this.seasonalAsync,
    required this.onRetrySpending,
    required this.onRetryFrequency,
    required this.onRetrySeasonal,
  });

  final _AnalyticsWindowClass windowClass;
  final String period;
  final ValueChanged<String> onPeriodChanged;
  final Future<void> Function() onRefresh;
  final bool isRefreshingAll;
  final AsyncValue<SpendingOverview> spendingAsync;
  final AsyncValue<FrequencyResult> frequencyAsync;
  final AsyncValue<SeasonalResult> seasonalAsync;
  final VoidCallback onRetrySpending;
  final VoidCallback onRetryFrequency;
  final VoidCallback onRetrySeasonal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final titleStyle = windowClass == _AnalyticsWindowClass.compact
        ? textTheme.headlineMedium
        : textTheme.displaySmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shoppingAnalyticsTitle,
          style: titleStyle?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            l10n.shoppingAnalyticsSubtitle,
            style: textTheme.bodyLarge?.copyWith(color: colors.inkMuted),
          ),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _AnalyticsControls(
          period: period,
          windowClass: windowClass,
          onPeriodChanged: onPeriodChanged,
          onRefresh: onRefresh,
          isRefreshing: isRefreshingAll,
        ),
        const SizedBox(height: HoomiSpacing.xl2),
        _SpendingSection(
          asyncSpending: spendingAsync,
          windowClass: windowClass,
          onRetry: onRetrySpending,
        ),
        const SizedBox(height: HoomiSpacing.xl2),
        _FrequencySection(
          asyncFrequency: frequencyAsync,
          windowClass: windowClass,
          onRetry: onRetryFrequency,
        ),
        const SizedBox(height: HoomiSpacing.xl2),
        _SeasonalSection(
          asyncSeasonal: seasonalAsync,
          onRetry: onRetrySeasonal,
        ),
      ],
    );
  }
}

class _AnalyticsControls extends StatelessWidget {
  const _AnalyticsControls({
    required this.period,
    required this.windowClass,
    required this.onPeriodChanged,
    required this.onRefresh,
    required this.isRefreshing,
  });

  final String period;
  final _AnalyticsWindowClass windowClass;
  final ValueChanged<String> onPeriodChanged;
  final Future<void> Function() onRefresh;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final selector = _PeriodSelector(
      value: period,
      onChanged: onPeriodChanged,
    );
    final refreshButton = FilledButton.tonalIcon(
      onPressed: isRefreshing ? null : onRefresh,
      icon: isRefreshing
          ? const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : const Icon(Icons.refresh),
      label: Text(AppLocalizations.of(context)!.shoppingAnalyticsRefresh),
    );

    if (windowClass == _AnalyticsWindowClass.compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          selector,
          const SizedBox(height: HoomiSpacing.sm),
          refreshButton,
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: selector),
        const SizedBox(width: HoomiSpacing.md),
        refreshButton,
      ],
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final segments = <ButtonSegment<String>>[
      ButtonSegment<String>(
        value: 'week',
        label: Text(l10n.shoppingAnalyticsPeriodWeek),
      ),
      ButtonSegment<String>(
        value: 'month',
        label: Text(l10n.shoppingAnalyticsPeriodMonth),
      ),
      ButtonSegment<String>(
        value: 'year',
        label: Text(l10n.shoppingAnalyticsPeriodYear),
      ),
    ];

    return Semantics(
      container: true,
      label: l10n.shoppingAnalyticsPeriodLabel,
      child: SegmentedButton<String>(
        segments: segments,
        selected: {value},
        showSelectedIcon: false,
        expandedInsets: EdgeInsets.zero,
        onSelectionChanged: (selection) {
          if (selection.isNotEmpty) onChanged(selection.first);
        },
      ),
    );
  }
}

class _SpendingSection extends StatelessWidget {
  const _SpendingSection({
    required this.asyncSpending,
    required this.windowClass,
    required this.onRetry,
  });

  final AsyncValue<SpendingOverview> asyncSpending;
  final _AnalyticsWindowClass windowClass;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (asyncSpending.isLoading && !asyncSpending.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsSpendingSection,
        child: const _SectionLoading(),
      );
    }
    if (asyncSpending.hasError && !asyncSpending.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsSpendingSection,
        child: _SectionFailure(onRetry: onRetry),
      );
    }

    final overview = asyncSpending.value ?? const SpendingOverview();
    final isRefreshing = asyncSpending.isLoading && asyncSpending.hasValue;
    final hasStaleError = asyncSpending.hasError && asyncSpending.hasValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.shoppingAnalyticsSpendingSection),
        if (hasStaleError)
          _SectionStaleError(onRetry: onRetry)
        else if (isRefreshing)
          const _SectionRefreshProgress(),
        const SizedBox(height: HoomiSpacing.sm),
        _SpendingLayout(
          overview: overview,
          windowClass: windowClass,
        ),
      ],
    );
  }
}

class _SpendingLayout extends StatelessWidget {
  const _SpendingLayout({
    required this.overview,
    required this.windowClass,
  });

  final SpendingOverview overview;
  final _AnalyticsWindowClass windowClass;

  @override
  Widget build(BuildContext context) {
    final trend = _SpendingTrendCard(overview: overview);
    final stores = _StoreBreakdownCard(stores: overview.byStore);
    final topItems = _TopItemsCard(items: overview.topItems);

    return switch (windowClass) {
      _AnalyticsWindowClass.compact => Column(
        children: [
          trend,
          const SizedBox(height: HoomiSpacing.md),
          stores,
          const SizedBox(height: HoomiSpacing.md),
          topItems,
        ],
      ),
      _AnalyticsWindowClass.medium => Column(
        children: [
          trend,
          const SizedBox(height: HoomiSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: stores),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(child: topItems),
            ],
          ),
        ],
      ),
      _AnalyticsWindowClass.expanded => Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: trend),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(child: stores),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          topItems,
        ],
      ),
    };
  }
}

class _SpendingTrendCard extends StatelessWidget {
  const _SpendingTrendCard({required this.overview});

  final SpendingOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = _AnalyticsFormatters.of(context);
    final semanticsSummary = overview.totals
        .map(
          (point) => l10n.shoppingAnalyticsSemanticValue(
        point.period,
        formatters.amountFromMinorUnits(point.total),
      ),
    )
        .join(l10n.shoppingAnalyticsSemanticSeparator);

    return _AnalyticsCard(
      title: l10n.shoppingAnalyticsTotalsTitle,
      child: overview.totals.isEmpty
          ? _EmptyState(
        icon: Icons.show_chart,
        message: l10n.shoppingAnalyticsNoTotals,
      )
          : SizedBox(
        height: 260,
        child: Semantics(
          label: l10n.shoppingAnalyticsLineChartSemantics(
            semanticsSummary,
          ),
          excludeSemantics: true,
          child: LineChart(
            _buildLineData(context, overview, formatters),
          ),
        ),
      ),
    );
  }

  LineChartData _buildLineData(
      BuildContext context,
      SpendingOverview overview,
      _AnalyticsFormatters formatters,
      ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final spots = <FlSpot>[
      for (var index = 0; index < overview.totals.length; index++)
        FlSpot(
          index.toDouble(),
          formatters.majorUnits(overview.totals[index].total),
        ),
    ];
    final labelStep = overview.totals.length <= 4
        ? 1
        : (overview.totals.length / 4).ceil();
    final minimumY = spots.fold<double>(
      0,
          (minimum, spot) => spot.y < minimum ? spot.y : minimum,
    );

    return LineChartData(
      minY: minimumY,
      lineTouchData: LineTouchData(enabled: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: spots.length > 2,
          color: colors.accent,
          barWidth: 3,
          dotData: FlDotData(show: spots.length <= 12),
          belowBarData: BarAreaData(
            show: true,
            color: colors.accent.withValues(alpha: 0.12),
          ),
        ),
      ],
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 48,
            getTitlesWidget: (value, meta) {
              final index = value.round();
              final isWholeIndex = (value - index).abs() < 0.001;
              final isVisible =
                  index >= 0 &&
                      index < overview.totals.length &&
                      isWholeIndex &&
                      (index % labelStep == 0 ||
                          index == overview.totals.length - 1);
              if (!isVisible) return const SizedBox.shrink();
              return SideTitleWidget(
                meta: meta,
                child: Padding(
                  padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                  child: Text(
                    overview.totals[index].period,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 52,
            getTitlesWidget: (value, meta) => SideTitleWidget(
              meta: meta,
              child: Text(
                formatters.compactAmount(value),
                style: textTheme.labelSmall?.copyWith(
                  color: colors.inkMuted,
                ),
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
        drawVerticalLine: false,
        getDrawingHorizontalLine: (_) => FlLine(
          color: colors.hairlineSoft,
          strokeWidth: 1,
        ),
      ),
      borderData: FlBorderData(show: false),
    );
  }
}

class _StoreBreakdownCard extends StatelessWidget {
  const _StoreBreakdownCard({required this.stores});

  final List<StoreSpending> stores;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatters = _AnalyticsFormatters.of(context);
    final hasChartValues = stores.any((store) => store.total > 0);

    return _AnalyticsCard(
      title: l10n.shoppingAnalyticsStoreBreakdownTitle,
      child: stores.isEmpty
          ? _EmptyState(
        icon: Icons.storefront_outlined,
        message: l10n.shoppingAnalyticsNoStores,
      )
          : Column(
        children: [
          if (hasChartValues) ...[
            SizedBox(
              height: 180,
              child: Semantics(
                label: l10n.shoppingAnalyticsDonutChartLabel,
                excludeSemantics: true,
                child: PieChart(_buildDonutData(stores, colors)),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          for (var index = 0; index < stores.length; index++) ...[
            _StoreLegendRow(
              color: _segmentColor(index, colors),
              name: stores[index].storeName,
              amount: formatters.amountFromMinorUnits(
                stores[index].total,
              ),
            ),
            if (index != stores.length - 1)
              const SizedBox(height: HoomiSpacing.sm),
          ],
        ],
      ),
    );
  }

  PieChartData _buildDonutData(
      List<StoreSpending> stores,
      HoomiColors colors,
      ) {
    return PieChartData(
      sections: List.generate(stores.length, (index) {
        final store = stores[index];
        return PieChartSectionData(
          value: store.total > 0 ? store.total.toDouble() : 0,
          color: _segmentColor(index, colors),
          radius: 34,
          title: '',
        );
      }),
      centerSpaceRadius: 46,
      sectionsSpace: 3,
      startDegreeOffset: -90,
      pieTouchData: PieTouchData(enabled: false),
    );
  }
}

class _StoreLegendRow extends StatelessWidget {
  const _StoreLegendRow({
    required this.color,
    required this.name,
    required this.amount,
  });

  final Color color;
  final String name;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: HoomiSpacing.xs),
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(color: colors.ink),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                amount,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TopItemsCard extends StatelessWidget {
  const _TopItemsCard({required this.items});

  final List<TopItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatters = _AnalyticsFormatters.of(context);
    final maxValue = items.fold<double>(
      0,
          (current, item) => item.total.toDouble() > current
          ? item.total.toDouble()
          : current,
    );
    return _AnalyticsCard(
      title: l10n.shoppingAnalyticsTopItemsTitle,
      child: items.isEmpty
          ? _EmptyState(
        icon: Icons.shopping_basket_outlined,
        message: l10n.shoppingAnalyticsNoTopItems,
      )
          : Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            _RankedAmountRow(
              rank: formatters.integer(index + 1),
              label: items[index].name,
              amount: formatters.amountFromMinorUnits(
                items[index].total,
              ),
              progress: maxValue <= 0
                  ? 0
                  : items[index].total.toDouble() / maxValue,
              color: _segmentColor(index, colors),
            ),
            if (index != items.length - 1)
              const SizedBox(height: HoomiSpacing.md),
          ],
        ],
      ),
    );
  }
}

class _RankedAmountRow extends StatelessWidget {
  const _RankedAmountRow({
    required this.rank,
    required this.label,
    required this.amount,
    required this.progress,
    required this.color,
  });

  final String rank;
  final String label;
  final String amount;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final normalizedProgress = progress < 0
        ? 0.0
        : progress > 1
        ? 1.0
        : progress;

    return Semantics(
      label: l10n.shoppingAnalyticsRankedItemSemantics(rank, label, amount),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  rank,
                  style: textTheme.labelLarge?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              amount,
              style: textTheme.labelLarge?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: normalizedProgress,
              minHeight: 8,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _FrequencySection extends StatelessWidget {
  const _FrequencySection({
    required this.asyncFrequency,
    required this.windowClass,
    required this.onRetry,
  });

  final AsyncValue<FrequencyResult> asyncFrequency;
  final _AnalyticsWindowClass windowClass;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (asyncFrequency.isLoading && !asyncFrequency.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsPurchaseFrequencyTitle,
        child: const _SectionLoading(),
      );
    }
    if (asyncFrequency.hasError && !asyncFrequency.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsPurchaseFrequencyTitle,
        child: _SectionFailure(onRetry: onRetry),
      );
    }

    final result = asyncFrequency.value ?? const FrequencyResult();
    final isRefreshing = asyncFrequency.isLoading && asyncFrequency.hasValue;
    final hasStaleError = asyncFrequency.hasError && asyncFrequency.hasValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.shoppingAnalyticsPurchaseFrequencyTitle),
        if (hasStaleError)
          _SectionStaleError(onRetry: onRetry)
        else if (isRefreshing)
          const _SectionRefreshProgress(),
        const SizedBox(height: HoomiSpacing.sm),
        _AnalyticsCard(
          child: result.items.isEmpty
              ? _EmptyState(
            icon: Icons.repeat,
            message: l10n.shoppingAnalyticsNoFrequency,
          )
              : windowClass == _AnalyticsWindowClass.expanded
              ? _FrequencyTable(result: result)
              : _FrequencyList(result: result),
        ),
      ],
    );
  }
}

class _FrequencyList extends StatelessWidget {
  const _FrequencyList({required this.result});

  final FrequencyResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = _AnalyticsFormatters.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      children: [
        for (var index = 0; index < result.items.length; index++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.items[index].name,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.shoppingAnalyticsPurchasesCount(
                        result.items[index].purchaseCount,
                      ),
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    Text(
                      l10n.shoppingAnalyticsAverageDays(
                        formatters.decimal(
                          result.items[index].avgDaysBetween,
                        ),
                      ),
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    _PredictionLabel(
                      predicted: result.items[index].predictedNext,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (index != result.items.length - 1)
            Divider(height: HoomiSpacing.md, color: colors.hairlineSoft),
        ],
      ],
    );
  }
}

class _FrequencyTable extends StatelessWidget {
  const _FrequencyTable({required this.result});

  final FrequencyResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = _AnalyticsFormatters.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: false,
        columns: [
          DataColumn(label: Text(l10n.shoppingAnalyticsFrequencyItemColumn)),
          DataColumn(
            label: Text(l10n.shoppingAnalyticsFrequencyCountColumn),
            numeric: true,
          ),
          DataColumn(
            label: Text(l10n.shoppingAnalyticsFrequencyAverageDaysColumn),
            numeric: true,
          ),
          DataColumn(
            label: Text(l10n.shoppingAnalyticsFrequencyPredictionColumn),
          ),
        ],
        rows: [
          for (final item in result.items)
            DataRow(
              cells: [
                DataCell(Text(item.name)),
                DataCell(Text(formatters.integer(item.purchaseCount))),
                DataCell(Text(formatters.decimal(item.avgDaysBetween))),
                DataCell(_PredictionLabel(predicted: item.predictedNext)),
              ],
            ),
        ],
      ),
    );
  }
}

class _PredictionLabel extends StatelessWidget {
  const _PredictionLabel({required this.predicted});

  final DateTime? predicted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final formatters = _AnalyticsFormatters.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = predicted == null
        ? null
        : DateTime(predicted!.year, predicted!.month, predicted!.day);
    final daysUntil = dateOnly?.difference(today).inDays;

    final label = switch (daysUntil) {
      null => l10n.shoppingAnalyticsPredictionUnknown,
      < 0 => l10n.shoppingAnalyticsPredictionOverdue,
      0 => l10n.shoppingAnalyticsPredictionToday,
      final days => l10n.shoppingAnalyticsPredictionInDays(days),
    };
    final color = switch (daysUntil) {
      null => colors.info,
      < 0 => colors.danger,
      0 => colors.warning,
      _ => colors.info,
    };
    final visibleLabel = dateOnly == null
        ? label
        : l10n.shoppingAnalyticsPredictionWithDate(
      label,
      formatters.date(dateOnly),
    );

    return Semantics(
      label: visibleLabel,
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 32),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          border: Border.all(color: color.withValues(alpha: 0.28)),
        ),
        alignment: Alignment.center,
        child: Text(
          visibleLabel,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _SeasonalSection extends StatelessWidget {
  const _SeasonalSection({
    required this.asyncSeasonal,
    required this.onRetry,
  });

  final AsyncValue<SeasonalResult> asyncSeasonal;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (asyncSeasonal.isLoading && !asyncSeasonal.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsSeasonalTitle,
        child: const _SectionLoading(),
      );
    }
    if (asyncSeasonal.hasError && !asyncSeasonal.hasValue) {
      return _SectionState(
        title: l10n.shoppingAnalyticsSeasonalTitle,
        child: _SectionFailure(onRetry: onRetry),
      );
    }

    final result = asyncSeasonal.value ?? const SeasonalResult();
    final isRefreshing = asyncSeasonal.isLoading && asyncSeasonal.hasValue;
    final hasStaleError = asyncSeasonal.hasError && asyncSeasonal.hasValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: l10n.shoppingAnalyticsSeasonalTitle),
        if (hasStaleError)
          _SectionStaleError(onRetry: onRetry)
        else if (isRefreshing)
          const _SectionRefreshProgress(),
        const SizedBox(height: HoomiSpacing.sm),
        _AnalyticsCard(
          child: result.suggestions.isEmpty
              ? _EmptyState(
            icon: Icons.auto_awesome_outlined,
            message: l10n.shoppingAnalyticsNoSeasonal,
          )
              : LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = constraints.maxWidth >= 840
                  ? (constraints.maxWidth - HoomiSpacing.md * 2) / 3
                  : constraints.maxWidth >= 520
                  ? (constraints.maxWidth - HoomiSpacing.md) / 2
                  : constraints.maxWidth;
              return Wrap(
                spacing: HoomiSpacing.md,
                runSpacing: HoomiSpacing.md,
                children: [
                  for (final item in result.suggestions)
                    SizedBox(
                      width: itemWidth,
                      child: _SeasonalItemCard(item: item),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SeasonalItemCard extends StatelessWidget {
  const _SeasonalItemCard({required this.item});

  final SeasonalItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final formatters = _AnalyticsFormatters.of(context);
    final lastBought = item.lastBought == null
        ? l10n.shoppingAnalyticsLastBoughtUnknown
        : l10n.shoppingAnalyticsLastBoughtOn(
      formatters.date(item.lastBought!),
    );
    final yearsBought = l10n.shoppingAnalyticsYearsBought(item.yearsBought);

    return Container(
      constraints: const BoxConstraints(minHeight: 96),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.accent.withValues(alpha: 0.24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.eco_outlined, color: colors.accent),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            item.name,
            style: textTheme.titleSmall?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.shoppingAnalyticsSeasonalHistory(lastBought, yearsBought),
            style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  const _AnalyticsCard({
    this.title,
    required this.child,
  });

  final String? title;
  // ponytail: supportingText was removed from constructor by dart fix but field
  // left dangling. Initialized to null to keep field; UI never sets it today.
  final String? supportingText = null;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Text(
                title!,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (supportingText != null) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  supportingText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

class _SectionState extends StatelessWidget {
  const _SectionState({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(label: title),
        const SizedBox(height: HoomiSpacing.sm),
        child,
      ],
    );
  }
}

class _SectionLoading extends StatelessWidget {
  const _SectionLoading();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return _AnalyticsCard(
      child: SizedBox(
        height: 180,
        child: Center(
          child: Semantics(
            label: l10n.shoppingAnalyticsLoading,
            excludeSemantics: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.shoppingAnalyticsLoading,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionRefreshProgress extends StatelessWidget {
  const _SectionRefreshProgress();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.shoppingAnalyticsRefreshing,
      excludeSemantics: true,
      child: const LinearProgressIndicator(minHeight: 2),
    );
  }
}

class _SectionStaleError extends StatelessWidget {
  const _SectionStaleError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.sm,
        HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.warning.withValues(alpha: 0.28)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.xs,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, color: colors.warning),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(
                  child: Text(
                    l10n.shoppingAnalyticsStaleDataError,
                    style: textTheme.bodySmall?.copyWith(color: colors.ink),
                  ),
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.shoppingAnalyticsRetry),
          ),
        ],
      ),
    );
  }
}

class _SectionFailure extends StatelessWidget {
  const _SectionFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return _AnalyticsCard(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiSpacing.md,
        runSpacing: HoomiSpacing.sm,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(
                  child: Text(
                    l10n.shoppingAnalyticsSectionLoadError,
                    style: textTheme.bodyMedium?.copyWith(color: colors.ink),
                  ),
                ),
              ],
            ),
          ),
          FilledButton.tonalIcon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.shoppingAnalyticsRetry),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 132),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: colors.inkMuted),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnalyticsFormatters {
  _AnalyticsFormatters._(String locale)
      : _amount = NumberFormat.currency(
    locale: locale,
    symbol: '',
    decimalDigits: 2,
  ),
        _compact = NumberFormat.compact(locale: locale),
        _integer = NumberFormat.decimalPattern(locale),
        _decimal = NumberFormat.decimalPatternDigits(
          locale: locale,
          decimalDigits: 1,
        ),
        _date = DateFormat.yMMMd(locale);

  factory _AnalyticsFormatters.of(BuildContext context) {
    return _AnalyticsFormatters._(
      Localizations.localeOf(context).toLanguageTag(),
    );
  }

  final NumberFormat _amount;
  final NumberFormat _compact;
  final NumberFormat _integer;
  final NumberFormat _decimal;
  final DateFormat _date;

  double majorUnits(num minorUnits) => minorUnits.toDouble() / 100;

  String amountFromMinorUnits(num minorUnits) {
    return _amount.format(majorUnits(minorUnits)).trim();
  }

  String compactAmount(num majorUnits) => _compact.format(majorUnits);

  String integer(num value) => _integer.format(value);

  String decimal(num value) => _decimal.format(value);

  String date(DateTime value) => _date.format(value);
}

const _segmentPalette = <Color Function(HoomiColors)>[
  _primary,
  _secondary,
  _info,
  _success,
  _warning,
  _danger,
];

Color _segmentColor(int index, HoomiColors colors) =>
    _segmentPalette[index % _segmentPalette.length](colors);

Color _primary(HoomiColors colors) => colors.primary;
Color _secondary(HoomiColors colors) => colors.secondary;
Color _info(HoomiColors colors) => colors.info;
Color _success(HoomiColors colors) => colors.success;
Color _warning(HoomiColors colors) => colors.warning;
Color _danger(HoomiColors colors) => colors.danger;
