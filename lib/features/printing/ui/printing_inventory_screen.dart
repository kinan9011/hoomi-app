import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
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
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';

import 'widgets/printing_columns_sheet.dart';
import 'widgets/printing_filter_sheet.dart';
import 'widgets/printing_list_enums.dart';
import 'widgets/printing_sort_sheet.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_table_view.dart';

class PrintingInventoryScreen extends ConsumerStatefulWidget {
  const PrintingInventoryScreen({super.key});

  @override
  ConsumerState<PrintingInventoryScreen> createState() =>
      _PrintingInventoryScreenState();
}

class _PrintingInventoryScreenState
    extends ConsumerState<PrintingInventoryScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  PrintingViewMode _viewMode = PrintingViewMode.grid;
  PrintingSortKey _sortKey = PrintingSortKey.name;
  bool _sortAsc = true;
  PrintingFilterType _typeFilter = PrintingFilterType.all;
  PrintingStockFilter _stockFilter = PrintingStockFilter.all;

  Set<PrintingTableColumn> _visibleColumns = {
    PrintingTableColumn.name,
    PrintingTableColumn.material,
    PrintingTableColumn.weight,
    PrintingTableColumn.notes,
  };

  bool _archiveExpanded = false;
  final Set<String> _selectedIds = <String>{};
  bool _selecting = false;
  bool _bulkBusy = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    _loadUiPrefs();
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keyPrintingViewMode);
    final colsStr = await prefs.getString(Env.keyPrintingVisibleColumns);
    if (!mounted) return;
    setState(() {
      if (mode != null) {
        _viewMode = PrintingViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => PrintingViewMode.grid,
        );
      }
      if (colsStr != null && colsStr.isNotEmpty) {
        _visibleColumns = colsStr
            .split(',')
            .map(
              (s) => PrintingTableColumn.values.firstWhere(
                (e) => e.name == s,
                orElse: () => PrintingTableColumn.name,
              ),
            )
            .toSet();
      }
    });
  }

  Future<void> _showColumnsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (columns) {
          setState(() {
            _visibleColumns = columns;
          });
          ref
              .read(serverPreferencesStoreProvider)
              .setString(
                Env.keyPrintingVisibleColumns,
                columns.map((c) => c.name).join(','),
              );
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(printingSpoolsControllerProvider.notifier).setSearchQuery(value);
  }

  void _clearFilters() {
    setState(() {
      _typeFilter = PrintingFilterType.all;
      _stockFilter = PrintingStockFilter.all;
      _searchController.clear();
      _searchFocusNode.unfocus();
    });
    final notifier = ref.read(printingSpoolsControllerProvider.notifier);
    notifier
      ..setSearchQuery('')
      ..setTypeFilter(null);
  }

  bool get _anyFilterActive =>
      _typeFilter != PrintingFilterType.all ||
      _stockFilter != PrintingStockFilter.all ||
      _searchController.text.isNotEmpty;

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
        description: l10n.printingBulkDeleteDescription(count),
        destructiveLabel: l10n.printingBulkDeleteAction(count),
        keepLabel: l10n.printingBulkDeleteCancel,
        onConfirm: () async {
          Navigator.of(sheetCtx).pop();
          await _runBulkAction('delete', ids);
        },
      ),
    );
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
      final message = switch (action) {
        'delete' =>
          affected >= ids.length
              ? l10n.printingBulkDeleteSnackbarAll(affected)
              : l10n.printingBulkDeleteSnackbarPartial(affected, ids.length),
        'archive' =>
          affected >= ids.length
              ? l10n.printingInventoryArchiveSnackbarAll(affected)
              : l10n.printingInventoryArchiveSnackbarPartial(
                  affected,
                  ids.length,
                ),
        'unarchive' =>
          affected >= ids.length
              ? l10n.printingInventoryUnarchiveSnackbarAll(affected)
              : l10n.printingInventoryUnarchiveSnackbarPartial(
                  affected,
                  ids.length,
                ),
        _ => l10n.printingSpoolSaveErrorSnackbar,
      };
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

  void _toggleArchivedSection() {
    setState(() => _archiveExpanded = !_archiveExpanded);
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingFilterSheet(
        initialType: _typeFilter,
        initialStock: _stockFilter,
        onApply: (type, stock) {
          setState(() {
            _typeFilter = type;
            _stockFilter = stock;
          });
          final typeStr = switch (type) {
            PrintingFilterType.all => null,
            PrintingFilterType.spools => 'filament',
            PrintingFilterType.bottles => 'bottle',
          };
          ref
              .read(printingSpoolsControllerProvider.notifier)
              .setTypeFilter(typeStr);
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final picked =
        await showModalBottomSheet<({PrintingSortKey key, bool asc})>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          builder: (_) =>
              PrintingSortSheet(currentKey: _sortKey, currentAsc: _sortAsc),
        );
    if (picked != null) {
      setState(() {
        _sortKey = picked.key;
        _sortAsc = picked.asc;
      });
    }
  }

  /// Visible spools after type chip + low-stock chip + search.
  List<SpoolOut> _filterActive(List<SpoolOut> source) {
    Iterable<SpoolOut> rows = source.where((s) => !s.archived);
    if (_typeFilter == PrintingFilterType.spools) {
      rows = rows.where((s) => (s.filament?.type ?? 'filament') == 'filament');
    } else if (_typeFilter == PrintingFilterType.bottles) {
      rows = rows.where((s) => (s.filament?.type ?? '') == 'bottle');
    }
    if (_stockFilter == PrintingStockFilter.low) {
      rows = rows.where(
        (s) => s.weightTotal > 0 && s.weightRemaining / s.weightTotal < 0.10,
      );
    }
    return _sortForInventory(rows.toList(growable: false));
  }

  /// Archived rows only — gated on [_archiveExpanded].
  List<SpoolOut> _filterArchived(List<SpoolOut> source) {
    final rows = source.where((s) => s.archived).toList(growable: false);
    return _sortForInventory(rows);
  }

  /// Sorts items based on the active SortKey and direction.
  List<SpoolOut> _sortForInventory(List<SpoolOut> rows) {
    final sorted = [...rows];
    int cmp(SpoolOut a, SpoolOut b) {
      final dir = _sortAsc ? 1 : -1;
      switch (_sortKey) {
        case PrintingSortKey.name:
          return (a.filament?.name ?? '').toLowerCase().compareTo(
                (b.filament?.name ?? '').toLowerCase(),
              ) *
              dir;
        case PrintingSortKey.weight:
          return a.weightRemaining.compareTo(b.weightRemaining) * dir;
        case PrintingSortKey.material:
          return (a.filament?.material ?? '').compareTo(
                b.filament?.material ?? '',
              ) *
              dir;
      }
    }

    sorted.sort(cmp);
    return sorted;
  }

  Widget _buildControlsRow(
    BuildContext context,
    AppLocalizations l10n,
    double hPad,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad),
      child: _ViewToggle(
        viewMode: _viewMode,
        onChanged: (v) {
          setState(() => _viewMode = v);
          ref
              .read(serverPreferencesStoreProvider)
              .setString(Env.keyPrintingViewMode, v.name);
        },
      ),
    );
  }

  Widget _buildSpoolsSliver(List<SpoolOut> spools, double contentWidth) {
    if (_viewMode == PrintingViewMode.table) {
      return SliverToBoxAdapter(
        child: PrintingTableView(
          spools: spools,
          selectedIds: _selectedIds,
          selecting: _selecting,
          visibleColumns: _visibleColumns,
          onTap: (id) => context.push(Routes.printingSpoolDetail_(id: id)),
          onToggleSelected: _toggleSelected,
          onLongPress: (id) {
            if (_selecting) {
              _toggleSelected(id);
            } else {
              _enterSelection(id);
            }
          },
        ),
      );
    }

    if (_viewMode == PrintingViewMode.list) {
      return SliverList.separated(
        itemCount: spools.length,
        separatorBuilder: (context, index) =>
            const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, index) => _card(spools[index]),
      );
    }

    // Grid: rows of equal-width cards. Unlike a fixed-extent SliverGrid,
    // each row sizes to its content, so archived chips and large text
    // scales never overflow the card.
    const maxCardWidth = 450.0;
    final columns =
        ((contentWidth + HoomiSpacing.sm) / (maxCardWidth + HoomiSpacing.sm))
            .ceil()
            .clamp(1, 6);
    final rowCount = (spools.length / columns).ceil();
    return SliverList.separated(
      itemCount: rowCount,
      separatorBuilder: (context, index) =>
          const SizedBox(height: HoomiSpacing.sm),
      itemBuilder: (context, row) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var col = 0; col < columns; col++) ...[
            if (col > 0) const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: row * columns + col < spools.length
                  ? _card(spools[row * columns + col])
                  : const SizedBox.shrink(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _card(SpoolOut s) {
    return PrintingSpoolCard(
      spool: s,
      selected: _selectedIds.contains(s.id),
      selectionMode: _selecting,
      onTap: _selecting
          ? () => _toggleSelected(s.id)
          : () => context.push(Routes.printingSpoolDetail_(id: s.id)),
      onLongPress: () {
        if (_selecting) {
          _toggleSelected(s.id);
        } else {
          _enterSelection(s.id);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSpoolsControllerProvider);
    final notifier = ref.read(printingSpoolsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == PrintingSpoolsStatus.loading &&
        state.allSpools.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingInventoryTitle)),
        body: SafeArea(
          child: LoadingView(
            message: l10n.printingLoadingSpools,
            semanticsLabel: l10n.printingLoadingSpools,
          ),
        ),
      );
    }

    if (state.status == PrintingSpoolsStatus.failure &&
        state.allSpools.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingInventoryTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingErrorState,
            retryLabel: l10n.retry,
            onRetry: notifier.load,
          ),
        ),
      );
    }

    final visibleActive = _filterActive(state.filteredSpools);
    final visibleArchived = _archiveExpanded
        ? _filterArchived(state.filteredSpools)
        : const <SpoolOut>[];
    final showEmpty =
        state.filteredSpools.where((s) => !s.archived).isEmpty &&
        state.searchQuery.isEmpty &&
        state.typeFilter == null &&
        _stockFilter == PrintingStockFilter.all;

    final activeFilterCount = [
      _typeFilter != PrintingFilterType.all,
      _stockFilter != PrintingStockFilter.all,
    ].where((v) => v).length;

    return PopScope(
      // Back while selecting only leaves selection mode.
      canPop: !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_bulkBusy) _exitSelection();
      },
      child: Scaffold(
        floatingActionButton: _selecting
            ? null
            : FloatingActionButton(
                heroTag: null,
                tooltip: l10n.printingAddSpoolTooltip,
                onPressed: () => context.push(Routes.printingCreate_),
                child: const Icon(Icons.add),
              ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: notifier.refresh,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final breakpoint = constraints.breakpoint;
                final hPad = switch (breakpoint) {
                  LayoutBreakpoint.compact => HoomiSpacing.md,
                  LayoutBreakpoint.medium => HoomiSpacing.lg,
                  LayoutBreakpoint.expanded => HoomiSpacing.xl,
                };
                final totalAll = state.allSpools.length;
                final totalActive = state.allSpools
                    .where((s) => !s.archived)
                    .length;
                final totalArchived = totalAll - totalActive;
                final contentWidth = constraints.maxWidth - hPad * 2;

                return CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      floating: true,
                      pinned: true,
                      // Opaque: the theme app bar is transparent and list rows scroll
                      // under this pinned bar.
                      backgroundColor: Theme.of(
                        context,
                      ).scaffoldBackgroundColor,
                      titleSpacing: HoomiSpacing.md,
                      // While selecting, the bar shows the count instead of
                      // squeezing the search field next to the bulk actions.
                      leading: _selecting
                          ? IconButton(
                              tooltip: l10n.printingBulkDeleteCancel,
                              icon: const Icon(Icons.close),
                              onPressed: _bulkBusy ? null : _exitSelection,
                            )
                          : null,
                      bottom: _bulkBusy
                          ? const PreferredSize(
                              preferredSize: Size.fromHeight(3),
                              child: LinearProgressIndicator(minHeight: 3),
                            )
                          : null,
                      title: _selecting
                          ? Text(
                              l10n.printingSelectedCount(_selectedIds.length),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )
                          : Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    focusNode: _searchFocusNode,
                                    onChanged: (value) {
                                      setState(() {});
                                      _onSearchChanged(value);
                                    },
                                    decoration: InputDecoration(
                                      hintText:
                                          l10n.printingInventorySearchHint,
                                      prefixIcon: const Icon(Icons.search),
                                      suffixIcon:
                                          _searchFocusNode.hasFocus ||
                                              _searchController.text.isNotEmpty
                                          ? IconButton(
                                              tooltip: l10n
                                                  .printingCatalogSearchClear,
                                              icon: const Icon(Icons.clear),
                                              onPressed: () {
                                                if (_searchController
                                                    .text
                                                    .isNotEmpty) {
                                                  _searchController.clear();
                                                  _onSearchChanged('');
                                                } else {
                                                  _searchFocusNode.unfocus();
                                                }
                                                setState(() {});
                                              },
                                            )
                                          : null,
                                      filled: true,
                                      fillColor: colors.surfaceAlt,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          HoomiSpacing.radiusMd,
                                        ),
                                        borderSide: BorderSide.none,
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: HoomiSpacing.md,
                                            vertical: HoomiSpacing.sm,
                                          ),
                                    ),
                                  ),
                                ),
                                AnimatedSize(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOutCubic,
                                  child: _searchFocusNode.hasFocus
                                      ? const SizedBox(width: 0)
                                      : SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  IconButton(
                                                    icon: const Icon(
                                                      Icons.tune_outlined,
                                                    ),
                                                    tooltip: l10n.filter,
                                                    onPressed: () =>
                                                        _showFilterSheet(
                                                          context,
                                                        ),
                                                  ),
                                                  if (activeFilterCount > 0)
                                                    PositionedDirectional(
                                                      top: 8,
                                                      end: 8,
                                                      child: Container(
                                                        width: 16,
                                                        height: 16,
                                                        decoration:
                                                            BoxDecoration(
                                                              color:
                                                                  colors.accent,
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                        child: Center(
                                                          child: Text(
                                                            '$activeFilterCount',
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: colors
                                                                  .accentInk,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                  Icons.swap_vert,
                                                ),
                                                tooltip: l10n.sort,
                                                onPressed: _showSortSheet,
                                              ),
                                            ],
                                          ),
                                        ),
                                ),
                              ],
                            ),
                      actions: _selecting
                          ? [
                              IconButton(
                                key: const ValueKey('inventoryBulkDeleteBtn'),
                                tooltip: l10n.printingBulkDeleteAction(
                                  _selectedIds.length,
                                ),
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: colors.danger,
                                ),
                                onPressed: (_bulkBusy || _selectedIds.isEmpty)
                                    ? null
                                    : _confirmBulkDelete,
                              ),
                            ]
                          : [
                              if (_anyFilterActive)
                                IconButton(
                                  tooltip: l10n.printingInventoryClearFilters,
                                  icon: const Icon(
                                    Icons.filter_alt_off_outlined,
                                  ),
                                  onPressed: _clearFilters,
                                ),
                              if (_viewMode == PrintingViewMode.table)
                                IconButton(
                                  tooltip: AppLocalizations.of(
                                    context,
                                  )!.columns,
                                  icon: const Icon(
                                    Icons.view_column_outlined,
                                    size: 18,
                                  ),
                                  onPressed: _showColumnsSheet,
                                ),
                            ],
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                        child: _buildControlsRow(context, l10n, hPad),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        hPad,
                        HoomiSpacing.sm,
                        hPad,
                        HoomiSpacing.xl,
                      ),
                      sliver: showEmpty
                          ? SliverFillRemaining(
                              hasScrollBody: false,
                              child: EmptyStateView(
                                icon: Icons.inventory_2_outlined,
                                title: l10n.printingEmptyHeading,
                                subtitle: l10n.printingEmptyBody,
                                action: FilledButton(
                                  onPressed: () =>
                                      context.push(Routes.printingCreate_),
                                  child: Text(l10n.printingEmptyCta),
                                ),
                              ),
                            )
                          : SliverMainAxisGroup(
                              slivers: [
                                SliverToBoxAdapter(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (_anyFilterActive)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: HoomiSpacing.sm,
                                          ),
                                          child: Text(
                                            l10n.printingInventoryCountOf(
                                              visibleActive.length,
                                              totalActive,
                                            ),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                  color: colors.inkMuted,
                                                ),
                                          ),
                                        ),
                                      SectionHeader(
                                        label: l10n.printingActiveSpoolsSection,
                                      ),
                                      if (visibleActive.isEmpty)
                                        _InlineNote(
                                          text: l10n
                                              .printingInventoryEmptyFiltered,
                                          colors: colors,
                                        ),
                                      const SizedBox(height: HoomiSpacing.sm),
                                    ],
                                  ),
                                ),
                                if (visibleActive.isNotEmpty)
                                  _buildSpoolsSliver(
                                    visibleActive,
                                    contentWidth,
                                  ),
                                SliverToBoxAdapter(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: HoomiSpacing.lg),
                                      _ArchivedHeader(
                                        count: totalArchived,
                                        expanded: _archiveExpanded,
                                        colors: colors,
                                        l10n: l10n,
                                        onTap: _toggleArchivedSection,
                                      ),
                                      if (_archiveExpanded &&
                                          visibleArchived.isEmpty)
                                        _InlineNote(
                                          text: l10n
                                              .printingInventoryArchivedEmpty,
                                          colors: colors,
                                        ),
                                      if (_archiveExpanded &&
                                          visibleArchived.isNotEmpty)
                                        const SizedBox(height: HoomiSpacing.sm),
                                    ],
                                  ),
                                ),
                                if (_archiveExpanded &&
                                    visibleArchived.isNotEmpty)
                                  _buildSpoolsSliver(
                                    visibleArchived,
                                    contentWidth,
                                  ),
                              ],
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.viewMode, required this.onChanged});

  final PrintingViewMode viewMode;
  final ValueChanged<PrintingViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SegmentedButton<PrintingViewMode>(
      segments: [
        ButtonSegment(
          value: PrintingViewMode.list,
          icon: const Icon(Icons.format_list_bulleted),
          tooltip: l10n.printingCatalogViewList,
        ),
        ButtonSegment(
          value: PrintingViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          tooltip: l10n.printingCatalogViewGrid,
        ),
        ButtonSegment(
          value: PrintingViewMode.table,
          icon: const Icon(Icons.table_chart_outlined),
          tooltip: l10n.printingCatalogViewTable,
        ),
      ],
      selected: {viewMode},
      onSelectionChanged: (s) => onChanged(s.first),
      showSelectedIcon: false,
      expandedInsets: EdgeInsets.zero,
      style: const ButtonStyle(visualDensity: VisualDensity.compact),
    );
  }
}

class _ArchivedHeader extends StatelessWidget {
  const _ArchivedHeader({
    required this.count,
    required this.expanded,
    required this.colors,
    required this.l10n,
    required this.onTap,
  });

  final int count;
  final bool expanded;
  final HoomiColors colors;
  final AppLocalizations l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: HoomiSpacing.sm,
          horizontal: HoomiSpacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                l10n.printingInventoryArchivedSection(count),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ),
            AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: Icon(Icons.keyboard_arrow_down, color: colors.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineNote extends StatelessWidget {
  const _InlineNote({required this.text, required this.colors});

  final String text;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: colors.inkMuted,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
