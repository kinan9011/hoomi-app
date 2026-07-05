import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/printing_analytics_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_consumption_chart.dart';
import 'widgets/printing_low_stock_row.dart';
import 'widgets/printing_material_donut.dart';
import 'widgets/printing_spend_chart.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_stats_grid.dart';

/// Main 3D Printing module dashboard.
///
/// Assembles all Wave 1 widgets: stats grid, 3 charts, spool cards, and low
/// stock rows. Guards loading, failure, and empty states before rendering the
/// main scaffold.
class PrintingDashboardScreen extends ConsumerWidget {
  const PrintingDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final spoolsState = ref.watch(printingSpoolsControllerProvider);
    final controller = ref.read(printingSpoolsControllerProvider.notifier);
    final analyticsState = ref.watch(printingAnalyticsControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // State guard 1: initial loading with no cached spools
    if (spoolsState.status == PrintingSpoolsStatus.loading &&
        spoolsState.allSpools.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.printingLoadingSpools,
          semanticsLabel: l10n.printingLoadingSpools,
        ),
      );
    }

    // State guard 2: total failure with no cached spools
    if (spoolsState.status == PrintingSpoolsStatus.failure &&
        spoolsState.allSpools.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.printingErrorState,
          retryLabel: l10n.retry,
          onRetry: controller.load,
        ),
      );
    }

    // State guard 3: empty — no spools exist
    if (spoolsState.status == PrintingSpoolsStatus.empty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingDashboardTitle)),
        body: EmptyStateView(
          icon: Icons.print_outlined,
          title: l10n.printingEmptyHeading,
          subtitle: l10n.printingEmptyBody,
          action: FilledButton(
            onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
            child: Text(l10n.printingEmptyCta),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.printingFabTooltip,
          onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
          child: const Icon(Icons.add),
        ),
      );
    }

    // Derive low stock spools: remaining < 10% of total weight
    final lowStockSpools = spoolsState.allSpools
        .where(
          (s) =>
              s.weightTotal > 0 &&
              s.weightRemaining / s.weightTotal < 0.10,
        )
        .toList();

    // Extract chart data from analytics state
    final consumptionData = analyticsState.consumption?.months ?? [];
    final materialData = analyticsState.breakdown?.byMaterial ?? [];
    final spendData = analyticsState.breakdown?.spendByQuarter ?? [];

    // Derive AsyncValue<AnalyticsSummary> for PrintingStatsGrid
    final AsyncValue<AnalyticsSummary> analyticsStatsAsync = switch (
      analyticsState.status
    ) {
      PrintingAnalyticsStatus.initial ||
      PrintingAnalyticsStatus.loading => const AsyncValue.loading(),
      PrintingAnalyticsStatus.failure => AsyncValue.error(
        analyticsState.error ?? 'Unknown error',
        StackTrace.empty,
      ),
      PrintingAnalyticsStatus.loaded => analyticsState.summary != null
          ? AsyncValue.data(analyticsState.summary!)
          : const AsyncValue.loading(),
    };

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.printingFabTooltip,
        onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.dashboardRefreshing,
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.bgRaised,
                    title: Text(
                      l10n.printingDashboardTitle,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.category_outlined),
                        tooltip: l10n.printingMaterialsTooltip,
                        onPressed: () =>
                            context.push(AppRoutes.threeDPrintingMaterials),
                      ),
                      IconButton(
                        icon: const Icon(Icons.print_outlined),
                        tooltip: l10n.printingPrintersTooltip,
                        onPressed: () => context.push(AppRoutes.printers),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_outlined),
                        tooltip: l10n.printingAddSpoolTooltip,
                        onPressed: () =>
                            context.push(AppRoutes.threeDPrintingCreate),
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      HoomiSpacing.lg,
                      horizontalPadding,
                      HoomiSpacing.xl,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // KPI stats grid
                        PrintingStatsGrid(statsAsync: analyticsStatsAsync),
                        SizedBox(height: density.gap),

                        // Consumption chart
                        SectionHeader(label: l10n.printingConsumptionSection),
                        PrintingConsumptionChart(data: consumptionData),
                        SizedBox(height: density.gap),

                        // Spend chart — real quarterly spend data from analytics
                        SectionHeader(label: l10n.printingSpendSection),
                        PrintingSpendChart(data: spendData),
                        SizedBox(height: density.gap),

                        // Material donut
                        SectionHeader(label: l10n.printingByMaterialSection),
                        PrintingMaterialDonut(data: materialData),
                        SizedBox(height: density.gap),

                        // Active spools section header
                        SectionHeader(
                          label: l10n.printingActiveSpoolsSection,
                          actionLabel: l10n.printingSeeAll,
                          onAction: () {},
                        ),

                        // Low stock alerts (conditional)
                        if (lowStockSpools.isNotEmpty) ...[
                          SectionHeader(label: l10n.printingLowStockSection),
                          ...lowStockSpools.map(
                            (s) => PrintingLowStockRow(spool: s),
                          ),
                          SizedBox(height: density.gap),
                        ],

                        // Spool cards list
                        ...spoolsState.allSpools.map(
                          (s) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: HoomiSpacing.sm,
                            ),
                            child: PrintingSpoolCard(
                              spool: s,
                              onTap: () => context.push(
                                AppRoutes.threeDPrintingDetail(s.id),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: HoomiSpacing.xl2),
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
