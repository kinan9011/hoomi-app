import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_analytics_controller.dart';
import '../data/printing_attention_controller.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../data/printing_printers_controller.dart';
import '../data/printing_spool_event_listener.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_batch_spool_form_sheet.dart';
import 'widgets/printing_consumption_chart.dart';
import 'widgets/printing_cost_by_material_chart.dart';
import 'printer_status_label.dart';
import 'widgets/printing_low_stock_row.dart';
import 'widgets/printing_printer_auto_jobs_section.dart';
import 'widgets/printing_material_donut.dart';
import 'widgets/printing_spend_chart.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_stats_grid.dart';
import 'widgets/printing_time_by_material_chart.dart';
import 'widgets/printing_time_by_printer_chart.dart';

/// Main 3D printing dashboard.
///
/// Existing providers, routes, models, controller methods, backend behavior,
/// and public screen API are intentionally preserved. The screen owns only
/// view state such as multi-selection and bulk-action progress.
class PrintingDashboardScreen extends ConsumerStatefulWidget {
  const PrintingDashboardScreen({super.key});

  @override
  ConsumerState<PrintingDashboardScreen> createState() =>
      _PrintingDashboardScreenState();
}

class _PrintingDashboardScreenState
    extends ConsumerState<PrintingDashboardScreen> {
  final Set<String> _selectedIds = <String>{};

  late final void Function(String spoolName) _autoArchiveHandler;

  bool _selecting = false;
  bool _bulkBusy = false;

  @override
  void initState() {
    super.initState();
    _autoArchiveHandler = _showAutoArchiveSnackbar;
    printingAutoArchiveSnackbarHandler = _autoArchiveHandler;
  }

  @override
  void dispose() {
    if (printingAutoArchiveSnackbarHandler == _autoArchiveHandler) {
      printingAutoArchiveSnackbarHandler = null;
    }
    super.dispose();
  }

  void _showAutoArchiveSnackbar(String spoolName) {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;
    _showSnackbar(l10n.printingSpoolAutoArchivedSnackbar(spoolName));
  }

  void _showSnackbar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
  }

  Future<void> _refreshAll() async {
    ref.invalidate(printingAnalyticsControllerProvider);
    ref.invalidate(printingDashboardConfigControllerProvider);
    ref.invalidate(printingAttentionProvider);
    await ref.read(printingSpoolsControllerProvider.notifier).refresh();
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
      if (_selectedIds.remove(id)) {
        if (_selectedIds.isEmpty) {
          _selecting = false;
        }
        return;
      }

      _selectedIds.add(id);
    });
  }

  void _exitSelection() {
    if (!_selecting && _selectedIds.isEmpty) return;

    setState(() {
      _selectedIds.clear();
      _selecting = false;
    });
  }

  Future<void> _confirmBulkDelete() async {
    if (_selectedIds.isEmpty || _bulkBusy) return;

    final l10n = AppLocalizations.of(context)!;
    final count = _selectedIds.length;
    final ids = List<String>.unmodifiable(_selectedIds);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline_rounded,
        title: l10n.printingBulkDeleteConfirm(count),
        description: l10n.printingBulkDeleteDescription(count),
        destructiveLabel: l10n.printingBulkDeleteAction(count),
        keepLabel: l10n.printingBulkDeleteCancel,
        onConfirm: () async {
          Navigator.of(sheetContext).pop();
          await _runBulkAction('delete', ids);
        },
      ),
    );
  }

  Future<void> _showBulkActionsSheet() async {
    if (_selectedIds.isEmpty || _bulkBusy) return;

    final ids = List<String>.unmodifiable(_selectedIds);
    final count = ids.length;
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: colorScheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                ),
                child: Text(
                  l10n.printingSelectedCount(count),
                  style: Theme.of(
                    sheetContext,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              _BulkActionTile(
                key: const ValueKey('bulkArchiveBtn'),
                icon: Icons.archive_outlined,
                label: l10n.printingBulkActionArchive,
                onTap: () => Navigator.of(sheetContext).pop('archive'),
              ),
              _BulkActionTile(
                key: const ValueKey('bulkUnarchiveBtn'),
                icon: Icons.unarchive_outlined,
                label: l10n.printingBulkActionUnarchive,
                onTap: () => Navigator.of(sheetContext).pop('unarchive'),
              ),
              _BulkActionTile(
                key: const ValueKey('bulkDeleteBtn'),
                icon: Icons.delete_outline_rounded,
                label: l10n.printingBulkActionDelete,
                foregroundColor: colorScheme.error,
                onTap: () => Navigator.of(sheetContext).pop('delete'),
              ),
            ],
          ),
        ),
      ),
    );

    if (action == null || !mounted) return;

    if (action == 'delete') {
      await _confirmBulkDelete();
      return;
    }

    await _runBulkAction(action, ids);
  }

  Future<void> _runBulkAction(String action, List<String> ids) async {
    if (_bulkBusy || ids.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() => _bulkBusy = true);

    try {
      final notifier = ref.read(printingSpoolsControllerProvider.notifier);
      final affected = switch (action) {
        'delete' => await notifier.bulkDeleteSpools(ids),
        'archive' ||
        'unarchive' => await notifier.bulkUpdateSpools(action, ids),
        _ => 0,
      };

      if (!mounted) return;

      _exitSelection();
      final pastTense = _pastTense(action, l10n);
      final message = affected >= ids.length
          ? l10n.printingBulkActionResultAll(pastTense, affected)
          : l10n.printingBulkActionResult(pastTense, affected, ids.length);
      _showSnackbar(message);
    } catch (_) {
      if (!mounted) return;
      _showSnackbar(l10n.printingSpoolSaveErrorSnackbar);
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
      backgroundColor: Theme.of(context).colorScheme.surface,
      clipBehavior: Clip.antiAlias,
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
    final analyticsState = ref.watch(printingAnalyticsControllerProvider);
    final configState = ref.watch(printingDashboardConfigControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;

    final isInitialLoading =
        spoolsState.status == PrintingSpoolsStatus.loading &&
        spoolsState.allSpools.isEmpty;
    final isInitialFailure =
        spoolsState.status == PrintingSpoolsStatus.failure &&
        spoolsState.allSpools.isEmpty;

    if (isInitialLoading) {
      return _buildInitialStateScaffold(
        child: LoadingView(
          message: l10n.printingLoadingSpools,
          semanticsLabel: l10n.printingLoadingSpools,
        ),
      );
    }

    if (isInitialFailure) {
      return _buildInitialStateScaffold(
        child: ErrorView(
          message: l10n.printingErrorState,
          retryLabel: l10n.retry,
          onRetry: _refreshAll,
        ),
      );
    }

    final spools = spoolsState.allSpools;
    final lowStockSpools =
        spoolsState.lowStockSpools ??
        spools
            .where(
              (spool) =>
                  spool.weightTotal > 0 &&
                  spool.weightRemaining / spool.weightTotal < 0.10,
            )
            .toList(growable: false);
    final runningLow = spools
        .where((s) => !s.archived && printingSpoolIsLow(s))
        .length;

    final analyticsEntries = _buildConfigGatedEntries(
      l10n: l10n,
      configState: configState,
      analyticsState: analyticsState,
    );

    // Hidden while loading or on failure: the dashboard must not break on it.
    final attentionCount =
        ref.watch(printingAttentionProvider).valueOrNull?.count ?? 0;
    final hasPartialFailure =
        spoolsState.status == PrintingSpoolsStatus.failure ||
        analyticsState.status == PrintingAnalyticsStatus.failure;

    Widget spoolCard(SpoolOut spool) => RepaintBoundary(
      key: ValueKey<String>('printing-spool-${spool.id}'),
      child: PrintingSpoolRingCard(
        spool: spool,
        selected: _selectedIds.contains(spool.id),
        selectionMode: _selecting,
        onTap: _selecting
            ? () => _toggleSelected(spool.id)
            : () => context.push(Routes.printingSpoolDetail_(id: spool.id)),
        onLongPress: () =>
            _selecting ? _toggleSelected(spool.id) : _enterSelection(spool.id),
      ),
    );

    Widget box(Widget child) => SliverToBoxAdapter(child: child);

    return PopScope(
      // Back while selecting only leaves selection mode.
      canPop: !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exitSelection();
      },
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.escape): _exitSelection,
          const SingleActivator(LogicalKeyboardKey.keyR, control: true): () {
            _refreshAll();
          },
        },
        child: Focus(
          autofocus: true,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            // One bar: the screen's own (the manifest turns the shell's off
            // here), swapped for the selection bar while selecting.
            appBar: _selecting
                ? _buildSelectionBar(l10n)
                : shellTopBar(
                    context,
                    title: HoomiModule.printing.shortLabel(l10n),
                  ),
            floatingActionButton: _selecting
                ? null
                : HFab(
                    label: l10n.printingAddSpoolTooltip,
                    onPressed: () => context.push(Routes.printingCreate_),
                  ),
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  // GlassScreen gutters: 16 on phones; 32+ and centred at
                  // 1120 on desktop.
                  final side = width >= 900
                      ? math.max(
                          32.0,
                          (width - GlassScreen.maxContentWidth) / 2,
                        )
                      : 16.0;
                  // Design `useCols(2, 4)`; 3 on the medium rail layout.
                  final columns = width >= 900 ? 4 : (width >= 600 ? 3 : 2);
                  final rowCount = (spools.length / columns).ceil();

                  return RefreshIndicator(
                    semanticsLabel: l10n.dashboardRefreshing,
                    onRefresh: _refreshAll,
                    child: CustomScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        if (_bulkBusy)
                          const SliverToBoxAdapter(
                            child: LinearProgressIndicator(minHeight: 3),
                          ),
                        SliverPadding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            side,
                            4,
                            side,
                            0,
                          ),
                          sliver: SliverMainAxisGroup(
                            slivers: [
                              box(
                                _Header(
                                  subtitle: l10n.printingHomeSubtitle(
                                    spools.length,
                                    runningLow,
                                  ),
                                ),
                              ),
                              if (hasPartialFailure)
                                box(
                                  Semantics(
                                    liveRegion: true,
                                    child: HBanner(
                                      tone: HTone.danger,
                                      icon: Icons.error_outline_rounded,
                                      title: l10n.printingPartialErrorMessage,
                                      actionLabel: l10n.retry,
                                      onAction: _refreshAll,
                                    ),
                                  ),
                                ),
                              if (attentionCount > 0)
                                box(
                                  Semantics(
                                    liveRegion: true,
                                    child: HBanner(
                                      tone: HTone.warn,
                                      icon: Icons.error_outline_rounded,
                                      title: l10n.printingAttentionBanner(
                                        attentionCount,
                                      ),
                                      actionLabel: l10n.printingAttentionOpen,
                                      onAction: () => context.push(
                                        Routes.printingAttention_,
                                      ),
                                    ),
                                  ),
                                ),
                              box(
                                SecTitle(
                                  title: l10n.printingActiveSpoolsSection,
                                  actionLabel: l10n.printingSeeAll,
                                  onAction: () =>
                                      context.push(Routes.printingInventory_),
                                ),
                              ),
                              if (spools.isEmpty)
                                box(
                                  GlassCard(
                                    child: EmptyStateView(
                                      icon: Icons.print_outlined,
                                      title: l10n.printingEmptyHeading,
                                      subtitle: l10n.printingEmptyBody,
                                      action: HButton(
                                        icon: Icons.add_rounded,
                                        label: l10n.printingEmptyCta,
                                        onPressed: () => context.push(
                                          Routes.printingCreate_,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              else
                                SliverList.separated(
                                  itemCount: rowCount,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, row) => Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (var c = 0; c < columns; c++) ...[
                                        if (c > 0) const SizedBox(width: 10),
                                        Expanded(
                                          child:
                                              row * columns + c < spools.length
                                              ? spoolCard(
                                                  spools[row * columns + c],
                                                )
                                              : const SizedBox.shrink(),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              box(const _PrintersSection()),
                              box(
                                Padding(
                                  padding: const EdgeInsets.only(top: 14),
                                  child: HButton.glass(
                                    full: true,
                                    icon: Icons.qr_code_scanner_rounded,
                                    label: l10n.printingHomeScanLabel,
                                    onPressed: () => context.push(
                                      Routes.printingScanPrinting_,
                                    ),
                                  ),
                                ),
                              ),
                              box(
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: HButton.glass(
                                    full: true,
                                    icon: Icons.playlist_add_rounded,
                                    label: l10n.printingBatchCreateTooltip,
                                    onPressed: _showBatchSheet,
                                  ),
                                ),
                              ),
                              if (lowStockSpools.isNotEmpty) ...[
                                box(
                                  SecTitle(title: l10n.printingLowStockSection),
                                ),
                                box(
                                  GlassList(
                                    children: [
                                      for (
                                        var i = 0;
                                        i < lowStockSpools.length;
                                        i++
                                      )
                                        PrintingLowStockRow(
                                          spool: lowStockSpools[i],
                                          divider: i > 0,
                                          onTap: () => context.push(
                                            Routes.printingSpoolDetail_(
                                              id: lowStockSpools[i].id,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                              if (analyticsEntries.isNotEmpty)
                                box(
                                  _AnalyticsLayout(
                                    entries: analyticsEntries,
                                    gap: density.gap,
                                  ),
                                ),
                              // Clears the FAB.
                              box(const SizedBox(height: 96)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInitialStateScaffold({required Widget child}) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(
        context,
        title: HoomiModule.printing.shortLabel(AppLocalizations.of(context)!),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.lg),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildSelectionBar(AppLocalizations l10n) {
    return GlassTopBar(
      leading: TopBarLeading.close,
      onLeading: _bulkBusy ? () {} : _exitSelection,
      title: Semantics(
        label: l10n.printingSelectionModeSemantics(_selectedIds.length),
        child: Text(l10n.printingSelectedCount(_selectedIds.length)),
      ),
      actions: [
        HIconButton(
          key: const ValueKey('bulkActionsBtn'),
          icon: Icons.more_horiz_rounded,
          label: l10n.dashboardMoreActions,
          onPressed: _selectedIds.isEmpty || _bulkBusy
              ? null
              : _showBulkActionsSheet,
        ),
      ],
    );
  }

  List<_AnalyticsEntry> _buildConfigGatedEntries({
    required AppLocalizations l10n,
    required PrintingDashboardConfigState configState,
    required PrintingAnalyticsState analyticsState,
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

    final entries = <_AnalyticsEntry>[];
    for (final config in ordered) {
      if (!config.visible) continue;

      final label = _sectionLabelFor(l10n, config.id);
      final child = _widgetFor(l10n, config.id, analyticsState);
      if (label == null || child == null) continue;

      entries.add(_AnalyticsEntry(id: config.id, label: label, child: child));
    }

    return entries;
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

  Widget? _widgetFor(
    AppLocalizations l10n,
    String id,
    PrintingAnalyticsState state,
  ) {
    switch (id) {
      case 'stat_cards':
        final AsyncValue<AnalyticsSummary> async = switch (state.status) {
          PrintingAnalyticsStatus.initial || PrintingAnalyticsStatus.loading =>
            const AsyncValue<AnalyticsSummary>.loading(),
          PrintingAnalyticsStatus.failure => AsyncValue<AnalyticsSummary>.error(
            state.error ?? l10n.error,
            StackTrace.empty,
          ),
          PrintingAnalyticsStatus.loaded =>
            state.summary != null
                ? AsyncValue<AnalyticsSummary>.data(state.summary!)
                : const AsyncValue<AnalyticsSummary>.loading(),
        };
        return PrintingStatsGrid(statsAsync: async);
      case 'consumption_chart':
        return PrintingConsumptionChart(
          data: state.consumption?.months ?? const <ConsumptionMonth>[],
        );
      case 'spend_chart':
        return PrintingSpendChart(
          data: state.breakdown?.spendByQuarter ?? const <QuarterlySpend>[],
        );
      case 'usage_by_type':
        return PrintingMaterialDonut(
          data: state.breakdown?.byMaterial ?? const <MaterialBreakdown>[],
        );
      case 'cost_by_material':
        return PrintingCostByMaterialChart(
          data: state.cost?.byMaterial ?? const <CostBreakdownItem>[],
        );
      case 'time_by_material':
        return PrintingTimeByMaterialChart(
          data: state.time?.byMaterial ?? const <TimeBreakdownItem>[],
        );
      case 'time_by_printer':
        return PrintingTimeByPrinterChart(
          data:
              state.time ??
              const TimeBreakdownResponse(byMaterial: [], byPrinter: []),
        );
      default:
        return null;
    }
  }
}

/// `BigTitle` plus the design's top-bar tools (catalog, materials,
/// manufacturers, label presets, locations, settings); the shell owns the
/// bar at this root. On phones the buttons sit above the title.
class _Header extends StatelessWidget {
  const _Header({required this.subtitle});

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = BigTitle(
      title: l10n.moduleShortPrinting,
      subtitle: subtitle,
      module: HoomiModule.printing,
    );
    final buttons = Wrap(
      alignment: WrapAlignment.end,
      spacing: 4.0,
      children: [
        for (final (icon, label, route) in [
          (
            Icons.download_outlined,
            l10n.printingCatalogTitle,
            Routes.printingCatalog_,
          ),
          (
            Icons.category_outlined,
            l10n.printingMaterialsTitle,
            Routes.printingMaterials_,
          ),
          (
            Icons.factory_outlined,
            l10n.printingManufacturersTitle,
            Routes.printingManufacturers_,
          ),
          (
            Icons.qr_code_2_rounded,
            l10n.printingLabelPresetsTitle,
            Routes.printingLabelPresets_,
          ),
          (
            Icons.location_on_outlined,
            l10n.printingLocationsTitle,
            Routes.printingLocations_,
          ),
          (
            Icons.settings_outlined,
            l10n.printingSettingsTitle,
            Routes.printingSettings_,
          ),
        ])
          HIconButton(
            icon: icon,
            label: label,
            size: 48,
            onPressed: () => context.push(route),
          ),
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 600) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(alignment: AlignmentDirectional.centerEnd, child: buttons),
              title,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: title),
            Flexible(child: buttons),
          ],
        );
      },
    );
  }
}

/// "Printers" `GlassList` (`hoomi-screens3.jsx:306-311`).
class _PrintersSection extends ConsumerWidget {
  const _PrintersSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingPrintersControllerProvider);
    final printers = state.printers;
    final loading =
        state.status == PrintingPrintersStatus.initial ||
        state.status == PrintingPrintersStatus.loading;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title: l10n.printingPrintersTitle,
          actionLabel: l10n.printingSeeAll,
          onAction: () => context.push(Routes.printingPrinters_),
        ),
        if (printers.isNotEmpty)
          GlassList(
            children: [
              for (var i = 0; i < printers.length; i++)
                _PrinterRow(printer: printers[i], divider: i > 0),
            ],
          )
        else if (!loading)
          GlassList(
            children: [
              HRow(
                leading: HThumb(
                  icon: Icons.print_rounded,
                  hue: HoomiModule.printing.hue,
                  size: 46,
                ),
                title: Text(l10n.printingPrintersEmptyHeading),
                subtitle: Text(l10n.printingPrintersEmptyBody),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: context.glass.inkMuted,
                ),
                onTap: () => context.push(Routes.printingPrinters_),
              ),
            ],
          ),
      ],
    );
  }
}

class _PrinterRow extends ConsumerWidget {
  const _PrinterRow({required this.printer, required this.divider});

  final PrinterOut printer;
  final bool divider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final printing = printer.status == 'printing';
    // Same fetch + cache key as the printer detail (no second GET on
    // root → detail); only watched while printing, so idle printers cost
    // nothing.
    final job = printing
        ? currentPrintJob(
            printer,
            ref
                    .watch(printerJobsProvider(printerJobsKey(printer)))
                    .valueOrNull ??
                const [],
          )
        : null;
    final loaded = printer.activeSpoolName.isNotEmpty
        ? l10n.printingHomeLoaded(printer.activeSpoolName)
        : l10n.printingPrinterNoActiveSpool;
    return HRow(
      divider: divider,
      leading: HThumb(
        icon: Icons.print_rounded,
        hue: HoomiModule.printing.hue,
        size: 46,
      ),
      title: Text(printer.name),
      subtitle: printing
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(job == null || job.name.isEmpty ? loaded : job.name),
                const SizedBox(height: 6),
                const PrintProgressBar(),
              ],
            )
          : Text(loaded),
      // Capped so a long status at large text ellipsizes instead of
      // squeezing the title out (HRow's trailing is not flexible).
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 120),
        child: PrinterStatusPill(status: printer.status, showIcon: true),
      ),
      onTap: () => context.push(Routes.printingPrinterDetail_(id: printer.id)),
    );
  }
}

class _AnalyticsEntry {
  const _AnalyticsEntry({
    required this.id,
    required this.label,
    required this.child,
  });

  final String id;
  final String label;
  final Widget child;
}

class _AnalyticsLayout extends StatelessWidget {
  const _AnalyticsLayout({required this.entries, required this.gap});

  final List<_AnalyticsEntry> entries;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useTwoColumns = constraints.maxWidth >= 1040;
        final columnWidth = useTwoColumns
            ? (constraints.maxWidth - gap) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: gap,
          children: [
            for (final entry in entries)
              SizedBox(
                width: !useTwoColumns || entry.id == 'stat_cards'
                    ? constraints.maxWidth
                    : columnWidth,
                child: _AnalyticsSection(entry: entry),
              ),
          ],
        );
      },
    );
  }
}

class _AnalyticsSection extends StatelessWidget {
  const _AnalyticsSection({required this.entry});

  final _AnalyticsEntry entry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: entry.label),
        // Stat cards are their own glass tiles; charts sit in one card.
        if (entry.id == 'stat_cards')
          entry.child
        else
          GlassCard(child: entry.child),
      ],
    );
  }
}

class _BulkActionTile extends StatelessWidget {
  const _BulkActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.foregroundColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final color = foregroundColor ?? Theme.of(context).colorScheme.onSurface;

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      onTap: onTap,
    );
  }
}
