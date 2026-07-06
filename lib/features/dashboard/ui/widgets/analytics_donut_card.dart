import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Pure data widget that renders a donut PieChart with legend.
/// Callers wrap this inside an [AnalyticsSectionShell] builder.
///
/// Each entry in [stats] must have a [name] and [total].
class AnalyticsDonutCard extends StatelessWidget {
  const AnalyticsDonutCard({
    super.key,
    required this.stats,
  });

  final List<({String name, double total})> stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final hoomiColors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    final grandTotal = stats.fold<double>(0, (sum, s) => sum + s.total);
    final totalFormatted = NumberFormat.compact(locale: locale).format(grandTotal);

    final semanticsLabel = stats.isEmpty
        ? '${l10n.semanticsDonutChart}: ${l10n.analyticsTotalLabel}'
        : () {
            final pts = stats
                .take(5)
                .map((s) =>
                    '${s.name} ${NumberFormat.compact(locale: locale).format(s.total)}')
                .join(', ');
            return '${l10n.semanticsDonutChart}: ${l10n.analyticsTotalLabel}, $pts';
          }();

    return Column(
      children: [
        Semantics(
          label: semanticsLabel,
          excludeSemantics: true,
          child: SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sections: List.generate(stats.length, (i) {
                    final s = stats[i];
                    return PieChartSectionData(
                      value: s.total,
                      color: _segmentColor(i, hoomiColors),
                      radius: 60,
                      title: '',
                    );
                  }),
                  centerSpaceRadius: 60,
                  centerSpaceColor: Colors.transparent,
                  sectionsSpace: 2,
                  startDegreeOffset: -90,
                  pieTouchData: PieTouchData(enabled: false),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    totalFormatted,
                    style: theme.textTheme.titleLarge,
                  ),
                  Text(
                    l10n.analyticsTotalLabel,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          child: Column(
            children: List.generate(stats.length, (i) {
              final s = stats[i];
              final color = _segmentColor(i, hoomiColors);
              final valueFormatted =
                  NumberFormat.compact(locale: locale).format(s.total);
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        s.name,
                        style: theme.textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      valueFormatted,
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Color _segmentColor(int index, HoomiColors colors) {
    const palette = <Color Function(HoomiColors)>[
      _primary,
      _secondary,
      _info,
      _success,
      _warning,
      _danger,
    ];
    return palette[index % palette.length](colors);
  }

  static Color _primary(HoomiColors c) => c.primary;
  static Color _secondary(HoomiColors c) => c.secondary;
  static Color _info(HoomiColors c) => c.info;
  static Color _success(HoomiColors c) => c.success;
  static Color _warning(HoomiColors c) => c.warning;
  static Color _danger(HoomiColors c) => c.danger;
}
