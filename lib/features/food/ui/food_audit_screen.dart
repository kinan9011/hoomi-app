import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_glass.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/food_audit_controller.dart';

enum _AuditViewMode { list, grid, table }

enum _AuditSort { newest, oldest, item, action }

enum _AuditPeriod { all, today, lastSevenDays, lastThirtyDays }

class FoodAuditScreen extends ConsumerStatefulWidget {
  const FoodAuditScreen({super.key, this.itemId, required this.showAppBar});

  final String? itemId;
  final bool showAppBar;

  @override
  ConsumerState<FoodAuditScreen> createState() => _FoodAuditScreenState();
}

class _FoodAuditScreenState extends ConsumerState<FoodAuditScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  String _query = '';
  String? _selectedAction;
  _AuditViewMode _viewMode = _AuditViewMode.list;
  _AuditSort _sort = _AuditSort.newest;
  _AuditPeriod _period = _AuditPeriod.all;
  bool _filtersExpanded = false;

  bool get _hasFilters =>
      _query.isNotEmpty ||
      _selectedAction != null ||
      _period != _AuditPeriod.all;

  int get _activeFilterCount =>
      (_selectedAction == null ? 0 : 1) + (_period == _AuditPeriod.all ? 0 : 1);

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = foodAuditControllerProvider(widget.itemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final entries = state.entries
        .map(
          (entry) => _AuditEntryViewData(
            action: entry.action,
            actionLabel: _actionLabel(l10n, entry.action),
            itemName: entry.itemName,
            quantity: entry.quantity,
            unitName: l10n.foodUnitName(entry.unit.name),
            categoryName: entry.categoryName,
            locationName: entry.locationName,
            createdAt: entry.createdAt,
          ),
        )
        .toList(growable: false);
    final visibleEntries = _filterAndSort(entries);
    // The server's action values; filtered server-side, so the choices
    // can't come from the (already filtered) loaded entries.
    final actions = [..._serverActions]
      ..sort((a, b) => _actionLabel(l10n, a).compareTo(_actionLabel(l10n, b)));

    final side = pantryGutter(MediaQuery.sizeOf(context).width);
    final gutter = EdgeInsets.symmetric(horizontal: side);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropGroup(
        child: Column(
          children: [
            if (widget.showAppBar) shellTopBar(context),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.refresh,
                child: CustomScrollView(
                  key: PageStorageKey<String>(
                    'food-audit-${widget.itemId ?? 'global'}-${_viewMode.name}',
                  ),
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: gutter.copyWith(top: 4),
                      sliver: SliverToBoxAdapter(
                        child: BigTitle(
                          title: widget.itemId == null
                              ? l10n.foodAuditTitle
                              : l10n.foodAuditItemTitle,
                          module: HoomiModule.food,
                        ),
                      ),
                    ),
                    if (state.isLoading && entries.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: LoadingView(message: l10n.foodAuditLoading),
                      )
                    else if (state.error != null && entries.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: ErrorView(
                          message: l10n.foodAuditLoadError,
                          onRetry: controller.load,
                        ),
                      )
                    else ...[
                      SliverPadding(
                        padding: gutter.copyWith(bottom: 12),
                        sliver: SliverToBoxAdapter(
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return _AuditToolbar(
                                searchController: _searchController,
                                searchFocusNode: _searchFocusNode,
                                query: _query,
                                onQueryChanged: _setQuery,
                                onClearSearch: _clearSearch,
                                viewMode: _viewMode,
                                onViewModeChanged: (value) {
                                  setState(() => _viewMode = value);
                                },
                                sort: _sort,
                                onSortChanged: (value) {
                                  setState(() => _sort = value);
                                },
                                period: _period,
                                onPeriodChanged: (value) {
                                  setState(() => _period = value);
                                  _sendServerFilters();
                                },
                                actions: actions,
                                selectedAction: _selectedAction,
                                onActionChanged: (value) {
                                  setState(() => _selectedAction = value);
                                  _sendServerFilters();
                                },
                                filtersExpanded: _filtersExpanded,
                                onFiltersExpandedChanged: (value) {
                                  setState(() => _filtersExpanded = value);
                                },
                                activeFilterCount: _activeFilterCount,
                                hasFilters: _hasFilters,
                                onClearFilters: _clearFilters,
                                visibleCount: visibleEntries.length,
                                isCompact:
                                    constraints.maxWidth <
                                    720 *
                                        MediaQuery.textScalerOf(
                                          context,
                                        ).scale(1).clamp(1.0, 2.0),
                              );
                            },
                          ),
                        ),
                      ),
                      if (state.isLoading)
                        const SliverToBoxAdapter(
                          child: LinearProgressIndicator(minHeight: 2),
                        ),
                      if (state.error != null && entries.isNotEmpty)
                        SliverPadding(
                          padding: gutter.copyWith(bottom: 12),
                          sliver: SliverToBoxAdapter(
                            child: HoomiInlineErrorBanner(
                              message: l10n.foodAuditRefreshError,
                              retryLabel: l10n.commonRetry,
                              onRetry: controller.refresh,
                              icon: Icons.cloud_off_outlined,
                            ),
                          ),
                        ),
                      if (entries.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateView(
                            icon: Icons.history_rounded,
                            title: l10n.foodAuditEmpty,
                          ),
                        )
                      else if (visibleEntries.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: _FilteredEmptyState(onClear: _clearFilters),
                        )
                      else
                        ..._buildEntrySlivers(context, visibleEntries),
                      if (state.entries.isNotEmpty && state.hasMore)
                        SliverPadding(
                          padding: const EdgeInsets.all(24),
                          sliver: SliverToBoxAdapter(
                            child: Center(
                              child: HButton.tonal(
                                loading: state.isLoadingMore,
                                onPressed: controller.loadMore,
                                icon: Icons.expand_more_rounded,
                                label: l10n.foodAuditLoadMore,
                              ),
                            ),
                          ),
                        ),
                      const SliverToBoxAdapter(child: SizedBox(height: 40)),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildEntrySlivers(
    BuildContext context,
    List<_AuditEntryViewData> entries,
  ) {
    final side = pantryGutter(MediaQuery.sizeOf(context).width);
    switch (_viewMode) {
      case _AuditViewMode.list:
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: side),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                if (index.isOdd) {
                  return const SizedBox(height: 10);
                }
                final entry = entries[index ~/ 2];
                return _AnimatedAuditEntry(
                  index: index ~/ 2,
                  child: _AuditListCard(entry: entry),
                );
              }, childCount: entries.length * 2 - 1),
            ),
          ),
        ];
      case _AuditViewMode.grid:
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: side),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 420,
                mainAxisExtent:
                    230 +
                    (((MediaQuery.textScalerOf(context).scale(1) - 1).clamp(
                              0.0,
                              1.0,
                            ) *
                            80)
                        .toDouble()),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _AnimatedAuditEntry(
                  index: index,
                  child: _AuditGridCard(entry: entries[index]),
                ),
                childCount: entries.length,
              ),
            ),
          ),
        ];
      case _AuditViewMode.table:
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: side),
            sliver: SliverToBoxAdapter(child: _AuditTable(entries: entries)),
          ),
        ];
    }
  }

  List<_AuditEntryViewData> _filterAndSort(List<_AuditEntryViewData> entries) {
    final normalizedQuery = _query.trim().toLowerCase();
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final cutoff = switch (_period) {
      _AuditPeriod.all => null,
      _AuditPeriod.today => today,
      _AuditPeriod.lastSevenDays => now.subtract(const Duration(days: 7)),
      _AuditPeriod.lastThirtyDays => now.subtract(const Duration(days: 30)),
    };

    final filtered = entries
        .where((entry) {
          if (_selectedAction != null && entry.action != _selectedAction) {
            return false;
          }

          if (cutoff != null) {
            final createdAt = entry.createdAt;
            if (createdAt == null) return false;
            if (_period == _AuditPeriod.today) {
              if (!DateUtils.isSameDay(createdAt.toLocal(), today)) {
                return false;
              }
            } else if (createdAt.toLocal().isBefore(cutoff)) {
              return false;
            }
          }

          if (normalizedQuery.isEmpty) return true;
          return entry.searchText.contains(normalizedQuery);
        })
        .toList(growable: false);

    final sorted = [...filtered];
    sorted.sort((a, b) {
      switch (_sort) {
        case _AuditSort.newest:
          return _compareDates(b.createdAt, a.createdAt);
        case _AuditSort.oldest:
          return _compareDates(a.createdAt, b.createdAt);
        case _AuditSort.item:
          return a.itemName.toLowerCase().compareTo(b.itemName.toLowerCase());
        case _AuditSort.action:
          return a.actionLabel.toLowerCase().compareTo(
            b.actionLabel.toLowerCase(),
          );
      }
    });
    return sorted;
  }

  int _compareDates(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  void _setQuery(String value) {
    setState(() => _query = value.trim().toLowerCase());
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
    _searchFocusNode.requestFocus();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedAction = null;
      _period = _AuditPeriod.all;
      _filtersExpanded = false;
    });
    _sendServerFilters();
  }

  /// Action and period also go to the server (`action`, `from`) so older
  /// pages are filtered too; the search text stays local.
  void _sendServerFilters() {
    final now = DateTime.now();
    final from = switch (_period) {
      _AuditPeriod.all => null,
      _AuditPeriod.today => DateUtils.dateOnly(now),
      _AuditPeriod.lastSevenDays => now.subtract(const Duration(days: 7)),
      _AuditPeriod.lastThirtyDays => now.subtract(const Duration(days: 30)),
    };
    unawaited(
      ref
          .read(foodAuditControllerProvider(widget.itemId).notifier)
          .setFilters(action: _selectedAction, from: from),
    );
  }
}

