import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/printing_analytics_controller.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_batch_spool_form_sheet.dart';
import 'widgets/printing_consumption_chart.dart';
import 'widgets/printing_cost_by_material_chart.dart';
import 'widgets/printing_low_stock_row.dart';
import 'widgets/printing_material_donut.dart';
import 'widgets/printing_settings_sheet.dart';
import 'widgets/printing_spend_chart.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_stats_grid.dart';
import 'widgets/printing_time_by_material_chart.dart';
import 'widgets/printing_time_by_printer_chart.dart';

/// Main 3D Printing module dashboard.
///
/// Assembles all 7 dashboard widgets (per the per-user config) plus spool
/// cards and low-stock alerts. Widgets are gated by `visible` from the
/// dashboard config; their order is taken from the config's `order` field.
///
/// Selection mode (Phase 91): long-press a spool card to enter multi-select
/// for bulk delete. While selecting, the AppBar swaps to contextual actions
/// and a checkbox appears on each card.
class PrintingDashboardScreen extends ConsumerStatefulWidget {
  const PrintingDashboardScreen({super.key});

  @override
  ConsumerState<PrintingDashboardScreen> createState() =>
      _PrintingDashboardScreenState();
}

class _PrintingDashboardScreenState
    extends ConsumerState<PrintingDashboardScreen> {
  final Set<String> _selectedIds = <String>{};
  bool _selecting = false;
  bool _bulkBusy = false;

  void _enterSelection(String id) {
    setState(() {
      _selecting = true;
      _selectedIds
        ..clear()
        ..add(id);
    });
  }

  void _toggleSelected(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
        if (_selectedIds.isEmpty) _selecting = false;
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _exitSelection() {
    setState(() {
      _selectedIds.clear();
      _selecting = false;
    });
  }

  Future<void> _confirmBulkDelete() async {
    if (_selectedIds.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final count = _selectedIds.length;
    final ids = List<String>.unmodifiable(_selectedIds);

    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetCtx) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.printingBulkDeleteConfirm(count),
        description: '',
        destructiveLabel: l10n.printingBulkDeleteAction(count),
        keepLabel: l10n.printingBulkDeleteCancel,
        onConfirm: () async {
          Navigator.of(sheetCtx).pop();
          await _runBulkDelete(ids);
        },
      ),
    );
  }

  Future<void> _runBulkDelete(List<String> ids) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _bulkBusy = true);
    try {
      final affected = await ref
          .read(printingSpoolsControllerProvider.notifier)
          .bulkDeleteSpools(ids);
      if (!mounted) return;
      _exitSelection();
      final message = affected >= ids.length
          ? l10n.printingBulkDeleteSnackbarAll(affected)
          : l10n.printingBulkDeleteSnackbarPartial(affected, ids.length);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      // Keep the selection so the user can retry; show a generic error.
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(content: Text('Bulk delete failed. Try again.')),
        );
    } finally {
      if (mounted) {
        setState(() => _bulkBusy = false);
      }
    }
  }

  void _showBatchSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const PrintingBatchSpoolFormSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spoolsState = ref.watch(printingSpoolsControllerProvider);
    final controller = ref.read(printingSpoolsControllerProvider.notifier);
    final analyticsState = ref.watch(printingAnalyticsControllerProvider);
    final configState =
        ref.watch(printingDashboardConfigControllerProvider);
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

    final gatedWidgets = _buildConfigGatedWidgets(
      l10n: l10n,
      configState: configState,
      analyticsState: analyticsState,
      density: density,
    );

    return Scaffold(
      floatingActionButton: _selecting
          ? null
          : FloatingActionButton(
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
                    actions: _selecting
                        ? [
                            TextButton(
                              onPressed: _bulkBusy ? null : _exitSelection,
                              child: Text(l10n.printingBulkDeleteCancel),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: HoomiSpacing.sm,
                              ),
                              child: TextButton(
                                onPressed: (_bulkBusy || _selectedIds.isEmpty)
                                    ? null
                                    : _confirmBulkDelete,
                                child: Text(
                                  l10n.printingBulkDeleteAction(
                                    _selectedIds.length,
                                  ),
                                  style: TextStyle(
                                    color: _selectedIds.isEmpty
                                        ? colors.inkMuted
                                        : colors.danger,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ]
                        : [
                            IconButton(
                              icon: const Icon(Icons.category_outlined),
                              tooltip: l10n.printingMaterialsTooltip,
                              onPressed: () => context.push(
                                AppRoutes.threeDPrintingMaterials,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.print_outlined),
                              tooltip: l10n.printingPrintersTooltip,
                              onPressed: () => context.push(AppRoutes.printers),
                            ),
                            IconButton(
                              icon: const Icon(Icons.tune),
                              tooltip: l10n.printingSettingsTooltip,
                              onPressed: () =>
                                  showPrintingSettingsSheet(context),
                            ),
                            IconButton(
                              icon: const Icon(Icons.playlist_add),
                              tooltip: l10n.printingBatchCreateTooltip,
                              onPressed: _showBatchSheet,
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_outlined),
                              tooltip: l10n.printingAddSpoolTooltip,
                              onPressed: () => context.push(
                                AppRoutes.threeDPrintingCreate,
                              ),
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
                        ...gatedWidgets,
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

                        // Spool cards list — Phase 91: multi-select aware
                        ...spoolsState.allSpools.map(
                          (s) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: HoomiSpacing.sm,
                            ),
                            child: PrintingSpoolCard(
                              spool: s,
                              selected: _selectedIds.contains(s.id),
                              selectionMode: _selecting,
                              onTap: _selecting
                                  ? () => _toggleSelected(s.id)
                                  : () => context.push(
                                        AppRoutes.threeDPrintingDetail(s.id),
                                      ),
                              onLongPress: () {
                                if (_selecting) {
                                  _toggleSelected(s.id);
                                } else {
                                  _enterSelection(s.id);
                                }
                              },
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

  /// Renders the 7 dashboard widgets in the user's chosen order, skipping
  /// anything with `visible: false`. Falls back to the default all-visible
  /// layout when no config has loaded yet.
  List<Widget> _buildConfigGatedWidgets({
    required AppLocalizations l10n,
    required PrintingDashboardConfigState configState,
    required PrintingAnalyticsState analyticsState,
    required HoomiDensity density,
  }) {
    final defaults = <WidgetConfig>[
      const WidgetConfig(id: 'stat_cards', visible: true, order: 0),
      const WidgetConfig(id: 'consumption_chart', visible: true, order: 1),
      const WidgetConfig(id: 'spend_chart', visible: true, order: 2),
      const WidgetConfig(id: 'usage_by_type', visible: true, order: 3),
      const WidgetConfig(id: 'cost_by_material', visible: true, order: 4),
      const WidgetConfig(id: 'time_by_material', visible: true, order: 5),
      const WidgetConfig(id: 'time_by_printer', visible: true, order: 6),
    ];
    final ordered = configState.widgets.isEmpty
        ? defaults
        : ([...configState.widgets]
          ..sort((a, b) => a.order.compareTo(b.order)));

    final out = <Widget>[];
    for (final w in ordered) {
      if (!w.visible) continue;
      final label = _sectionLabelFor(l10n, w.id);
      if (label == null) continue;
      final widget = _widgetFor(w.id, analyticsState);
      if (widget == null) continue;
      out.add(SectionHeader(label: label));
      out.add(widget);
      out.add(SizedBox(height: density.gap));
    }
    return out;
  }

  String? _sectionLabelFor(AppLocalizations l10n, String id) {
    switch (id) {
      case 'stat_cards':
        return l10n.printingWidgetStatCardsTitle;
      case 'consumption_chart':
        return l10n.printingConsumptionSection;
      case 'spend_chart':
        return l10n.printingSpendSection;
      case 'usage_by_type':
        return l10n.printingByMaterialSection;
      case 'cost_by_material':
        return l10n.printingWidgetCostByMaterialTitle;
      case 'time_by_material':
        return l10n.printingWidgetTimeByMaterialTitle;
      case 'time_by_printer':
        return l10n.printingWidgetTimeByPrinterTitle;
      default:
        return null;
    }
  }

  Widget? _widgetFor(String id, PrintingAnalyticsState s) {
    switch (id) {
      case 'stat_cards':
        final AsyncValue<AnalyticsSummary> async = switch (s.status) {
          PrintingAnalyticsStatus.initial ||
          PrintingAnalyticsStatus.loading =>
            const AsyncValue<AnalyticsSummary>.loading(),
          PrintingAnalyticsStatus.failure => AsyncValue<AnalyticsSummary>.error(
              s.error ?? 'Unknown error',
              StackTrace.empty,
            ),
          PrintingAnalyticsStatus.loaded => s.summary != null
              ? AsyncValue<AnalyticsSummary>.data(s.summary!)
              : const AsyncValue<AnalyticsSummary>.loading(),
        };
        return PrintingStatsGrid(statsAsync: async);
      case 'consumption_chart':
        return PrintingConsumptionChart(
          data: s.consumption?.months ?? const <ConsumptionMonth>[],
        );
      case 'spend_chart':
        return PrintingSpendChart(
          data: s.breakdown?.spendByQuarter ?? const <QuarterlySpend>[],
        );
      case 'usage_by_type':
        return PrintingMaterialDonut(
          data: s.breakdown?.byMaterial ?? const <MaterialBreakdown>[],
        );
      case 'cost_by_material':
        return PrintingCostByMaterialChart(
          data: s.cost?.byMaterial ?? const <CostBreakdownItem>[],
        );
      case 'time_by_material':
        return PrintingTimeByMaterialChart(
          data: s.time?.byMaterial ?? const <TimeBreakdownItem>[],
        );
      case 'time_by_printer':
        return PrintingTimeByPrinterChart(
          data: s.time ??
              const TimeBreakdownResponse(byMaterial: [], byPrinter: []),
        );
      default:
        return null;
    }
  }
}
