import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import 'widgets/printing_spool_card.dart';

/// "Spools / Bottles" inventory page — destination of the dashboard's
/// "See all" link. Reuses the dashboard's [PrintingSpoolCard] so multi-select,
/// archive chip, weight gauge, and tap-to-detail work identically.
///
/// Filters:
/// - Search (debounced 300 ms via the controller's setSearchQuery)
/// - Type chip: All / Spools / Bottles (client-side via filament.type)
/// - Low stock chip: predicate on top of filteredSpools
/// - Archived section: collapsible; fetched on expand via setArchivedFilter(true)
enum _TypeChip { all, spools, bottles }

enum _StockChip { all, low }

class PrintingInventoryScreen extends ConsumerStatefulWidget {
  const PrintingInventoryScreen({super.key});

  @override
  ConsumerState<PrintingInventoryScreen> createState() =>
      _PrintingInventoryScreenState();
}

class _PrintingInventoryScreenState
    extends ConsumerState<PrintingInventoryScreen> {
  final _searchController = TextEditingController();
  _TypeChip _typeChip = _TypeChip.all;
  _StockChip _stockChip = _StockChip.all;
  bool _archiveExpanded = false;
  final Set<String> _selectedIds = <String>{};
  bool _selecting = false;
  bool _bulkBusy = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(printingSpoolsControllerProvider.notifier).setSearchQuery(value);
  }

  void _clearFilters() {
    setState(() {
      _typeChip = _TypeChip.all;
      _stockChip = _StockChip.all;
      _searchController.clear();
    });
    final notifier = ref.read(printingSpoolsControllerProvider.notifier);
    notifier
      ..setSearchQuery('')
      ..setTypeFilter(null);
  }

  bool get _anyFilterActive =>
      _typeChip != _TypeChip.all ||
      _stockChip != _StockChip.all ||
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

  /// Visible spools after type chip + low-stock chip + search. The active
  /// subset mirrors the dashboard's "active spools" semantics: not archived.
  List<SpoolOut> _filterActive(List<SpoolOut> source) {
    Iterable<SpoolOut> rows = source.where((s) => !s.archived);
    if (_typeChip == _TypeChip.spools) {
      rows = rows.where((s) => (s.filament?.type ?? 'filament') == 'filament');
    } else if (_typeChip == _TypeChip.bottles) {
      rows = rows.where((s) => (s.filament?.type ?? '') == 'bottle');
    }
    if (_stockChip == _StockChip.low) {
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

  /// Low stock first, then by % remaining ascending — actionable default.
  List<SpoolOut> _sortForInventory(List<SpoolOut> rows) {
    final sorted = [...rows];
    sorted.sort((a, b) {
      final aLow =
          a.weightTotal > 0 && a.weightRemaining / a.weightTotal < 0.10;
      final bLow =
          b.weightTotal > 0 && b.weightRemaining / b.weightTotal < 0.10;
      if (aLow != bLow) return aLow ? -1 : 1;
      return a.percentRemaining.compareTo(b.percentRemaining);
    });
    return sorted;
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
        _stockChip == _StockChip.all;

    return Scaffold(
      floatingActionButton: _selecting
          ? null
          : FloatingActionButton(
              child: const Icon(Icons.add),
              heroTag: null,
              tooltip: l10n.printingAddSpoolTooltip,
              onPressed: () => context.push(Routes.printingCreate_),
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
                      padding: EdgeInsets.fromLTRB(
                        hPad,
                        0,
                        hPad,
                        HoomiSpacing.sm,
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {});
                          _onSearchChanged(value);
                        },
                        decoration: InputDecoration(
                          hintText: l10n.printingInventorySearchHint,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchController.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: l10n.printingCatalogSearchClear,
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    _onSearchChanged('');
                                    setState(() {});
                                  },
                                ),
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
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 44,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        children: [
                          _ChipButton(
                            label: l10n.printingInventoryChipAll,
                            icon: Icons.all_inclusive,
                            selected:
                                _typeChip == _TypeChip.all &&
                                _stockChip == _StockChip.all,
                            onTap: () {
                              setState(() {
                                _typeChip = _TypeChip.all;
                                _stockChip = _StockChip.all;
                              });
                              ref
                                  .read(
                                    printingSpoolsControllerProvider.notifier,
                                  )
                                  .setTypeFilter(null);
                            },
                            colors: colors,
                          ),
                          _ChipButton(
                            label: l10n.printingInventoryChipSpools,
                            icon: Icons.spoke,
                            selected: _typeChip == _TypeChip.spools,
                            onTap: () {
                              setState(() => _typeChip = _TypeChip.spools);
                              ref
                                  .read(
                                    printingSpoolsControllerProvider.notifier,
                                  )
                                  .setTypeFilter('filament');
                            },
                            colors: colors,
                          ),
                          _ChipButton(
                            label: l10n.printingInventoryChipBottles,
                            icon: Icons.local_drink_outlined,
                            selected: _typeChip == _TypeChip.bottles,
                            onTap: () {
                              setState(() => _typeChip = _TypeChip.bottles);
                              ref
                                  .read(
                                    printingSpoolsControllerProvider.notifier,
                                  )
                                  .setTypeFilter('bottle');
                            },
                            colors: colors,
                          ),
                          _ChipButton(
                            label: l10n.printingInventoryChipLow,
                            icon: Icons.warning_amber_outlined,
                            selected: _stockChip == _StockChip.low,
                            onTap: () {
                              setState(() => _stockChip = _StockChip.low);
                            },
                            colors: colors,
                          ),
                        ],
                      ),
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
                                SliverGrid(
                                  gridDelegate:
                                      const SliverGridDelegateWithMaxCrossAxisExtent(
                                        maxCrossAxisExtent: 450,
                                        mainAxisExtent: 120,
                                        mainAxisSpacing: HoomiSpacing.sm,
                                        crossAxisSpacing: HoomiSpacing.sm,
                                      ),
                                  delegate: SliverChildBuilderDelegate((
                                    context,
                                    index,
                                  ) {
                                    final s = visibleActive[index];
                                    return PrintingSpoolCard(
                                      spool: s,
                                      selected: _selectedIds.contains(s.id),
                                      selectionMode: _selecting,
                                      onTap: _selecting
                                          ? () => _toggleSelected(s.id)
                                          : () => context.push(
                                              Routes.printingSpoolDetail_(
                                                id: s.id,
                                              ),
                                            ),
                                      onLongPress: () {
                                        if (_selecting) {
                                          _toggleSelected(s.id);
                                        } else {
                                          _enterSelection(s.id);
                                        }
                                      },
                                    );
                                  }, childCount: visibleActive.length),
                                ),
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
                                SliverGrid(
                                  gridDelegate:
                                      const SliverGridDelegateWithMaxCrossAxisExtent(
                                        maxCrossAxisExtent: 450,
                                        mainAxisExtent: 120,
                                        mainAxisSpacing: HoomiSpacing.sm,
                                        crossAxisSpacing: HoomiSpacing.sm,
                                      ),
                                  delegate: SliverChildBuilderDelegate((
                                    context,
                                    index,
                                  ) {
                                    final s = visibleArchived[index];
                                    return PrintingSpoolCard(
                                      spool: s,
                                      selected: _selectedIds.contains(s.id),
                                      selectionMode: _selecting,
                                      onTap: _selecting
                                          ? () => _toggleSelected(s.id)
                                          : () => context.push(
                                              Routes.printingSpoolDetail_(
                                                id: s.id,
                                              ),
                                            ),
                                      onLongPress: () {
                                        if (_selecting) {
                                          _toggleSelected(s.id);
                                        } else {
                                          _enterSelection(s.id);
                                        }
                                      },
                                    );
                                  }, childCount: visibleArchived.length),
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

// ─── Chips ───────────────────────────────────────────────────────────────────

class _ChipButton extends StatelessWidget {
  const _ChipButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    required this.colors,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: HoomiSpacing.sm),
      child: ChoiceChip(
        avatar: Icon(
          icon,
          size: 16,
          color: selected ? colors.accentInk : colors.inkSoft,
        ),
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => onTap(),
        selectedColor: colors.accent,
        backgroundColor: colors.surfaceAlt,
        labelStyle: TextStyle(
          color: selected ? colors.accentInk : colors.ink,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        side: BorderSide.none,
      ),
    );
  }
}

// ─── Archived Section ────────────────────────────────────────────────────────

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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(
                expanded ? Icons.expand_less : Icons.expand_more,
                color: colors.inkSoft,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  l10n.printingInventoryArchivedSection(count),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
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

class _InlineNote extends StatelessWidget {
  const _InlineNote({required this.text, required this.colors});

  final String text;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.md,
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
      ),
    );
  }
}