class _AuditToolbar extends StatelessWidget {
  const _AuditToolbar({
    required this.searchController,
    required this.searchFocusNode,
    required this.query,
    required this.onQueryChanged,
    required this.onClearSearch,
    required this.viewMode,
    required this.onViewModeChanged,
    required this.sort,
    required this.onSortChanged,
    required this.period,
    required this.onPeriodChanged,
    required this.actions,
    required this.selectedAction,
    required this.onActionChanged,
    required this.filtersExpanded,
    required this.onFiltersExpandedChanged,
    required this.activeFilterCount,
    required this.hasFilters,
    required this.onClearFilters,
    required this.visibleCount,
    required this.isCompact,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;
  final _AuditViewMode viewMode;
  final ValueChanged<_AuditViewMode> onViewModeChanged;
  final _AuditSort sort;
  final ValueChanged<_AuditSort> onSortChanged;
  final _AuditPeriod period;
  final ValueChanged<_AuditPeriod> onPeriodChanged;
  final List<String> actions;
  final String? selectedAction;
  final ValueChanged<String?> onActionChanged;
  final bool filtersExpanded;
  final ValueChanged<bool> onFiltersExpandedChanged;
  final int activeFilterCount;
  final bool hasFilters;
  final VoidCallback onClearFilters;
  final int visibleCount;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    final searchField = _TapOutsideUnfocus(
      child: PantrySearchField(
        controller: searchController,
        focusNode: searchFocusNode,
        hint: l10n.foodAuditSearchHint,
        label: l10n.foodAuditSearchLabel,
        clearTooltip: l10n.foodAuditClearSearch,
        onChanged: onQueryChanged,
        onClear: onClearSearch,
      ),
    );

    // Icons only: the tooltips carry the full wording ("Grid view").
    final viewSelector = HoomiViewToggle<_AuditViewMode>(
      options: [
        HoomiViewOption(
          value: _AuditViewMode.list,
          icon: Icons.view_agenda_outlined,
          label: l10n.foodAuditViewListTooltip,
        ),
        HoomiViewOption(
          value: _AuditViewMode.grid,
          icon: Icons.grid_view_outlined,
          label: l10n.foodAuditViewGridTooltip,
        ),
        HoomiViewOption(
          value: _AuditViewMode.table,
          icon: Icons.table_rows_outlined,
          label: l10n.foodAuditViewTableTooltip,
        ),
      ],
      selected: viewMode,
      showLabels: false,
      onChanged: onViewModeChanged,
    );

    final sortButton = PopupMenuButton<_AuditSort>(
      initialValue: sort,
      tooltip: l10n.foodAuditSortTooltip,
      onSelected: onSortChanged,
      itemBuilder: (context) => [
        for (final value in _AuditSort.values)
          PopupMenuItem(
            value: value,
            child: Row(
              children: [
                Icon(_sortIcon(value), size: 20),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    _sortLabel(l10n, value),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (sort == value) ...[
                  const SizedBox(width: 8),
                  Icon(Icons.check_rounded, color: g.accentText),
                ],
              ],
            ),
          ),
      ],
      child: GlassSurface(
        decoration: g.bar.copyWith(borderRadius: BorderRadius.circular(999)),
        blur: g.barBlur,
        child: Container(
          width: isCompact ? 48 : null,
          constraints: const BoxConstraints(minHeight: 48),
          padding: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 16),
          alignment: Alignment.center,
          child: isCompact
              ? Icon(Icons.sort_rounded, size: 20, color: g.ink)
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.sort_rounded, size: 20, color: g.ink),
                    const SizedBox(width: 8),
                    Text(
                      _sortLabel(l10n, sort),
                      style: hText(context, 14, weight: FontWeight.w700),
                    ),
                  ],
                ),
        ),
      ),
    );

    final filters = _AuditFilters(
      actions: actions,
      selectedAction: selectedAction,
      onActionChanged: onActionChanged,
      period: period,
      onPeriodChanged: onPeriodChanged,
      hasFilters: hasFilters,
      onClearFilters: onClearFilters,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          runSpacing: 4,
          children: [
            Text(
              l10n.foodAuditResultsCount(visibleCount),
              style: hText(
                context,
                14,
                weight: FontWeight.w600,
                color: g.inkSoft,
              ),
            ),
            if (hasFilters)
              HButton.ghost(
                small: true,
                onPressed: onClearFilters,
                icon: Icons.filter_alt_off_rounded,
                label: l10n.foodAuditClearFilters,
              ),
          ],
        ),
        const SizedBox(height: 10),
        searchField,
        const SizedBox(height: 10),
        if (isCompact) ...[
          Row(
            children: [
              Expanded(
                child: HButton.glass(
                  onPressed: () => onFiltersExpandedChanged(!filtersExpanded),
                  icon: filtersExpanded
                      ? Icons.filter_alt_rounded
                      : Icons.filter_alt_outlined,
                  label: filtersExpanded
                      ? l10n.foodAuditHideFilters
                      : l10n.foodAuditShowFilters,
                ),
              ),
              if (activeFilterCount > 0) ...[
                const SizedBox(width: 8),
                HPill(label: '$activeFilterCount', tone: HTone.info),
              ],
              const SizedBox(width: 8),
              sortButton,
            ],
          ),
          AnimatedSize(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: filtersExpanded
                ? Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: filters,
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: viewSelector,
          ),
        ] else ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [sortButton, viewSelector],
          ),
          const SizedBox(height: 12),
          filters,
        ],
      ],
    );
  }

  static IconData _sortIcon(_AuditSort value) {
    return switch (value) {
      _AuditSort.newest => Icons.arrow_downward_rounded,
      _AuditSort.oldest => Icons.arrow_upward_rounded,
      _AuditSort.item => Icons.sort_by_alpha_rounded,
      _AuditSort.action => Icons.bolt_rounded,
    };
  }

  static String _sortLabel(AppLocalizations l10n, _AuditSort value) {
    return switch (value) {
      _AuditSort.newest => l10n.foodAuditSortNewest,
      _AuditSort.oldest => l10n.foodAuditSortOldest,
      _AuditSort.item => l10n.foodAuditSortItem,
      _AuditSort.action => l10n.foodAuditSortAction,
    };
  }
}

