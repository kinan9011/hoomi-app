import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_analytics_controller.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../data/printing_spool_event_listener.dart';
import '../data/printing_spools_controller.dart';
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
  static const double _maxContentWidth = 1440;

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
                  l10n.locationItemCountLabel(count),
                  style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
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
        'archive' || 'unarchive' =>
        await notifier.bulkUpdateSpools(action, ids),
        _ => 0,
      };

      if (!mounted) return;

      _exitSelection();
      final pastTense = _pastTense(action, l10n);
      final message = affected >= ids.length
          ? l10n.printingBulkActionResultAll(pastTense, affected)
          : l10n.printingBulkActionResult(
        pastTense,
        affected,
        ids.length,
      );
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

  void _handleLeadingAction() {
    if (_selecting) {
      _exitSelection();
      return;
    }

    context.go(Routes.dashboard_);
  }

  List<_DashboardAction> _dashboardActions(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    final colorScheme = Theme.of(context).colorScheme;

    return <_DashboardAction>[
      _DashboardAction(
        icon: Icons.qr_code_scanner_rounded,
        label: l10n.printingScanSpoolFabTooltip,
        color: colorScheme.primary,
        onTap: () => context.push(Routes.printingScanPrinting_),
      ),
      _DashboardAction(
        icon: Icons.category_outlined,
        label: l10n.printingMaterialsTitle,
        color: colorScheme.tertiary,
        onTap: () => context.push(Routes.printingMaterials_),
      ),
      _DashboardAction(
        icon: Icons.print_outlined,
        label: l10n.printingPrintersTitle,
        color: colorScheme.secondary,
        onTap: () => context.push(Routes.printingPrinters_),
      ),
      _DashboardAction(
        icon: Icons.location_on_outlined,
        label: l10n.printingLocationsTitle,
        color: colorScheme.primary,
        onTap: () => context.push(Routes.printingLocations_),
      ),
      _DashboardAction(
        icon: Icons.inventory_2_outlined,
        label: l10n.printingInventoryTitle,
        color: colorScheme.tertiary,
        onTap: () => context.push(Routes.printingInventory_),
      ),
      _DashboardAction(
        icon: Icons.factory_outlined,
        label: l10n.printingManufacturersTitle,
        color: colorScheme.secondary,
        onTap: () => context.push(Routes.printingManufacturers_),
      ),
      _DashboardAction(
        icon: Icons.settings_outlined,
        label: l10n.printingSettingsTitle,
        color: colorScheme.primary,
        onTap: () => context.push(Routes.printingSettings_),
      ),
      _DashboardAction(
        icon: Icons.download_outlined,
        label: l10n.printingCatalogTitle,
        color: colorScheme.tertiary,
        onTap: () => context.push(Routes.printingCatalog_),
      ),
    ];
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

    final lowStockSpools =
        spoolsState.lowStockSpools ??
            spoolsState.allSpools
                .where(
                  (spool) =>
              spool.weightTotal > 0 &&
                  spool.weightRemaining / spool.weightTotal < 0.10,
            )
                .toList(growable: false);

    final analyticsEntries = _buildConfigGatedEntries(
      l10n: l10n,
      configState: configState,
      analyticsState: analyticsState,
    );

    final hasPartialFailure =
        spoolsState.status == PrintingSpoolsStatus.failure ||
            analyticsState.status == PrintingAnalyticsStatus.failure;

    Widget buildLowStockGrid() {
      return LayoutBuilder(
        builder: (context, constraints) {
          final columns = switch (constraints.maxWidth) {
            < 680 => 1,
            < 1080 => 2,
            _ => 3,
          };
          final itemWidth =
              (constraints.maxWidth - HoomiSpacing.sm * (columns - 1)) /
                  columns;

          return Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final spool in lowStockSpools)
                SizedBox(
                  width: itemWidth,
                  child: PrintingLowStockRow(spool: spool),
                ),
            ],
          );
        },
      );
    }

    Widget buildSpoolRows({
      required int columns,
      required double horizontalPadding,
    }) {
      final spools = spoolsState.allSpools;
      final rowCount = (spools.length / columns).ceil();

      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, rowIndex) {
              final firstIndex = rowIndex * columns;

              return Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var column = 0; column < columns; column++) ...[
                      if (column > 0)
                        const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: firstIndex + column < spools.length
                            ? RepaintBoundary(
                          key: ValueKey<String>(
                            'printing-spool-${spools[firstIndex + column].id}',
                          ),
                          child: PrintingSpoolCard(
                            spool: spools[firstIndex + column],
                            selected: _selectedIds.contains(
                              spools[firstIndex + column].id,
                            ),
                            selectionMode: _selecting,
                            onTap: _selecting
                                ? () => _toggleSelected(
                              spools[firstIndex + column].id,
                            )
                                : () => context.push(
                              Routes.printingSpoolDetail_(
                                id: spools[firstIndex + column].id,
                              ),
                            ),
                            onLongPress: () {
                              final id = spools[firstIndex + column].id;
                              if (_selecting) {
                                _toggleSelected(id);
                              } else {
                                _enterSelection(id);
                              }
                            },
                          ),
                        )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              );
            },
            childCount: rowCount,
            addAutomaticKeepAlives: false,
            addRepaintBoundaries: true,
            addSemanticIndexes: true,
          ),
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        if (!_selecting) return true;
        _exitSelection();
        return false;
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
            floatingActionButton: _selecting
                ? null
                : FloatingActionButton.extended(
              heroTag: null,
              tooltip: l10n.printingAddSpoolTooltip,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.printingAddSpoolTooltip),
              onPressed: () => context.push(Routes.printingCreate_),
            ),
            body: SafeArea(
              // bottom: false,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final breakpoint = constraints.breakpoint;
                  final layout = _DashboardLayout.from(
                    viewportWidth: constraints.maxWidth,
                    breakpoint: breakpoint,
                    maxContentWidth: _maxContentWidth,
                  );

                  return RefreshIndicator(
                    semanticsLabel: l10n.dashboardRefreshing,
                    onRefresh: _refreshAll,
                    child: CustomScrollView(
                      keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        // _buildAppBar(
                        //   context: context,
                        //   breakpoint: breakpoint,
                        //   l10n: l10n,
                        // ),
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            layout.sidePadding,
                            HoomiSpacing.lg,
                            layout.sidePadding,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: _DashboardOverviewCard(
                              title: l10n.printingDashboardTitle,
                              description:
                              l10n.printingDashboardOverviewDescription,
                              inventoryLabel: l10n.printingInventoryTitle,
                              inventoryCount: spoolsState.allSpools.length,
                              lowStockLabel: l10n.printingLowStockSection,
                              lowStockCount: lowStockSpools.length,
                              addLabel: l10n.printingAddSpoolTooltip,
                              scanLabel: l10n.printingScanSpoolFabTooltip,
                              onAdd: () =>
                                  context.push(Routes.printingCreate_),
                              onScan: () =>
                                  context.push(Routes.printingScanPrinting_),
                              createBatch: l10n.printingBatchCreateTooltip,
                              showBatchSheet: _showBatchSheet,
                            ),
                          ),
                        ),
                        if (hasPartialFailure)
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              layout.sidePadding,
                              HoomiSpacing.md,
                              layout.sidePadding,
                              0,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: _InlineErrorBanner(
                                message: l10n.printingPartialErrorMessage,
                                retryLabel: l10n.retry,
                                onRetry: _refreshAll,
                              ),
                            ),
                          ),
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            layout.sidePadding,
                            HoomiSpacing.xl,
                            layout.sidePadding,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: SectionHeader(
                              label: l10n.printingQuickActionsSection,
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: EdgeInsets.symmetric(
                            horizontal: layout.sidePadding,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: _QuickActionsGrid(
                              actions: _dashboardActions(context, l10n),
                            ),
                          ),
                        ),
                        if (analyticsEntries.isNotEmpty)
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              layout.sidePadding,
                              HoomiSpacing.xl,
                              layout.sidePadding,
                              0,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: _AnalyticsLayout(
                                entries: analyticsEntries,
                                gap: density.gap,
                              ),
                            ),
                          ),
                        if (lowStockSpools.isNotEmpty) ...[
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              layout.sidePadding,
                              HoomiSpacing.xl,
                              layout.sidePadding,
                              0,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: SectionHeader(
                                label: l10n.printingLowStockSection,
                              ),
                            ),
                          ),
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: layout.sidePadding,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: buildLowStockGrid(),
                            ),
                          ),
                        ],
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            layout.sidePadding,
                            HoomiSpacing.xl,
                            layout.sidePadding,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: SectionHeader(
                              label: l10n.printingActiveSpoolsSection,
                              actionLabel: l10n.printingSeeAll,
                              onAction: () =>
                                  context.push(Routes.printingInventory_),
                            ),
                          ),
                        ),
                        if (spoolsState.allSpools.isEmpty)
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: layout.sidePadding,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: _SurfacePanel(
                                child: EmptyStateView(
                                  icon: Icons.print_outlined,
                                  title: l10n.printingEmptyHeading,
                                  subtitle: l10n.printingEmptyBody,
                                  action: FilledButton.icon(
                                    onPressed: () =>
                                        context.push(Routes.printingCreate_),
                                    icon: const Icon(Icons.add_rounded),
                                    label: Text(l10n.printingEmptyCta),
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          buildSpoolRows(
                            columns: layout.spoolColumns,
                            horizontalPadding: layout.sidePadding,
                          ),
                        const SliverToBoxAdapter(
                          child: SizedBox(height: HoomiSpacing.xl2),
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => context.go(Routes.dashboard_),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.printingDashboardTitle),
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

  // SliverAppBar _buildAppBar({
  //   required BuildContext context,
  //   required LayoutBreakpoint breakpoint,
  //   required AppLocalizations l10n,
  // }) {
  //   final colorScheme = Theme.of(context).colorScheme;
  //   final compact = breakpoint == LayoutBreakpoint.compact;
  //
  //   return SliverAppBar(
  //     pinned: true,
  //     surfaceTintColor: colorScheme.surfaceTint,
  //     backgroundColor: colorScheme.surface,
  //     leading: IconButton(
  //       tooltip: _selecting
  //           ? l10n.printingBulkDeleteCancel
  //           : MaterialLocalizations.of(context).backButtonTooltip,
  //       onPressed: _bulkBusy ? null : _handleLeadingAction,
  //       icon: Icon(
  //         _selecting ? Icons.close_rounded : Icons.arrow_back_rounded,
  //       ),
  //     ),
  //     title: Semantics(
  //       label: _selecting
  //           ? l10n.printingSelectionModeSemantics(_selectedIds.length)
  //           : l10n.printingDashboardTitle,
  //       child: Text(
  //         _selecting
  //             ? l10n.printingBulkActionsCount(_selectedIds.length)
  //             : l10n.printingDashboardTitle,
  //         maxLines: 1,
  //         overflow: TextOverflow.ellipsis,
  //         style: const TextStyle(fontWeight: FontWeight.w700),
  //       ),
  //     ),
  //     bottom: _bulkBusy
  //         ? const PreferredSize(
  //       preferredSize: Size.fromHeight(3),
  //       child: LinearProgressIndicator(minHeight: 3),
  //     )
  //         : null,
  //     actions: _selecting
  //         ? [
  //       IconButton(
  //         key: const ValueKey('bulkActionsBtn'),
  //         tooltip: l10n.dashboardMoreActions,
  //         onPressed: _selectedIds.isEmpty || _bulkBusy
  //             ? null
  //             : _showBulkActionsSheet,
  //         icon: const Icon(Icons.more_vert_rounded),
  //       ),
  //       const SizedBox(width: (HoomiSpacing.sm / 2)),
  //     ]
  //         : [
  //       IconButton(
  //         tooltip: l10n.printingRefreshTooltip,
  //         onPressed: _refreshAll,
  //         icon: const Icon(Icons.refresh_rounded),
  //       ),
  //       if (!compact)
  //         IconButton(
  //           tooltip: l10n.printingBatchCreateTooltip,
  //           onPressed: _showBatchSheet,
  //           icon: const Icon(Icons.playlist_add_rounded),
  //         ),
  //       IconButton(
  //         tooltip: l10n.printingAddSpoolTooltip,
  //         onPressed: () => context.push(Routes.printingCreate_),
  //         icon: const Icon(Icons.add_rounded),
  //       ),
  //       PopupMenuButton<String>(
  //         tooltip: l10n.dashboardMoreActions,
  //         icon: const Icon(Icons.more_vert_rounded),
  //         onSelected: (value) {
  //           switch (value) {
  //             case 'batch':
  //               _showBatchSheet();
  //               break;
  //             case 'materials':
  //               context.push(Routes.printingMaterials_);
  //               break;
  //             case 'printers':
  //               context.push(Routes.printingPrinters_);
  //               break;
  //             case 'locations':
  //               context.push(Routes.printingLocations_);
  //               break;
  //             case 'settings':
  //               context.push(Routes.printingSettings_);
  //               break;
  //           }
  //         },
  //         itemBuilder: (context) => [
  //           if (compact)
  //             _popupItem(
  //               value: 'batch',
  //               icon: Icons.playlist_add_rounded,
  //               label: l10n.printingBatchCreateTooltip,
  //             ),
  //           _popupItem(
  //             value: 'materials',
  //             icon: Icons.category_outlined,
  //             label: l10n.printingMaterialsTooltip,
  //           ),
  //           _popupItem(
  //             value: 'printers',
  //             icon: Icons.print_outlined,
  //             label: l10n.printingPrintersTooltip,
  //           ),
  //           _popupItem(
  //             value: 'locations',
  //             icon: Icons.location_on_outlined,
  //             label: l10n.printingLocationsTitle,
  //           ),
  //           _popupItem(
  //             value: 'settings',
  //             icon: Icons.settings_outlined,
  //             label: l10n.printingSettingsTooltip,
  //           ),
  //         ],
  //       ),
  //       const SizedBox(width: (HoomiSpacing.sm / 2)),
  //     ],
  //   );
  // }

  PopupMenuItem<String> _popupItem({
    required String value,
    required IconData icon,
    required String label,
  }) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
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

      entries.add(
        _AnalyticsEntry(
          id: config.id,
          label: label,
          child: child,
        ),
      );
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
          PrintingAnalyticsStatus.loaded => state.summary != null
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
          data: state.time ??
              const TimeBreakdownResponse(byMaterial: [], byPrinter: []),
        );
      default:
        return null;
    }
  }
}

