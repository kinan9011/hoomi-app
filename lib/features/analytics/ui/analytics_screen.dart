import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import '../data/analytics_controller.dart';
import '../models/analytics_models.dart';
import 'widgets/analytics_bar_card.dart';
import 'widgets/analytics_donut_card.dart';
import 'widgets/analytics_lent_card.dart';
import 'widgets/analytics_line_card.dart';
import 'widgets/analytics_list_card.dart';
import 'widgets/analytics_section_shell.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(analyticsControllerProvider);
    final controller = ref.read(analyticsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.analyticsTitle)),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.analyticsRefreshing,
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final hPad = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  hPad,
                  HoomiSpacing.lg,
                  hPad,
                  HoomiSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: breakpoint == LayoutBreakpoint.expanded
                          ? 1120
                          : double.infinity,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.sm),
                        ],

                        // Section 1: Value by Category
                        AnalyticsSectionShell<List<TagStat>>(
                          title: l10n.analyticsCategoryValueTitle,
                          section: state.tagStats,
                          emptyMessage: l10n.analyticsCategoryEmpty,
                          onRetry: controller.reloadTagStats,
                          builder: (data) => AnalyticsDonutCard(
                            stats: data
                                .map((s) => (name: s.name, total: s.total))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 2: Value by Location
                        AnalyticsSectionShell<List<LocationStat>>(
                          title: l10n.analyticsLocationValueTitle,
                          section: state.locationStats,
                          emptyMessage: l10n.analyticsLocationEmpty,
                          onRetry: controller.reloadLocationStats,
                          builder: (data) => AnalyticsDonutCard(
                            stats: data
                                .map((s) => (name: s.name, total: s.total))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 3: Total Value Over Time
                        // Period chips are in headerExtra — rendered between title and
                        // status branch so they remain visible during reload (UI-SPEC).
                        AnalyticsSectionShell<ValueOverTime>(
                          title: l10n.analyticsTotalValueOverTimeTitle,
                          section: state.valueOverTime,
                          emptyMessage: l10n.analyticsValueOverTimeEmpty,
                          onRetry: controller.reloadValueOverTime,
                          shimmerHeight: 180,
                          headerExtra: _buildPeriodChips(
                            context,
                            state.period,
                            controller.setPeriod,
                            l10n,
                          ),
                          builder: (data) => AnalyticsLineCard(data: data),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 4: Maintenance Costs
                        AnalyticsSectionShell<List<MaintenanceCostByPeriod>>(
                          title: l10n.analyticsMaintenanceCostsTitle,
                          section: state.maintenanceCosts,
                          emptyMessage: l10n.analyticsMaintenanceCostsEmpty,
                          onRetry: controller.reloadMaintenanceCosts,
                          shimmerHeight: 160,
                          builder: (data) => AnalyticsBarCard(costs: data),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 5: Most Expensive Items
                        AnalyticsSectionShell<List<ItemSummary>>(
                          title: l10n.analyticsTopItemsTitle,
                          section: state.mostExpensive,
                          emptyMessage: l10n.analyticsTopItemsEmpty,
                          onRetry: controller.reloadMostExpensive,
                          shimmerHeight: 200,
                          builder: (data) =>
                              AnalyticsListCard(items: data, showRank: true),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 6: Upcoming Warranties
                        AnalyticsSectionShell<List<ItemSummary>>(
                          title: l10n.analyticsWarrantyExpiringTitle,
                          subtitle: l10n.analyticsWarrantyExpiringSubtitle,
                          section: state.warrantyExpiring,
                          emptyMessage: l10n.analyticsWarrantyExpiringEmpty,
                          onRetry: controller.reloadWarrantyExpiring,
                          shimmerHeight: 160,
                          builder: (data) => AnalyticsListCard(
                            items: data,
                            warrantyMode: true,
                            showRank: false,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),

                        // Section 7: Lent Items (standalone card — no shell)
                        AnalyticsLentCard(
                          section: state.activeLending,
                          title: l10n.analyticsLentItemsTitle,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPeriodChips(
    BuildContext context,
    AnalyticsPeriod current,
    Future<void> Function(AnalyticsPeriod) onChanged,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: AnalyticsPeriod.values
              .map(
                (p) => Padding(
                  padding: const EdgeInsets.only(right: HoomiSpacing.sm),
                  child: FilterChip(
                    label: Text(_periodLabel(p, l10n)),
                    selected: current == p,
                    onSelected: (_) => onChanged(p),
                    selectedColor: theme.colorScheme.primaryContainer,
                    checkmarkColor: theme.colorScheme.primary,
                    side: BorderSide(
                      color: current == p
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  static String _periodLabel(AnalyticsPeriod period, AppLocalizations l10n) {
    return switch (period) {
      AnalyticsPeriod.oneMonth => l10n.analyticsPeriod1M,
      AnalyticsPeriod.threeMonths => l10n.analyticsPeriod3M,
      AnalyticsPeriod.sixMonths => l10n.analyticsPeriod6M,
      AnalyticsPeriod.oneYear => l10n.analyticsPeriod1Y,
      AnalyticsPeriod.all => l10n.analyticsPeriodAll,
    };
  }
}
