import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../shopping/ui/widgets/shopping_ui_helpers.dart';
import '../../utilities/models/utilities_models.dart';
import '../ui/widgets/dashboard_module_card.dart';
import 'utilities_dashboard_data.dart';
import 'utilities_dashboard_states.dart';

class WidgetCostBreakdown extends StatefulWidget {
  const WidgetCostBreakdown({super.key});

  @override
  State<WidgetCostBreakdown> createState() => _WidgetCostBreakdownState();
}

class _WidgetCostBreakdownState extends State<WidgetCostBreakdown> {
  String? _selectedMeterId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DashboardModuleCard(
      icon: Icons.donut_large_outlined,
      title: l10n.utilitiesWidgetBreakdownTitle,
      child: UtilitiesDashboardAsync(
        loadingHeight: 180,
        builder: (rows) {
          final selected = rows.firstWhere(
            (row) => row.meter.id == _selectedMeterId,
            orElse: () => rows.first,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (rows.length > 1) ...[
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selected.meter.id,
                    items: [
                      for (final row in rows)
                        DropdownMenuItem(
                          value: row.meter.id,
                          child: Text(
                            row.meter.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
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

class _BreakdownChart extends ConsumerWidget {
  const _BreakdownChart({required this.row});

  final DashboardMeterRow row;

  static const _centerRadius = 52.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final currency = row.currencyOr(ref.watch(shoppingCurrencyProvider));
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
    final sum = segments.fold<double>(0, (acc, s) => acc + s.value);
    // The server total is the rounded sum; prefer it so this card agrees
    // with the meter summary to the cent.
    final total = cost.total > 0 ? cost.total : sum;

    if (total <= 0) {
      return SizedBox(
        height: 120,
        child: Center(
          child: Text(
            l10n.utilitiesWidgetNoData,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ),
      );
    }

    String money(double value) => formatUtilityCost(context, currency, value);
    final percent = NumberFormat.percentPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          label: '${l10n.utilitiesCostBreakdownTotal}: ${money(total)}',
          excludeSemantics: true,
          child: SizedBox(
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
                          radius: 30,
                          title: '',
                        ),
                    ],
                    centerSpaceRadius: _centerRadius,
                    sectionsSpace: 2,
                    startDegreeOffset: -90,
                    pieTouchData: PieTouchData(enabled: false),
                  ),
                ),
                // Scale the total down to fit the hole instead of letting a
                // large amount (or 200% text) spill over the ring.
                SizedBox(
                  width: _centerRadius * 2 - HoomiSpacing.md,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.utilitiesCostBreakdownTotal,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                        Text(
                          money(total),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        for (final segment in segments)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 2),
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
                Expanded(
                  child: Text(
                    '${segment.label} · ${percent.format(segment.value / sum)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Text(
                  money(segment.value),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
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
