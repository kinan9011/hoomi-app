import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_analytics_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_analytics_common.dart';
import 'shopping_ui_helpers.dart';

/// Spending trend, per-store split and top items for one [SpendingOverview].
class ShoppingAnalyticsSpendingLayout extends StatelessWidget {
  const ShoppingAnalyticsSpendingLayout({
    super.key,
    required this.overview,
    required this.months,
    required this.windowClass,
  });

  final SpendingOverview overview;
  final int months;
  final ShoppingAnalyticsWindowClass windowClass;

  @override
  Widget build(BuildContext context) {
    final trend = _SpendingTrendCard(overview: overview, months: months);
    final stores = _StoreBreakdownCard(stores: overview.byStore);
    final topItems = _TopItemsCard(items: overview.topItems);

    return switch (windowClass) {
      ShoppingAnalyticsWindowClass.compact => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          trend,
          const SizedBox(height: HoomiSpacing.md),
          stores,
          const SizedBox(height: HoomiSpacing.md),
          topItems,
        ],
      ),
      ShoppingAnalyticsWindowClass.medium => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
      ShoppingAnalyticsWindowClass.expanded => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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

class _SpendingTrendCard extends ConsumerWidget {
  const _SpendingTrendCard({required this.overview, required this.months});

  final SpendingOverview overview;
  final int months;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(
      context,
      currency: ref.watch(shoppingCurrencyProvider),
    );
    final points = chronologicalSpending(overview.totals);
    final total = points.fold<int>(0, (sum, point) => sum + point.total);
    final semanticsSummary = points
        .map(
          (point) => l10n.shoppingAnalyticsSemanticValue(
            formatters.period(point.period),
            formatters.amountFromMinorUnits(point.total),
          ),
        )
        .join(l10n.shoppingAnalyticsSemanticSeparator);

    return ShoppingAnalyticsCard(
      title: l10n.shoppingAnalyticsTotalsTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.shoppingAnalyticsRangeLastMonths(months),
            style: theme.textTheme.labelLarge?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Semantics(
            label: l10n.shoppingAnalyticsTotalSpent,
            child: Text(
              formatters.amountFromMinorUnits(total),
              style: theme.textTheme.headlineMedium?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (points.isEmpty)
            ShoppingAnalyticsEmptyState(
              icon: Icons.bar_chart,
              message: l10n.shoppingAnalyticsNoTotals,
            )
          else
            SizedBox(
              height: 240,
              child: Semantics(
                label: l10n.shoppingAnalyticsLineChartSemantics(
                  semanticsSummary,
                ),
                excludeSemantics: true,
                child: _SpendingBarChart(points: points),
              ),
            ),
        ],
      ),
    );
  }
}

/// Bar per period. Bars rather than a line: periods are discrete buckets and a
/// single bucket (new household, year view) still reads correctly.
class _SpendingBarChart extends ConsumerWidget {
  const _SpendingBarChart({required this.points});

  final List<SpendingPeriod> points;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final formatters = ShoppingAnalyticsFormatters.of(
      context,
      currency: ref.watch(shoppingCurrencyProvider),
    );
    final l10n = AppLocalizations.of(context)!;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // Time flows with the reading direction: newest bar at the end side.
    final ordered = isRtl ? points.reversed.toList() : points;
    final values = [for (final p in ordered) formatters.majorUnits(p.total)];
    final maxValue = values.fold<double>(0, (m, v) => v > m ? v : m);
    final maxY = maxValue <= 0 ? 1.0 : maxValue * 1.15;
    final labelStep = (ordered.length / 6).ceil().clamp(1, ordered.length);
    final barWidth = ordered.length <= 6
        ? 24.0
        : ordered.length <= 14
        ? 14.0
        : 8.0;
    final multiYear =
        ordered.map((p) => p.period.split('-').first).toSet().length > 1;

