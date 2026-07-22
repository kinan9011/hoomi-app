import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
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
            .map((s) => PrintingTableColumn.values.firstWhere(
                  (e) => e.name == s,
                  orElse: () => PrintingTableColumn.name,
                ))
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
    final picked = await showModalBottomSheet<({PrintingSortKey key, bool asc})>(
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
          return (a.filament?.name ?? '').compareTo(b.filament?.name ?? '') *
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
      child: Row(
        children: [
          _ViewToggle(
            viewMode: _viewMode,
            onChanged: (v) {
              setState(() => _viewMode = v);
              ref
                  .read(serverPreferencesStoreProvider)
                  .setString(Env.keyPrintingViewMode, v.name);
            },
          ),
          if (_viewMode == PrintingViewMode.table) ...[
            const SizedBox(width: HoomiSpacing.sm),
            ActionChip(
              label: Text(AppLocalizations.of(context)!.columns),
              avatar: const Icon(Icons.view_column_outlined, size: 18),
              onPressed: _showColumnsSheet,
            ),
          ],
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildSpoolsSliver(List<SpoolOut> spools, double hPad) {
    if (_viewMode == PrintingViewMode.table) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad),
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
        ),
      );
    }

    if (_viewMode == PrintingViewMode.list) {
      return SliverPadding(
        padding: const EdgeInsets.only(top: 0),
        sliver: SliverList.separated(
          itemCount: spools.length,
          separatorBuilder: (context, index) => const SizedBox(height: HoomiSpacing.sm),
          itemBuilder: (context, index) {
            final s = spools[index];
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
          },
        ),
      );
    }

    // Grid
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 450,
        mainAxisExtent: 120,
        mainAxisSpacing: HoomiSpacing.sm,
        crossAxisSpacing: HoomiSpacing.sm,
      ),
      delegate: SliverChildBuilderDelegate((context, index) {
        final s = spools[index];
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
      }, childCount: spools.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSpoolsControllerProvider);
    final notifier = ref.read(printingSpoolsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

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

    return Scaffold(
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
              final lowStockCount =
                  (state.lowStockSpools ??
                          state.allSpools
                              .where(
                                (s) =>
                                    s.weightTotal > 0 &&
                                    s.weightRemaining / s.weightTotal < 0.10,
                              )
                              .toList(growable: false))
                      .length;
              final remainingG = state.allSpools.fold<double>(
                0,
                (acc, s) => acc + s.weightRemaining,
              );

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.bgRaised,
                    title: Text(
                      l10n.printingInventoryTitle,
                      style: TextStyle(
                        fontSize: 24,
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
                                    : () => _confirmBulkDelete(),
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
                            if (_anyFilterActive)
                              IconButton(
                                tooltip: l10n.printingInventoryClearFilters,
                                icon: const Icon(Icons.filter_alt_off_outlined),
                                onPressed: _clearFilters,
                              ),
                          ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        hPad,
                        HoomiSpacing.sm,
                        hPad,
                        HoomiSpacing.sm,
                      ),
                      child: _InventoryStatsStrip(
                        total: totalAll,
                        active: totalActive,
                        low: lowStockCount,
                        remainingG: remainingG,
                        density: density,
                        colors: colors,
                        l10n: l10n,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 0),
                      child: Row(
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
                                hintText: l10n.printingInventorySearchHint,
                                prefixIcon: const Icon(Icons.search),
                                suffixIcon: _searchFocusNode.hasFocus ||
                                        _searchController.text.isNotEmpty
                                    ? IconButton(
                                        tooltip: l10n.printingCatalogSearchClear,
                                        icon: const Icon(Icons.clear),
                                        onPressed: () {
                                          if (_searchController.text.isNotEmpty) {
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
                                contentPadding: const EdgeInsets.symmetric(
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
                                    physics: const NeverScrollableScrollPhysics(),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.tune_outlined),
                                              tooltip: l10n.foodFilterItemsTooltip,
                                              onPressed: () =>
                                                  _showFilterSheet(context),
                                            ),
                                            if (activeFilterCount > 0)
                                              Positioned(
                                                top: 8,
                                                right: 8,
                                                child: Container(
                                                  width: 16,
                                                  height: 16,
                                                  decoration: BoxDecoration(
                                                    color: colors.accent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      '$activeFilterCount',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w700,
                                                        color: colors.accentInk,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.swap_vert),
                                          tooltip: l10n.foodSortBy,
                                          onPressed: _showSortSheet,
                                        ),
                                      ],
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        text:
                                            l10n.printingInventoryEmptyFiltered,
                                        colors: colors,
                                      ),
                                    const SizedBox(height: HoomiSpacing.sm),
                                  ],
                                ),
                              ),
                              if (visibleActive.isNotEmpty)
                                _buildSpoolsSliver(visibleActive, hPad),
                              SliverToBoxAdapter(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        text:
                                            l10n.printingInventoryArchivedEmpty,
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
                                _buildSpoolsSliver(visibleArchived, hPad),
                            ],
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

// ─── Stats Strip ─────────────────────────────────────────────────────────────

class _InventoryStatsStrip extends StatelessWidget {
  const _InventoryStatsStrip({
    required this.total,
    required this.active,
    required this.low,
    required this.remainingG,
    required this.density,
    required this.colors,
    required this.l10n,
  });

  final int total;
  final int active;
  final int low;
  final double remainingG;
  final HoomiDensity density;
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final tiles = <_StatTile>[
      _StatTile(
        label: l10n.printingInventoryStatTotal,
        value: '$total',
        icon: Icons.inventory_2_outlined,
        color: colors.ink,
      ),
      _StatTile(
        label: l10n.printingInventoryStatActive,
        value: '$active',
        icon: Icons.check_circle_outline,
        color: colors.success,
      ),
      _StatTile(
        label: l10n.printingInventoryStatLow,
        value: '$low',
        icon: Icons.warning_amber_outlined,
        color: low > 0 ? colors.warning : colors.inkMuted,
      ),
      _StatTile(
        label: l10n.printingInventoryStatWeight,
        value: '${remainingG.toStringAsFixed(0)}g',
        icon: Icons.scale_outlined,
        color: colors.accent,
      ),
    ];

    if (context.isCompact) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: tiles[0]),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: tiles[1]),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(child: tiles[2]),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: tiles[3]),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          Expanded(child: tiles[i]),
          if (i < tiles.length - 1) const SizedBox(width: HoomiSpacing.sm),
        ],
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiCard(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.ink,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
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
    return SegmentedButton<PrintingViewMode>(
      segments: const [
        ButtonSegment(
          value: PrintingViewMode.list,
          icon: Icon(Icons.format_list_bulleted),
        ),
        ButtonSegment(
          value: PrintingViewMode.grid,
          icon: Icon(Icons.grid_view_outlined),
        ),
        ButtonSegment(
          value: PrintingViewMode.table,
          icon: Icon(Icons.table_chart_outlined),
        ),
      ],
      selected: {viewMode},
      onSelectionChanged: (s) => onChanged(s.first),
      showSelectedIcon: false,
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
              child: Icon(
                Icons.keyboard_arrow_down,
                color: colors.inkMuted,
              ),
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
        style: TextStyle(
          color: colors.inkMuted,
          fontSize: 14,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
