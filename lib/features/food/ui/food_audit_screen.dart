import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_audit_controller.dart';

enum _AuditViewMode { list, grid, table }

enum _AuditSort { newest, oldest, item, action }

enum _AuditPeriod { all, today, lastSevenDays, lastThirtyDays }

class FoodAuditScreen extends ConsumerStatefulWidget {
  const FoodAuditScreen({super.key, this.itemId, required this.showAppBar,});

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
      (_selectedAction == null ? 0 : 1) +
          (_period == _AuditPeriod.all ? 0 : 1);

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodAuditControllerProvider);
    final controller = ref.read(foodAuditControllerProvider.notifier);
    final entries = state.entries
        .map(
          (entry) => _AuditEntryViewData(
        action: entry.action.toString(),
        itemName: entry.itemName.toString(),
        quantity: num.tryParse(entry.quantity.toString()) ?? 0,
        unitName: entry.unit.name.toString(),
        categoryName: entry.categoryName.toString(),
        locationName: entry.locationName.toString(),
        createdAt: entry.createdAt,
      ),
    )
        .toList(growable: false);
    final visibleEntries = _filterAndSort(entries);
    final actions = entries.map((entry) => entry.action).toSet().toList()
      ..sort((a, b) => _actionLabel(l10n, a).compareTo(_actionLabel(l10n, b)));

    return Scaffold(

      appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: CustomScrollView(
                key: PageStorageKey<String>(
                  'food-audit-${widget.itemId ?? 'global'}-${_viewMode.name}',
                ),
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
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
                        padding: const EdgeInsets.fromLTRB(
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                          HoomiSpacing.sm,
                        ),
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
                                },
                                actions: actions,
                                selectedAction: _selectedAction,
                                onActionChanged: (value) {
                                  setState(() => _selectedAction = value);
                                },
                                filtersExpanded: _filtersExpanded,
                                onFiltersExpandedChanged: (value) {
                                  setState(() => _filtersExpanded = value);
                                },
                                activeFilterCount: _activeFilterCount,
                                hasFilters: _hasFilters,
                                onClearFilters: _clearFilters,
                                visibleCount: visibleEntries.length,
                                isCompact: constraints.maxWidth < 720,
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
                          padding: const EdgeInsets.fromLTRB(
                            HoomiSpacing.md,
                            HoomiSpacing.sm,
                            HoomiSpacing.md,
                            0,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: _InlineErrorBanner(
                              onRetry: controller.refresh,
                            ),
                          ),
                        ),
                      if (entries.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateView(
                            icon: Icons.history_outlined,
                            title: l10n.foodAuditEmpty,
                          ),
                        )
                      else if (visibleEntries.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: _FilteredEmptyState(
                            onClear: _clearFilters,
                          ),
                        )
                      else
                        ..._buildEntrySlivers(
                          context,
                          visibleEntries,
                        ),
                      if (entries.isNotEmpty && state.hasMore)
                        SliverPadding(
                          padding: const EdgeInsets.all(HoomiSpacing.lg),
                          sliver: SliverToBoxAdapter(
                            child: Center(
                              child: OutlinedButton.icon(
                                onPressed:
                                state.isLoadingMore ? null : controller.loadMore,
                                icon: state.isLoadingMore
                                    ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                                    : const Icon(Icons.expand_more_outlined),
                                label: Text(l10n.foodAuditLoadMore),
                              ),
                            ),
                          ),
                        ),
                      const SliverToBoxAdapter(
                        child: SizedBox(height: HoomiSpacing.lg),
                      ),
                    ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }



  PreferredSizeWidget _buildAppBar(BuildContext context,
      AppLocalizations l10n) {
    return AppBar(
        leading: const BackButton(),
      title: Text(
      widget.itemId == null
          ? l10n.foodAuditTitle
          : l10n.foodAuditItemTitle,
    ),
    );

  }

  List<Widget> _buildEntrySlivers(
      BuildContext context,
      List<_AuditEntryViewData> entries,
      ) {
    switch (_viewMode) {
      case _AuditViewMode.list:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  if (index.isOdd) {
                    return const SizedBox(height: HoomiSpacing.sm);
                  }
                  final entry = entries[index ~/ 2];
                  return _AnimatedAuditEntry(
                    index: index ~/ 2,
                    child: _AuditListCard(entry: entry),
                  );
                },
                childCount: entries.length * 2 - 1,
              ),
            ),
          ),
        ];
      case _AuditViewMode.grid:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 420,
                mainAxisExtent:
                230 +
                    (((MediaQuery.textScalerOf(context).scale(1) - 1)
                        .clamp(0.0, 1.0) *
                        80)
                        .toDouble()),
                mainAxisSpacing: HoomiSpacing.md,
                crossAxisSpacing: HoomiSpacing.md,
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
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            sliver: SliverToBoxAdapter(
              child: _AuditTable(entries: entries),
            ),
          ),
        ];
    }
  }

  List<_AuditEntryViewData> _filterAndSort(
      List<_AuditEntryViewData> entries,
      ) {
    final normalizedQuery = _query.trim().toLowerCase();
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final cutoff = switch (_period) {
      _AuditPeriod.all => null,
      _AuditPeriod.today => today,
      _AuditPeriod.lastSevenDays => now.subtract(const Duration(days: 7)),
      _AuditPeriod.lastThirtyDays => now.subtract(const Duration(days: 30)),
    };

    final filtered = entries.where((entry) {
      if (_selectedAction != null && entry.action != _selectedAction) {
        return false;
      }

      if (cutoff != null) {
        final createdAt = entry.createdAt;
        if (createdAt == null) return false;
        if (_period == _AuditPeriod.today) {
          if (!DateUtils.isSameDay(createdAt.toLocal(), today)) return false;
        } else if (createdAt.toLocal().isBefore(cutoff)) {
          return false;
        }
      }

      if (normalizedQuery.isEmpty) return true;
      return entry.searchText.contains(normalizedQuery);
    }).toList(growable: false);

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
          return a.action.toLowerCase().compareTo(b.action.toLowerCase());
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    final searchField = TextField(
      controller: searchController,
      focusNode: searchFocusNode,
      textInputAction: TextInputAction.search,
      onChanged: onQueryChanged,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: InputDecoration(
        labelText: l10n.foodAuditSearchLabel,
        hintText: l10n.foodAuditSearchHint,
        prefixIcon: const Icon(Icons.search_outlined),
        suffixIcon: query.isEmpty
            ? null
            : IconButton(
          tooltip: l10n.foodAuditClearSearch,
          onPressed: onClearSearch,
          icon: const Icon(Icons.close_outlined),
        ),
        filled: true,
        fillColor: colors.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
      ),
    );

    final viewSelector = SegmentedButton<_AuditViewMode>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(
          value: _AuditViewMode.list,
          icon: const Icon(Icons.view_agenda_outlined),
          label: Text(l10n.foodViewList),
          tooltip: l10n.foodAuditViewListTooltip,
        ),
        ButtonSegment(
          value: _AuditViewMode.grid,
          icon: const Icon(Icons.grid_view_outlined),
          label: Text(l10n.foodViewGrid),
          tooltip: l10n.foodAuditViewGridTooltip,
        ),
        ButtonSegment(
          value: _AuditViewMode.table,
          icon: const Icon(Icons.table_rows_outlined),
          label: Text(l10n.foodViewTable),
          tooltip: l10n.foodAuditViewTableTooltip,
        ),
      ],
      selected: {viewMode},
      onSelectionChanged: (selection) {
        onViewModeChanged(selection.first);
      },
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
                const SizedBox(width: HoomiSpacing.sm),
                Text(_sortLabel(l10n, value)),
                if (sort == value) ...[
                  const Spacer(),
                  Icon(Icons.check, color: theme.colorScheme.primary),
                ],
              ],
            ),
          ),
      ],
      child: Tooltip(
        message: l10n.foodAuditSortTooltip,
        child: Container(
          width: isCompact ? 48 : null,
          constraints: const BoxConstraints(minHeight: 48),
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? HoomiSpacing.sm : HoomiSpacing.md,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: theme.colorScheme.outline),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          ),
          child: isCompact
              ? const Icon(Icons.sort_outlined, size: 20)
              : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.sort_outlined, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Text(_sortLabel(l10n, sort)),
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
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.foodAuditResultsCount(visibleCount),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
            ),
            if (hasFilters)
              TextButton.icon(
                onPressed: onClearFilters,
                icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: Text(l10n.foodAuditClearFilters),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (isCompact) ...[
          searchField,
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      onFiltersExpandedChanged(!filtersExpanded),
                  icon: Badge(
                    isLabelVisible: activeFilterCount > 0,
                    label: Text('$activeFilterCount'),
                    child: Icon(
                      filtersExpanded
                          ? Icons.filter_alt
                          : Icons.filter_alt_outlined,
                    ),
                  ),
                  label: Text(
                    filtersExpanded
                        ? l10n.foodAuditHideFilters
                        : l10n.foodAuditShowFilters,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              sortButton,
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: filtersExpanded
                ? Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.md),
              child: filters,
            )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: HoomiSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: viewSelector,
          ),
        ] else ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: searchField),
              const SizedBox(width: HoomiSpacing.md),
              sortButton,
              const SizedBox(width: HoomiSpacing.sm),
              viewSelector,
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          filters,
        ],
      ],
    );
  }

  static IconData _sortIcon(_AuditSort value) {
    return switch (value) {
      _AuditSort.newest => Icons.arrow_downward_outlined,
      _AuditSort.oldest => Icons.arrow_upward_outlined,
      _AuditSort.item => Icons.sort_by_alpha_outlined,
      _AuditSort.action => Icons.bolt_outlined,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt.withValues(alpha: 0.55),
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.foodAuditFilterAction,
              style: textTheme.labelLarge?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChoiceChip(
                    label: Text(l10n.foodAuditFilterAllActions),
                    selected: selectedAction == null,
                    onSelected: (_) => onActionChanged(null),
                  ),
                  for (final action in actions) ...[
                    const SizedBox(width: HoomiSpacing.sm),
                    ChoiceChip(
                      avatar: Icon(_actionIcon(action), size: 18),
                      label: Text(_actionLabel(l10n, action)),
                      selected: selectedAction == action,
                      onSelected: (_) => onActionChanged(
                        selectedAction == action ? null : action,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 260,
                  child: DropdownButtonFormField<_AuditPeriod>(
                    value: period,
                    decoration: InputDecoration(
                      labelText: l10n.foodAuditFilterPeriod,
                      prefixIcon: const Icon(Icons.date_range_outlined),
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                    items: [
                      for (final value in _AuditPeriod.values)
                        DropdownMenuItem(
                          value: value,
                          child: Text(_periodLabel(l10n, value)),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) onPeriodChanged(value);
                    },
                  ),
                ),
                if (hasFilters)
                  TextButton.icon(
                    onPressed: onClearFilters,
                    icon: const Icon(Icons.restart_alt_outlined),
                    label: Text(l10n.foodAuditClearFilters),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _periodLabel(
      AppLocalizations l10n,
      _AuditPeriod value,
      ) {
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final tone = _actionColor(context, entry.action);
    final date = _formatAuditDate(context, entry.createdAt);
    final quantity = _formatQuantity(context, entry);

    return Semantics(
      container: true,
      label: l10n.foodAuditEntrySemantics(
        entry.itemName,
        _actionLabel(l10n, entry.action),
        quantity,
        date,
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ActionAvatar(action: entry.action),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            entry.itemName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Text(
                          date,
                          textAlign: TextAlign.end,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      _actionLabel(l10n, entry.action),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: tone,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        _MetaChip(
                          icon: Icons.scale_outlined,
                          label: quantity,
                        ),
                        if (entry.categoryName.isNotEmpty)
                          _MetaChip(
                            icon: Icons.category_outlined,
                            label: entry.categoryName,
                          ),
                        if (entry.locationName.isNotEmpty)
                          _MetaChip(
                            icon: Icons.place_outlined,
                            label: entry.locationName,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final tone = _actionColor(context, entry.action);
    final date = _formatAuditDate(context, entry.createdAt);
    final quantity = _formatQuantity(context, entry);

    return Semantics(
      container: true,
      label: l10n.foodAuditEntrySemantics(
        entry.itemName,
        _actionLabel(l10n, entry.action),
        quantity,
        date,
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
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
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                entry.itemName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                _actionLabel(l10n, entry.action),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: tone,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              _IconTextRow(
                icon: Icons.scale_outlined,
                text: quantity,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              _IconTextRow(
                icon: Icons.category_outlined,
                text: entry.categoryName.isEmpty
                    ? l10n.foodAuditNotAvailable
                    : entry.categoryName,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              _IconTextRow(
                icon: Icons.place_outlined,
                text: entry.locationName.isEmpty
                    ? l10n.foodAuditNotAvailable
                    : entry.locationName,
              ),
            ],
          ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(colors.surfaceAlt),
          headingTextStyle: theme.textTheme.labelLarge?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w700,
          ),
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
                          color: _actionColor(context, entry.action),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(_actionLabel(l10n, entry.action)),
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
                        style: const TextStyle(fontWeight: FontWeight.w600),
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
    final tone = _actionColor(context, action);
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(_actionIcon(action), color: tone, size: 22),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.inkMuted),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colors.inkSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconTextRow extends StatelessWidget {
  const _IconTextRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      children: [
        Icon(icon, size: 16, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.inkSoft,
            ),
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

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.sm,
          HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_outlined, color: colorScheme.onErrorContainer),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                l10n.foodAuditRefreshError,
                style: TextStyle(color: colorScheme.onErrorContainer),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: colorScheme.onErrorContainer,
              ),
              child: Text(l10n.commonRetry),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.manage_search_outlined,
                size: 56,
                color: colors.inkMuted,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.foodAuditFilteredEmptyTitle,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.foodAuditFilteredEmptyBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton.icon(
                onPressed: onClear,
                icon: const Icon(Icons.filter_alt_off_outlined),
                label: Text(l10n.foodAuditClearFilters),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuditEntryViewData {
  const _AuditEntryViewData({
    required this.action,
    required this.itemName,
    required this.quantity,
    required this.unitName,
    required this.categoryName,
    required this.locationName,
    required this.createdAt,
  });

  final String action;
  final String itemName;
  final num quantity;
  final String unitName;
  final String categoryName;
  final String locationName;
  final DateTime? createdAt;

  String get searchText => [
    action,
    itemName,
    quantity.toString(),
    unitName,
    categoryName,
    locationName,
  ].join(' ').toLowerCase();
}

String _formatQuantity(BuildContext context, _AuditEntryViewData entry) {
  final locale = Localizations.localeOf(context).toString();
  return '${NumberFormat.decimalPattern(locale).format(entry.quantity)} ${entry.unitName}';
}

String _formatAuditDate(BuildContext context, DateTime? value) {
  if (value == null) {
    return AppLocalizations.of(context)!.foodAuditNotAvailable;
  }
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_Hm().format(value.toLocal());
}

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

Color _actionColor(BuildContext context, String rawAction) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  final normalized = rawAction.toLowerCase();
  if (normalized.contains('delete') || normalized.contains('remove')) {
    return colors.danger;
  }
  if (normalized.contains('consume') || normalized.contains('used')) {
    return colors.success;
  }
  if (normalized.contains('move') || normalized.contains('transfer')) {
    return colors.warning;
  }
  return colors.accent;
}