    final axisTitles = AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 52,
        interval: maxY / 4,
        getTitlesWidget: (value, meta) {
          if (value == meta.max) return const SizedBox.shrink();
          return SideTitleWidget(
            meta: meta,
            child: Text(
              formatters.compactAmount(value),
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
          );
        },
      ),
    );
    const hidden = AxisTitles(sideTitles: SideTitles(showTitles: false));

    return BarChart(
      BarChartData(
        minY: 0,
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => colors.ink,
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final point = ordered[group.x];
              return BarTooltipItem(
                l10n.shoppingAnalyticsSemanticValue(
                  formatters.period(point.period),
                  formatters.amountFromMinorUnits(point.total),
                ),
                theme.textTheme.labelMedium!.copyWith(
                  color: colors.surface,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
        ),
        barGroups: [
          for (var i = 0; i < ordered.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: values[i],
                  width: barWidth,
                  color: colors.accent,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(HoomiSpacing.xs),
                  ),
                ),
              ],
            ),
        ],
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                // Anchor label stepping on the newest bar so it is always
                // labelled, whichever side it is on.
                final newest = isRtl ? 0 : ordered.length - 1;
                if (index < 0 ||
                    index >= ordered.length ||
                    (newest - index) % labelStep != 0) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    formatters.period(ordered[index].period, short: !multiYear),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: isRtl ? hidden : axisTitles,
          rightTitles: isRtl ? axisTitles : hidden,
          topTitles: hidden,
        ),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: maxY / 4,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: colors.hairlineSoft, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
      ),
    );
  }
}

class _StoreBreakdownCard extends ConsumerWidget {
  const _StoreBreakdownCard({required this.stores});

  final List<StoreSpending> stores;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatters = ShoppingAnalyticsFormatters.of(
      context,
      currency: ref.watch(shoppingCurrencyProvider),
    );
    final hasChartValues = stores.any((store) => store.total > 0);

    return ShoppingAnalyticsCard(
      title: l10n.shoppingAnalyticsStoreBreakdownTitle,
      child: stores.isEmpty
          ? ShoppingAnalyticsEmptyState(
              icon: Icons.storefront_outlined,
              message: l10n.shoppingAnalyticsNoStores,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasChartValues) ...[
                  SizedBox(
                    height: 180,
                    child: Semantics(
                      label: l10n.shoppingAnalyticsDonutChartLabel,
                      excludeSemantics: true,
                      child: PieChart(_buildDonutData(colors)),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                ],
                for (var index = 0; index < stores.length; index++) ...[
                  _StoreLegendRow(
                    color: shoppingAnalyticsSegmentColor(index, colors),
                    // The backend labels purchases without a store "Unknown"
                    // in English; localize by the missing id instead.
                    name: stores[index].storeId == null
                        ? l10n.shoppingAnalyticsNoStoreName
                        : stores[index].storeName,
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

  PieChartData _buildDonutData(HoomiColors colors) {
    return PieChartData(
      sections: [
        for (var index = 0; index < stores.length; index++)
          if (stores[index].total > 0)
            PieChartSectionData(
              value: stores[index].total.toDouble(),
              color: shoppingAnalyticsSegmentColor(index, colors),
              radius: 34,
              showTitle: false,
            ),
      ],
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

    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(color: colors.ink),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Text(
            amount,
            style: textTheme.labelLarge?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopItemsCard extends ConsumerWidget {
  const _TopItemsCard({required this.items});

  final List<TopItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatters = ShoppingAnalyticsFormatters.of(
      context,
      currency: ref.watch(shoppingCurrencyProvider),
    );
    final maxValue = items.fold<int>(
      0,
      (current, item) => item.total > current ? item.total : current,
    );

    return ShoppingAnalyticsCard(
      title: l10n.shoppingAnalyticsTopItemsTitle,
      child: items.isEmpty
          ? ShoppingAnalyticsEmptyState(
              icon: Icons.shopping_basket_outlined,
              message: l10n.shoppingAnalyticsNoTopItems,
            )
          : Column(
              children: [
                for (var index = 0; index < items.length; index++) ...[
                  _RankedAmountRow(
                    rank: formatters.integer(index + 1),
                    label: items[index].name,
                    amount: formatters.amountFromMinorUnits(items[index].total),
                    progress: maxValue <= 0 ? 0 : items[index].total / maxValue,
                    color: colors.accent,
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

    return Semantics(
      label: l10n.shoppingAnalyticsRankedItemSemantics(rank, label, amount),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                amount,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}
