import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'analytics_chart_utils.dart';

/// Pure data widget that renders a donut PieChart with legend.
/// Callers wrap this inside an [AnalyticsSectionShell] builder.
///
/// Each entry in [stats] must have a [name] and [total]. Entries are sorted
/// by total; beyond [maxSlices] the remainder is folded into one "Other"
/// slice so colors stay distinguishable and the legend stays short.
class AnalyticsDonutCard extends StatelessWidget {
  const AnalyticsDonutCard({
    super.key,
    required this.stats,
    this.currencyCode,
    this.title,
  });

  final List<({String name, double total})> stats;

  /// Household currency (ISO code) for amounts; null = plain number.
  final String? currencyCode;

  /// Section title used in the screen-reader summary.
  final String? title;

  static const int maxSlices = 5;

  /// Width at which the legend moves beside the chart instead of below it.
  static const double _sideBySideWidth = 520;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final locale = Localizations.localeOf(context).toString();
    final money = analyticsMoneyFormat(locale, currencyCode, compact: true);
    final percent = NumberFormat.percentPattern(locale);

    final slices = _slices(stats, l10n, colors);
    final grandTotal = slices.fold<double>(0, (sum, s) => sum + s.total);
    final totalFormatted = money.format(grandTotal);

    String share(double v) =>
        grandTotal > 0 ? percent.format(v / grandTotal) : percent.format(0);

    final semanticsLabel = chartSemanticsSummary(
      l10n,
      kind: l10n.semanticsDonutChart,
      title: [?title, '${l10n.analyticsTotalLabel} $totalFormatted'].join(', '),
      points: [
        for (final s in slices)
          '${s.name} ${money.format(s.total)} (${share(s.total)})',
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final sideBySide = constraints.maxWidth >= _sideBySideWidth;
        final chartSize = math.min(
          200.0,
          sideBySide ? constraints.maxWidth * 0.4 : constraints.maxWidth,
        );

        final chart = Semantics(
          container: true,
          label: semanticsLabel,
          excludeSemantics: true,
          child: SizedBox.square(
            dimension: chartSize,
            child: _Donut(
              slices: slices,
              size: chartSize,
              totalLabel: totalFormatted,
              emptyColor: theme.colorScheme.outlineVariant,
            ),
          ),
        );

        final legend = ExcludeSemantics(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final s in slices)
                _LegendRow(
                  color: s.color,
                  name: s.name,
                  value: '${money.format(s.total)} · ${share(s.total)}',
                ),
            ],
          ),
        );

        const padding = EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        );

        if (sideBySide) {
          return Padding(
            padding: padding,
            child: Row(
              children: [
                chart,
                const SizedBox(width: HoomiSpacing.lg),
                Expanded(child: legend),
              ],
            ),
          );
        }
        return Column(
          children: [
            chart,
            const SizedBox(height: HoomiSpacing.sm),
            Padding(padding: padding, child: legend),
          ],
        );
      },
    );
  }

  static List<_Slice> _slices(
    List<({String name, double total})> stats,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    // Negative / non-finite totals cannot be drawn as an arc; treat as 0.
    final sorted = [
      for (final s in stats)
        (name: s.name, total: s.total.isFinite ? math.max(0.0, s.total) : 0.0),
    ]..sort((a, b) => b.total.compareTo(a.total));

    final palette = analyticsCategoryPalette(colors);
    final overflow = sorted.length > maxSlices;
    final head = overflow ? sorted.take(maxSlices - 1) : sorted;
    final result = <_Slice>[
      for (final (i, s) in head.indexed)
        _Slice(
          name: s.name,
          total: s.total,
          color: palette[i % palette.length],
        ),
    ];
    if (overflow) {
      result.add(
        _Slice(
          name: l10n.dashboardChartOther,
          total: sorted
              .skip(maxSlices - 1)
              .fold<double>(0, (sum, s) => sum + s.total),
          color: analyticsOtherColor(colors),
        ),
      );
    }
    return result;
  }
}

class _Slice {
  const _Slice({required this.name, required this.total, required this.color});

  final String name;
  final double total;
  final Color color;
}

class _Donut extends StatelessWidget {
  const _Donut({
    required this.slices,
    required this.size,
    required this.totalLabel,
    required this.emptyColor,
  });

  final List<_Slice> slices;
  final double size;
  final String totalLabel;
  final Color emptyColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    // centerSpaceRadius + radius must stay within size / 2, otherwise the
    // ring paints outside its box and over the legend.
    final centerRadius = size * 0.3;
    final ringWidth = size * 0.16;
    final drawable = slices.where((s) => s.total > 0).toList(growable: false);

    return Stack(
      alignment: Alignment.center,
      children: [
        PieChart(
          PieChartData(
            // All-zero data: fl_chart divides by the sum, so draw a neutral
            // ring instead of NaN arcs.
            sections: drawable.isEmpty
                ? [
                    PieChartSectionData(
                      value: 1,
                      color: emptyColor,
                      radius: ringWidth,
                      title: '',
                    ),
                  ]
                : [
                    for (final s in drawable)
                      PieChartSectionData(
                        value: s.total,
                        color: s.color,
                        radius: ringWidth,
                        title: '',
                      ),
                  ],
            centerSpaceRadius: centerRadius,
            centerSpaceColor: Colors.transparent,
            sectionsSpace: drawable.length > 1 ? 2 : 0,
            startDegreeOffset: -90,
            pieTouchData: PieTouchData(enabled: false),
          ),
        ),
        SizedBox(
          width: centerRadius * 1.6,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  totalLabel,
                  maxLines: 1,
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  l10n.analyticsTotalLabel,
                  maxLines: 1,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.name,
    required this.value,
  });

  final Color color;
  final String name;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dot = Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
    final nameText = Text(
      name,
      style: theme.textTheme.bodySmall,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    final valueText = Text(
      value,
      style: theme.textTheme.labelMedium,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs / 2),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Too narrow for name and value on one line (small phones or large
          // text): stack them so neither collapses to a sliver.
          final stacked =
              constraints.maxWidth <
              MediaQuery.textScalerOf(context).scale(240);
          return Row(
            crossAxisAlignment: stacked
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(
                  top: stacked ? HoomiSpacing.xs : 0,
                ),
                child: dot,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              if (stacked)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [nameText, valueText],
                  ),
                )
              else ...[
                Expanded(child: nameText),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(child: valueText),
              ],
            ],
          );
        },
      ),
    );
  }
}