class _DashboardLayout {
  const _DashboardLayout({
    required this.sidePadding,
    required this.spoolColumns,
  });

  factory _DashboardLayout.from({
    required double viewportWidth,
    required LayoutBreakpoint breakpoint,
    required double maxContentWidth,
  }) {
    final basePadding = switch (breakpoint) {
      LayoutBreakpoint.compact => HoomiSpacing.md,
      LayoutBreakpoint.medium => HoomiSpacing.lg,
      LayoutBreakpoint.expanded => HoomiSpacing.xl,
    };
    final boundedWidth = math.min(viewportWidth, maxContentWidth);
    final centeredMargin = math.max(0, (viewportWidth - boundedWidth) / 2);
    final contentWidth = math.max(0, boundedWidth - (basePadding * 2));

    final columns = switch (contentWidth) {
      < 680 => 1,
      < 1080 => 2,
      _ => 3,
    };

    return _DashboardLayout(
      sidePadding: centeredMargin + basePadding,
      spoolColumns: columns,
    );
  }

  final double sidePadding;
  final int spoolColumns;
}

class _DashboardOverviewCard extends StatelessWidget {
  const _DashboardOverviewCard({
    required this.title,
    required this.description,
    required this.inventoryLabel,
    required this.inventoryCount,
    required this.createBatch,
    required this.lowStockLabel,
    required this.lowStockCount,
    required this.addLabel,
    required this.scanLabel,
    required this.onAdd,
    required this.onScan,
    required this.showBatchSheet,
  });