/// Unfocuses the field when the user taps outside it (the audit search used
/// to do this through `TextField.onTapOutside`).
class _TapOutsideUnfocus extends StatelessWidget {
  const _TapOutsideUnfocus({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      child: child,
    );
  }
}

class _AuditFilters extends StatelessWidget {
  const _AuditFilters({
    required this.actions,
    required this.selectedAction,
    required this.onActionChanged,
    required this.period,
    required this.onPeriodChanged,
    required this.hasFilters,
    required this.onClearFilters,
  });

  final List<String> actions;
  final String? selectedAction;
  final ValueChanged<String?> onActionChanged;
  final _AuditPeriod period;
  final ValueChanged<_AuditPeriod> onPeriodChanged;
  final bool hasFilters;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    Widget heading(String text) => Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 8),
      child: Text(
        text,
        style: hText(context, 13.5, weight: FontWeight.w700, color: g.inkSoft),
      ),
    );

    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          heading(l10n.foodAuditFilterAction),
          PantryChipRow(
            children: [
              HChip(
                label: l10n.foodAuditFilterAllActions,
                selected: selectedAction == null,
                onTap: () => onActionChanged(null),
              ),
              for (final action in actions)
                HChip(
                  icon: _actionIcon(action),
                  label: _actionLabel(l10n, action),
                  selected: selectedAction == action,
                  onTap: () =>
                      onActionChanged(selectedAction == action ? null : action),
                ),
            ],
          ),
          const SizedBox(height: 14),
          heading(l10n.foodAuditFilterPeriod),
          PantryChipRow(
            children: [
              for (final value in _AuditPeriod.values)
                HChip(
                  label: _periodLabel(l10n, value),
                  selected: period == value,
                  onTap: () => onPeriodChanged(value),
                ),
            ],
          ),
          if (hasFilters) ...[
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.ghost(
                small: true,
                onPressed: onClearFilters,
                icon: Icons.restart_alt_rounded,
                label: l10n.foodAuditClearFilters,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _periodLabel(AppLocalizations l10n, _AuditPeriod value) {
    return switch (value) {
      _AuditPeriod.all => l10n.foodAuditPeriodAll,
      _AuditPeriod.today => l10n.foodAuditPeriodToday,
      _AuditPeriod.lastSevenDays => l10n.foodAuditPeriodLastSevenDays,
      _AuditPeriod.lastThirtyDays => l10n.foodAuditPeriodLastThirtyDays,
    };
  }
}

class _AuditListCard extends StatelessWidget {
  const _AuditListCard({required this.entry});

  final _AuditEntryViewData entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tone = _actionTone(context, entry.action);
    final date = _formatAuditDate(context, entry.createdAt);
    final quantity = _formatQuantity(context, entry);

    return Semantics(
      container: true,
      label: l10n.foodAuditEntrySemantics(
        entry.itemName,
        entry.actionLabel,
        quantity,
        date,
      ),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ActionAvatar(action: entry.action),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The date used to sit beside the name with no width
                  // limit; at 2x text it squeezed the name to a letter
                  // per line. It now wraps under the action instead.
                  Text(
                    entry.itemName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 16, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 12,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        entry.actionLabel,
                        style: hText(
                          context,
                          14,
                          weight: FontWeight.w700,
                          color: tone.fg,
                        ),
                      ),
                      Text(date, style: hText(context, 13, color: g.inkMuted)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      HPill(label: quantity, icon: Icons.scale_rounded),
                      if (entry.categoryName.isNotEmpty)
                        HPill(
                          label: entry.categoryName,
                          icon: Icons.category_rounded,
                        ),
                      if (entry.locationName.isNotEmpty)
                        HPill(
                          label: entry.locationName,
                          icon: Icons.place_rounded,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuditGridCard extends StatelessWidget {
  const _AuditGridCard({required this.entry});

  final _AuditEntryViewData entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tone = _actionTone(context, entry.action);
    final date = _formatAuditDate(context, entry.createdAt);
    final quantity = _formatQuantity(context, entry);

    return Semantics(
      container: true,
      label: l10n.foodAuditEntrySemantics(
        entry.itemName,
        entry.actionLabel,
        quantity,
        date,
      ),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _ActionAvatar(action: entry.action),
                const Spacer(),
                Flexible(
                  child: Text(
                    date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: hText(context, 13, color: g.inkMuted),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              entry.itemName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 18, weight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              entry.actionLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(
                context,
                14,
                weight: FontWeight.w700,
                color: tone.fg,
              ),
            ),
            const Spacer(),
            _IconTextRow(icon: Icons.scale_rounded, text: quantity),
            const SizedBox(height: 4),
            _IconTextRow(
              icon: Icons.category_rounded,
              text: entry.categoryName.isEmpty
                  ? l10n.foodAuditNotAvailable
                  : entry.categoryName,
            ),
            const SizedBox(height: 4),
            _IconTextRow(
              icon: Icons.place_rounded,
              text: entry.locationName.isEmpty
                  ? l10n.foodAuditNotAvailable
                  : entry.locationName,
            ),
          ],
        ),
      ),
    );
  }
}

class _AuditTable extends StatelessWidget {
  const _AuditTable({required this.entries});

  final List<_AuditEntryViewData> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return GlassCard(
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(g.field),
          headingTextStyle: hText(
            context,
            13.5,
            weight: FontWeight.w700,
            color: g.inkSoft,
          ),
          dataTextStyle: hText(context, 14, color: g.ink),
          columns: [
            DataColumn(label: Text(l10n.foodAuditActionColumn)),
            DataColumn(label: Text(l10n.foodAuditItemColumn)),
            DataColumn(label: Text(l10n.quantity)),
            DataColumn(label: Text(l10n.category)),
            DataColumn(label: Text(l10n.location)),
            DataColumn(label: Text(l10n.foodAuditDateColumn)),
          ],
          rows: [
            for (final entry in entries)
              DataRow(
                cells: [
                  DataCell(
                    Row(
                      children: [
                        Icon(
                          _actionIcon(entry.action),
                          size: 18,
                          color: _actionTone(context, entry.action).fg,
                        ),
                        const SizedBox(width: 8),
                        Text(entry.actionLabel),
                      ],
                    ),
                  ),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 260),
                      child: Text(
                        entry.itemName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 14, weight: FontWeight.w700),
                      ),
                    ),
                  ),
                  DataCell(Text(_formatQuantity(context, entry))),
                  DataCell(
                    Text(
                      entry.categoryName.isEmpty
                          ? l10n.foodAuditNotAvailable
                          : entry.categoryName,
                    ),
                  ),
                  DataCell(
                    Text(
                      entry.locationName.isEmpty
                          ? l10n.foodAuditNotAvailable
                          : entry.locationName,
                    ),
                  ),
                  DataCell(Text(_formatAuditDate(context, entry.createdAt))),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ActionAvatar extends StatelessWidget {
  const _ActionAvatar({required this.action});

  final String action;

  @override
  Widget build(BuildContext context) {
    final tone = _actionTone(context, action);
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(_actionIcon(action), color: tone.fg, size: 22),
    );
  }
}

class _IconTextRow extends StatelessWidget {
  const _IconTextRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Row(
      children: [
        Icon(icon, size: 16, color: g.inkMuted),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: hText(context, 13, color: g.inkSoft),
          ),
        ),
      ],
    );
  }
}

