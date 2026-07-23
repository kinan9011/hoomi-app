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
import '../data/printing_spool_event_listener.dart';
import '../models/printing_models.dart';
import 'widgets/printing_batch_spool_form_sheet.dart';
import 'widgets/printing_consumption_chart.dart';
import 'widgets/printing_cost_by_material_chart.dart';
import 'widgets/printing_low_stock_row.dart';
import 'widgets/printing_material_donut.dart';

import 'widgets/printing_spend_chart.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_stats_grid.dart';
import 'widgets/printing_time_by_material_chart.dart';
import 'widgets/printing_time_by_printer_chart.dart';
import '../../../core/widgets/quick_action_card.dart';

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

  @override
  void initState() {
    super.initState();
    // Phase 151: wire the printing spool event listener's auto-archive
    // snackbar handler so the dashboard can localize the message via
    // its own AppLocalizations + ScaffoldMessenger context.
    printingAutoArchiveSnackbarHandler = _showAutoArchiveSnackbar;
  }

  @override
  void dispose() {
    if (printingAutoArchiveSnackbarHandler == _showAutoArchiveSnackbar) {
      printingAutoArchiveSnackbarHandler = null;
    }
    super.dispose();
  }

  void _showAutoArchiveSnackbar(String spoolName) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.printingSpoolAutoArchivedSnackbar(spoolName)),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
  }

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
          await _runBulkAction('delete', ids);
        },
      ),
    );
  }

  Future<void> _showBulkActionsSheet() async {
    if (_selectedIds.isEmpty) return;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ids = List<String>.unmodifiable(_selectedIds);
    final count = ids.length;
    final l10n = AppLocalizations.of(context)!;

    final action = await showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: colors.inkMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.locationItemCountLabel(count),
              style: Theme.of(sheetCtx).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ListTile(
              key: const ValueKey('bulkArchiveBtn'),
              leading: const Icon(Icons.archive_outlined),
              title: Text(l10n.printingBulkActionArchive),
              onTap: () => Navigator.of(sheetCtx).pop('archive'),
            ),
            ListTile(
              key: const ValueKey('bulkUnarchiveBtn'),
              leading: const Icon(Icons.unarchive_outlined),
              title: Text(l10n.printingBulkActionUnarchive),
              onTap: () => Navigator.of(sheetCtx).pop('unarchive'),
            ),
            ListTile(
              key: const ValueKey('bulkDeleteBtn'),
              leading: Icon(Icons.delete_outline, color: colors.danger),
              title: Text(l10n.printingBulkActionDelete, style: TextStyle(color: colors.danger)),
              onTap: () => Navigator.of(sheetCtx).pop('delete'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
        ),
      ),
    );

    if (action == null) return;
    if (!mounted) return;
    if (action == 'delete') {
      await _confirmBulkDelete();
      return;
    }
    await _runBulkAction(action, ids);
  }

  Future<void> _runBulkAction(String action, List<String> ids) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _bulkBusy = true);
    try {
      final notifier = ref.read(printingSpoolsControllerProvider.notifier);
      final int affected = switch (action) {
        'delete' => await notifier.bulkDeleteSpools(ids),
        'archive' ||
        'unarchive' => await notifier.bulkUpdateSpools(action, ids),
        _ => 0,
      };
      if (!mounted) return;
      _exitSelection();
      final message = affected >= ids.length
          ? l10n.printingBulkActionResultAll(_pastTense(action, l10n), affected)
          : l10n.printingBulkActionResult(_pastTense(action, l10n), affected, ids.length);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingSpoolSaveErrorSnackbar)),
        );
    } finally {
      if (mounted) {
        setState(() => _bulkBusy = false);
      }
    }
  }

  String _pastTense(String action, AppLocalizations l10n) {
    switch (action) {
      case 'archive':
        return l10n.printingBulkActionPastArchive;
      case 'unarchive':
        return l10n.printingBulkActionPastUnarchive;
      case 'delete':
      default:
        return l10n.printingBulkActionPastDelete;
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

  Widget _buildQuickActions(BuildContext context, HoomiColors colors, AppLocalizations l10n) {
    return Wrap(
      spacing: HoomiSpacing.md,
      runSpacing: HoomiSpacing.md,
      alignment: WrapAlignment.center,
      children: [
        QuickActionCard(
          icon: Icons.qr_code_scanner,
          label: l10n.printingScanSpoolFabTooltip,
          color: colors.primary,
          onTap: () => context.push(Routes.printingScanPrinting_),
        ),
        QuickActionCard(
          icon: Icons.category_outlined,
          label: l10n.printingMaterialsTitle,
          color: colors.success,
          onTap: () => context.push(Routes.printingMaterials_),
        ),
        QuickActionCard(
          icon: Icons.print_outlined,
          label: l10n.printingPrintersTitle,
          color: colors.warning,
          onTap: () => context.push(Routes.printingPrinters_),
        ),
        QuickActionCard(
          icon: Icons.location_on_outlined,
          label: l10n.printingLocationsTitle,
          color: colors.info,
          onTap: () => context.push(Routes.printingLocations_),
        ),
        QuickActionCard(
          icon: Icons.inventory_2_outlined,
          label: l10n.printingInventoryTitle,
          color: colors.primary,
          onTap: () => context.push(Routes.printingInventory_),
        ),
        QuickActionCard(
          icon: Icons.factory,
          label: l10n.printingManufacturersTitle,
          color: colors.primary,
          onTap: () => context.push(Routes.printingManufacturers_),
        ),
        QuickActionCard(
          icon: Icons.settings,
          label: l10n.printingSettingsTitle,
          color: colors.primary,
          onTap: () => context.push(Routes.printingSettings_),
        ),
        QuickActionCard(
          icon: Icons.download,
          label: l10n.printingCatalogTitle,
          color: colors.primary,
          onTap: () => context.push(Routes.printingCatalog_),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spoolsState = ref.watch(printingSpoolsControllerProvider);
    final controller = ref.read(printingSpoolsControllerProvider.notifier);
    final analyticsState = ref.watch(printingAnalyticsControllerProvider);
    final configState = ref.watch(printingDashboardConfigControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // State guard 1: initial loading with no cached spools
    if (spoolsState.status == PrintingSpoolsStatus.loading &&
        spoolsState.allSpools.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.printingLoadingSpools,
            semanticsLabel: l10n.printingLoadingSpools,
          ),
        ),
      );
    }

    // State guard 2: total failure with no cached spools
    if (spoolsState.status == PrintingSpoolsStatus.failure &&
        spoolsState.allSpools.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingErrorState,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    // State guard 3: empty — no spools exist
    if (spoolsState.status == PrintingSpoolsStatus.empty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.printingDashboardTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
        ),
        body: SafeArea(
          child: EmptyStateView(
            icon: Icons.print_outlined,
            title: l10n.printingEmptyHeading,
            subtitle: l10n.printingEmptyBody,
            action: FilledButton(
              onPressed: () => context.push(Routes.printingCreate_),
              child: Text(l10n.printingEmptyCta),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: null,
          tooltip: l10n.printingFabTooltip,
          onPressed: () => context.push(Routes.printingCreate_),
          child: const Icon(Icons.add),
        ),
      );
    }

    // Source-of-truth low-stock list. Prefer the backend's `fetchLowStockSpools`
    // (which honours settings.lowStockThreshold); fall back to a 10% local
    // calc when the endpoint hasn't returned yet or has errored.
    final lowStockSpools =
        spoolsState.lowStockSpools ??
        spoolsState.allSpools
            .where(
              (s) =>
                  s.weightTotal > 0 && s.weightRemaining / s.weightTotal < 0.10,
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
          : FloatingActionButton.extended(
              heroTag: null,
              tooltip: l10n.printingScanSpoolFabTooltip,
              icon: const Icon(Icons.qr_code_scanner),
              label: Text(l10n.printingScanSpoolFabTooltip),
              onPressed: () => context.push(Routes.printingScanPrinting_),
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
                                key: const ValueKey('bulkActionsBtn'),
                                onPressed: (_bulkBusy || _selectedIds.isEmpty)
                                    ? null
                                    : _showBulkActionsSheet,
                                child: Text(
                                  l10n.printingBulkActionsCount(_selectedIds.length),
                                  style: TextStyle(
                                    color: _selectedIds.isEmpty
                                        ? colors.inkMuted
                                        : colors.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ]
                        : [
                            if (breakpoint != LayoutBreakpoint.compact) ...[
                              IconButton(
                                icon: const Icon(Icons.category_outlined),
                                tooltip: l10n.printingMaterialsTooltip,
                                onPressed: () =>
                                    context.push(Routes.printingMaterials_),
                              ),
                              IconButton(
                                icon: const Icon(Icons.print_outlined),
                                tooltip: l10n.printingPrintersTooltip,
                                onPressed: () =>
                                    context.push(Routes.printingPrinters_),
                              ),
                              IconButton(
                                icon: const Icon(Icons.location_on_outlined),
                                tooltip: l10n.printingLocationsTitle,
                                onPressed: () =>
                                    context.push(Routes.printingLocations_),
                              ),
                              IconButton(
                                icon: const Icon(Icons.tune),
                                tooltip: l10n.printingSettingsTooltip,
                                onPressed: () =>
                                    context.push(Routes.printingSettings_),
                              ),
                            ] else
                              PopupMenuButton<String>(
                                icon: const Icon(Icons.more_vert),
                                tooltip: l10n.dashboardMoreActions,
                                onSelected: (value) {
                                  switch (value) {
                                    case 'materials':
                                      context.push(Routes.printingMaterials_);
                                      break;
                                    case 'printers':
                                      context.push(Routes.printingPrinters_);
                                      break;
                                    case 'locations':
                                      context.push(Routes.printingLocations_);
                                      break;
                                    case 'settings':
                                      context.push(Routes.printingSettings_);
                                      break;
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'materials',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.category_outlined, size: 20),
                                        const SizedBox(width: HoomiSpacing.sm),
                                        Text(l10n.printingMaterialsTooltip),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'printers',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.print_outlined, size: 20),
                                        const SizedBox(width: HoomiSpacing.sm),
                                        Text(l10n.printingPrintersTooltip),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'locations',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.location_on_outlined, size: 20),
                                        const SizedBox(width: HoomiSpacing.sm),
                                        Text(l10n.printingLocationsTitle),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'settings',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.tune, size: 20),
                                        const SizedBox(width: HoomiSpacing.sm),
                                        Text(l10n.printingSettingsTooltip),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            IconButton(
                              icon: const Icon(Icons.playlist_add),
                              tooltip: l10n.printingBatchCreateTooltip,
                              onPressed: _showBatchSheet,
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_outlined),
                              tooltip: l10n.printingAddSpoolTooltip,
                              onPressed: () =>
                                  context.push(Routes.printingCreate_),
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
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: HoomiSpacing.xl,
                          ),
                          child: _buildQuickActions(context, colors, l10n),
                        ),
                        ...gatedWidgets,
                        // Active spools section header
                        SectionHeader(
                          label: l10n.printingActiveSpoolsSection,
                          actionLabel: l10n.printingSeeAll,
                          onAction: () =>
                              context.push(Routes.printingInventory_),
                        ),

                        // Low stock alerts (conditional)
                        if (lowStockSpools.isNotEmpty) ...[
                          SectionHeader(label: l10n.printingLowStockSection),
                          Wrap(
                            spacing: HoomiSpacing.sm,
                            runSpacing: HoomiSpacing.sm,
                            children: lowStockSpools.map((s) {
                              return SizedBox(
                                width: breakpoint == LayoutBreakpoint.compact
                                    ? double.infinity
                                    : (breakpoint == LayoutBreakpoint.medium
                                        ? (constraints.maxWidth - horizontalPadding * 2 - HoomiSpacing.sm) / 2
                                        : (constraints.maxWidth - horizontalPadding * 2 - HoomiSpacing.sm * 2) / 3),
                                child: PrintingLowStockRow(spool: s),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: density.gap),
                        ],

                        // Spool cards list — Phase 91: multi-select aware
                        Wrap(
                          spacing: HoomiSpacing.sm,
                          runSpacing: HoomiSpacing.sm,
                          children: spoolsState.allSpools.map((s) {
                            return SizedBox(
                              width: breakpoint == LayoutBreakpoint.compact
                                  ? double.infinity
                                  : (breakpoint == LayoutBreakpoint.medium
                                      ? (constraints.maxWidth - horizontalPadding * 2 - HoomiSpacing.sm) / 2
                                      : (constraints.maxWidth - horizontalPadding * 2 - HoomiSpacing.sm * 2) / 3),
                              child: PrintingSpoolCard(
                                spool: s,
                                selected: _selectedIds.contains(s.id),
                                selectionMode: _selecting,
                                onTap: _selecting
                                    ? () => _toggleSelected(s.id)
                                    : () => context.push(
                                        Routes.printingSpoolDetail_(id: s.id),
                                      ),
                                onLongPress: () {
                                  if (_selecting) {
                                    _toggleSelected(s.id);
                                  } else {
                                    _enterSelection(s.id);
                                  }
                                },
                              ),
                            );
                          }).toList(),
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
      final widget = _widgetFor(l10n, w.id, analyticsState);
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

  Widget? _widgetFor(AppLocalizations l10n, String id, PrintingAnalyticsState s) {
    switch (id) {
      case 'stat_cards':
        final AsyncValue<AnalyticsSummary> async = switch (s.status) {
          PrintingAnalyticsStatus.initial || PrintingAnalyticsStatus.loading =>
            const AsyncValue<AnalyticsSummary>.loading(),
          PrintingAnalyticsStatus.failure => AsyncValue<AnalyticsSummary>.error(
            s.error ?? l10n.error,
            StackTrace.empty,
          ),
          PrintingAnalyticsStatus.loaded =>
            s.summary != null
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
          data:
              s.time ??
              const TimeBreakdownResponse(byMaterial: [], byPrinter: []),
        );
      default:
        return null;
    }
  }
}