  final String title;
  final String description;
  final String inventoryLabel;
  final String createBatch;
  final int inventoryCount;
  final String lowStockLabel;
  final int lowStockCount;
  final String addLabel;
  final String scanLabel;
  final VoidCallback onAdd;
  final VoidCallback onScan;
  final VoidCallback showBatchSheet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontal = constraints.maxWidth >= 880;

            final metricsAndActions = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    _MetricPill(
                      icon: Icons.inventory_2_outlined,
                      label: inventoryLabel,
                      value: inventoryCount,
                    ),
                    _MetricPill(
                      icon: Icons.warning_amber_rounded,
                      label: lowStockLabel,
                      value: lowStockCount,
                      emphasized: lowStockCount > 0,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    FilledButton.icon(
                      onPressed: onAdd,
                      icon: const Icon(Icons.add_rounded),
                      label: Text(addLabel),
                    ),
                    OutlinedButton.icon(
                      onPressed: onScan,
                      icon: const Icon(Icons.qr_code_scanner_rounded),
                      label: Text(scanLabel),
                    ),
                    OutlinedButton.icon(
                      onPressed: showBatchSheet,
                      icon: const Icon(Icons.playlist_add_rounded),
                      label: Text(createBatch),
                    ),
                  ],
                ),
              ],
            );

            if (!horizontal) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: HoomiSpacing.xl),
                  metricsAndActions,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: HoomiSpacing.xl2),
                Expanded(flex: 2, child: metricsAndActions),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.icon,
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final IconData icon;
  final String label;
  final int value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final background = emphasized
        ? colorScheme.errorContainer
        : colorScheme.surfaceContainerHighest;
    final foreground = emphasized
        ? colorScheme.onErrorContainer
        : colorScheme.onSurfaceVariant;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 280),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: foreground),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                '$value',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: (HoomiSpacing.sm / 2)),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Row(
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: colorScheme.onErrorContainer,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onErrorContainer,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              TextButton(
                onPressed: onRetry,
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.onErrorContainer,
                ),
                child: Text(retryLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardAction {
  const _DashboardAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({required this.actions});

  final List<_DashboardAction> actions;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const minimumTileWidth = 148.0;
        final columns = math.max(
          2,
          math.min(
            5,
            ((constraints.maxWidth + HoomiSpacing.sm) /
                (minimumTileWidth + HoomiSpacing.sm))
                .floor(),
          ),
        );
        final tileWidth =
            (constraints.maxWidth - HoomiSpacing.sm * (columns - 1)) /
                columns;

        return Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            for (final action in actions)
              SizedBox(
                width: tileWidth,
                child: _QuickActionTile(action: action),
              ),
          ],
        );
      },
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({required this.action});

  final _DashboardAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: action.label,
      child: Material(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: action.onTap,
          borderRadius: BorderRadius.circular(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 112),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: action.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      child: Icon(action.icon, color: action.color),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    action.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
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
  const _AnalyticsLayout({
    required this.entries,
    required this.gap,
  });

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
          runSpacing: gap,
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
        SectionHeader(label: entry.label),
        entry.child,
      ],
    );
  }
}

class _SurfacePanel extends StatelessWidget {
  const _SurfacePanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: child,
      ),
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
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      onTap: onTap,
    );
  }
}