class _AnimatedAuditEntry extends StatelessWidget {
  const _AnimatedAuditEntry({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final delayFactor = (index.clamp(0, 8) + 1) / 9;
    return TweenAnimationBuilder<double>(
      key: ValueKey('${index}_${child.runtimeType}'),
      duration: Duration(milliseconds: 160 + (delayFactor * 140).round()),
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.manage_search_rounded,
      title: l10n.foodAuditFilteredEmptyTitle,
      subtitle: l10n.foodAuditFilteredEmptyBody,
      action: HButton(
        onPressed: onClear,
        icon: Icons.filter_alt_off_rounded,
        label: l10n.foodAuditClearFilters,
      ),
    );
  }
}

class _AuditEntryViewData {
  const _AuditEntryViewData({
    required this.action,
    required this.actionLabel,
    required this.itemName,
    required this.quantity,
    required this.unitName,
    required this.categoryName,
    required this.locationName,
    required this.createdAt,
  });

  final String action;
  final String actionLabel;
  final String itemName;
  final num quantity;
  final String unitName;
  final String categoryName;
  final String locationName;
  final DateTime? createdAt;

  String get searchText => [
    action,
    actionLabel,
    itemName,
    quantity.toString(),
    unitName,
    categoryName,
    locationName,
  ].join(' ').toLowerCase();
}

String _formatQuantity(BuildContext context, _AuditEntryViewData entry) =>
    formatPantryQuantityWithUnit(context, entry.quantity, entry.unitName);

String _formatAuditDate(BuildContext context, DateTime? value) {
  if (value == null) {
    return AppLocalizations.of(context)!.foodAuditNotAvailable;
  }
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_Hm().format(value.toLocal());
}

const List<String> _serverActions = [
  'added',
  'consumed',
  'restocked',
  'deleted',
];

String _actionLabel(AppLocalizations l10n, String rawAction) {
  final normalized = rawAction.trim().toLowerCase();
  if (normalized.isEmpty) return l10n.foodAuditUnknownAction;
  if (normalized.contains('create') || normalized.contains('add')) {
    return l10n.foodAuditActionCreated;
  }
  if (normalized.contains('delete') || normalized.contains('remove')) {
    return l10n.foodAuditActionDeleted;
  }
  if (normalized.contains('move') ||
      normalized.contains('transfer') ||
      normalized.contains('location')) {
    return l10n.foodAuditActionMoved;
  }
  if (normalized.contains('consume') || normalized.contains('used')) {
    return l10n.foodAuditActionConsumed;
  }
  if (normalized.contains('restock') || normalized.contains('restore')) {
    return l10n.foodAuditActionRestocked;
  }
  if (normalized.contains('adjust') ||
      normalized.contains('quantity') ||
      normalized.contains('update') ||
      normalized.contains('edit')) {
    return l10n.foodAuditActionUpdated;
  }
  return rawAction;
}

IconData _actionIcon(String rawAction) {
  final normalized = rawAction.toLowerCase();
  if (normalized.contains('create') || normalized.contains('add')) {
    return Icons.add_circle_outline;
  }
  if (normalized.contains('delete') || normalized.contains('remove')) {
    return Icons.delete_outline;
  }
  if (normalized.contains('move') ||
      normalized.contains('transfer') ||
      normalized.contains('location')) {
    return Icons.drive_file_move_outline;
  }
  if (normalized.contains('consume') || normalized.contains('used')) {
    return Icons.check_circle_outline;
  }
  if (normalized.contains('restock') || normalized.contains('restore')) {
    return Icons.inventory_2_outlined;
  }
  if (normalized.contains('adjust') || normalized.contains('quantity')) {
    return Icons.tune_outlined;
  }
  if (normalized.contains('update') || normalized.contains('edit')) {
    return Icons.edit_outlined;
  }
  return Icons.history_outlined;
}

HoomiTone _actionTone(BuildContext context, String rawAction) {
  final g = context.glass;
  final normalized = rawAction.toLowerCase();
  if (normalized.contains('delete') || normalized.contains('remove')) {
    return g.danger;
  }
  if (normalized.contains('consume') || normalized.contains('used')) {
    return g.ok;
  }
  if (normalized.contains('move') || normalized.contains('transfer')) {
    return g.warn;
  }
  return g.modTone(HoomiModule.food.hue);
}
