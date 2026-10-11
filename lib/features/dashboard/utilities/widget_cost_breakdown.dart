import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/data/utilities_repository.dart';
import '../../utilities/models/utilities_models.dart';

class WidgetCostBreakdown extends ConsumerStatefulWidget {
  const WidgetCostBreakdown({super.key});

  @override
  ConsumerState<WidgetCostBreakdown> createState() =>
      _WidgetCostBreakdownState();
}

class _WidgetCostBreakdownState extends ConsumerState<WidgetCostBreakdown> {
  String? _selectedMeterId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_costBreakdownProvider);
    return _BreakdownCard(
      title: l10n.utilitiesWidgetBreakdownTitle,
      child: async.when(
        loading: () => const SizedBox(height: 180, child: LoadingView()),
        error: (error, _) => ErrorView(
          message: l10n.utilitiesErrorState,
          onRetry: () => ref.invalidate(_costBreakdownProvider),
          retryLabel: l10n.retry,
        ),
        data: (rows) {
          if (rows.isEmpty) return Text(l10n.utilitiesEmptyHeading);
          final selectedId = rows.any((row) => row.meter.id == _selectedMeterId)
              ? _selectedMeterId!
              : rows.first.meter.id;
          final selected = rows.firstWhere((row) => row.meter.id == selectedId);
          return Column(
            children: [
              if (rows.length > 1) ...[
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selectedId,
                    items: [
                      for (final row in rows)
                        DropdownMenuItem(
                          value: row.meter.id,
                          child: Text(row.meter.name),
                        ),
                    ],
                    onChanged: (value) =>
                        setState(() => _selectedMeterId = value),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              _BreakdownChart(row: selected),
            ],
          );
        },
      ),
    );
  }
}

final _costBreakdownProvider =
    FutureProvider.autoDispose<List<_BreakdownRowData>>((ref) async {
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
          return _BreakdownRowData(meter: meter, stats: stats);
        }),
      );
      return rows;
    });

class _BreakdownRowData {
  const _BreakdownRowData({required this.meter, required this.stats});

  final MeterOut meter;
  final MeterStatsOut? stats;
}

class _BreakdownCard extends StatelessWidget {
  const _BreakdownCard({required this.title, required this.child});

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
              Icon(Icons.donut_large_outlined, color: colors.accent, size: 20),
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

class _BreakdownChart extends StatelessWidget {
  const _BreakdownChart({required this.row});

  final _BreakdownRowData row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final cost = row.stats?.costToDate ?? const CostResult();
    final segments = [
      _Segment(l10n.utilitiesCostBreakdownBase, cost.baseCost, colors.accent),
      _Segment(
        l10n.utilitiesCostBreakdownOverage,
        cost.overageCost,
        colors.danger,
      ),
      _Segment(
        l10n.utilitiesCostBreakdownStanding,
        cost.standingCost,
        colors.info,
      ),
    ].where((segment) => segment.value > 0).toList(growable: false);
    final total = segments.fold<double>(
      0,
      (sum, segment) => sum + segment.value,
    );
    final formatter = NumberFormat.simpleCurrency(name: 'EUR', locale: locale);

    if (total <= 0) {
      return SizedBox(
        height: 160,
        child: Center(
          child: Text(
            l10n.utilitiesWidgetNoData,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sections: [
                    for (final segment in segments)
                      PieChartSectionData(
                        value: segment.value,
                        color: segment.color,
                        radius: 54,
                        title: '',
                      ),
                  ],
                  centerSpaceRadius: 52,
                  sectionsSpace: 2,
                  startDegreeOffset: -90,
                  pieTouchData: PieTouchData(enabled: false),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.utilitiesCostBreakdownTotal,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  Text(
                    formatter.format(total),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Column(
          children: [
            for (final segment in segments)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: segment.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(child: Text(segment.label)),
                    Text(
                      formatter.format(segment.value),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Segment {
  const _Segment(this.label, this.value, this.color);

  final String label;
  final double value;
  final Color color;
}
