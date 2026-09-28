import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meters_controller.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_columns_sheet.dart';
import 'widgets/utilities_list_enums.dart';
import 'widgets/utilities_meter_card.dart';
import 'widgets/utilities_sort_sheet.dart';
import 'widgets/utilities_table_view.dart';

const _allMeterTypes = <MeterType>{
  MeterType.electricity,
  MeterType.gas,
  MeterType.water,
  MeterType.heating,
  MeterType.heat,
  MeterType.solar,
  MeterType.other,
};

const _typeQueryParam = 'type';
const _searchQueryParam = 'q';

enum UtilitiesViewMode { list, grid, table }

class UtilitiesDashboardScreen extends ConsumerStatefulWidget {
  const UtilitiesDashboardScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  ConsumerState<UtilitiesDashboardScreen> createState() =>
      _UtilitiesDashboardScreenState();
}

class _UtilitiesDashboardScreenState
    extends ConsumerState<UtilitiesDashboardScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  Timer? _searchDebounce;
  Set<MeterType> _selectedTypes = const <MeterType>{};
  String _searchQuery = '';
  UtilitiesViewMode _viewMode = UtilitiesViewMode.grid;
  Set<UtilitiesTableColumn> _visibleColumns = UtilitiesTableColumn.values
      .toSet();
  UtilitiesSortKey _sortKey = UtilitiesSortKey.name;
  bool _sortAsc = true;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    _loadUiPrefs();
    WidgetsBinding.instance.addPostFrameCallback((_) => _hydrateFromRoute());
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keyUtilitiesViewMode);
    final cols = await prefs.getString(Env.keyUtilitiesVisibleColumns);
    if (!mounted) return;
    setState(() {
      if (mode != null) {
        _viewMode = UtilitiesViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => UtilitiesViewMode.grid,
        );
      }
      if (cols != null) {
        final parsed = cols
            .split(',')
            .map((s) {
              try {
                return UtilitiesTableColumn.values.byName(s);
              } catch (_) {
                return null;
              }
            })
            .whereType<UtilitiesTableColumn>()
            .toSet();
        if (parsed.isNotEmpty) {
          _visibleColumns = parsed;
        }
      }
    });
  }

  Future<void> _saveViewMode(UtilitiesViewMode mode) async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    await prefs.setString(Env.keyUtilitiesViewMode, mode.name);
  }

  void _showColumnsSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => UtilitiesColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (newCols) async {
          setState(() {
            _visibleColumns = newCols;
          });
          final prefs = ref.read(serverPreferencesStoreProvider);
          await prefs.setString(
            Env.keyUtilitiesVisibleColumns,
            newCols.map((e) => e.name).join(','),
          );
        },
      ),
    );
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _hydrateFromRoute();
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchFocusNode.dispose();
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _hydrateFromRoute() {
    if (!mounted) return;
    final uri = GoRouterState.of(context).uri;
    final queryTypes = (uri.queryParameters[_typeQueryParam] ?? '')
        .split(',')
        .where((s) => s.isNotEmpty)
        .map(_typeFromKey)
        .whereType<MeterType>()
        .toSet();
    final querySearch = uri.queryParameters[_searchQueryParam] ?? '';
    if (querySearch != _searchController.text) {
      _searchController.value = TextEditingValue(
        text: querySearch,
        selection: TextSelection.collapsed(offset: querySearch.length),
      );
    }
    _searchQuery = querySearch;
    _selectedTypes = queryTypes;
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _searchQuery = value);
      _syncQueryParams(search: value);
    });
  }

  void _toggleType(MeterType type) {
    final next = {..._selectedTypes};
    if (next.contains(type)) {
      next.remove(type);
    } else {
      next.add(type);
    }
    setState(() => _selectedTypes = next);
    _syncQueryParams();
  }

  void _clearFilters() {
    _searchDebounce?.cancel();
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedTypes = const <MeterType>{};
    });
    _syncQueryParams(search: '', types: const <MeterType>{});
  }

  void _focusSearch() => _searchFocusNode.requestFocus();

  void _clearOrDismissSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      _onSearchChanged('');
      return;
    }
    _searchFocusNode.unfocus();
  }

  void _syncQueryParams({String? search, Set<MeterType>? types}) {
    if (!mounted) return;
    final router = GoRouter.of(context);
    final location = GoRouterState.of(context).uri;
    final params = Map<String, String>.from(location.queryParameters);

    final nextSearch = search ?? _searchQuery;
    final nextTypes = types ?? _selectedTypes;

    if (nextSearch.isEmpty) {
      params.remove(_searchQueryParam);
    } else {
      params[_searchQueryParam] = nextSearch;
    }
    if (nextTypes.isEmpty) {
      params.remove(_typeQueryParam);
    } else {
      params[_typeQueryParam] = nextTypes.map(_typeKey).join(',');
    }
    final nextLocation = location.replace(queryParameters: params);
    if (nextLocation.toString() == location.toString()) return;
    router.replace(nextLocation.toString());
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(title: Text(l10n.utilitiesTitle));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final metersState = ref.watch(utilitiesMetersControllerProvider);
    final controller = ref.read(utilitiesMetersControllerProvider.notifier);

    if (metersState.status == UtilitiesMetersStatus.loading &&
        metersState.meters.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesTitle)),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: _buildScrollableSingle(
              _buildLoadingSkeleton(context, colors),
            ),
          ),
        ),
      );
    }

    if (metersState.status == UtilitiesMetersStatus.failure &&
        metersState.meters.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesTitle)),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: _buildScrollableSingle(
              ErrorView(
                message: l10n.utilitiesErrorState,
                retryLabel: l10n.retry,
                onRetry: controller.load,
              ),
            ),
          ),
        ),
      );
    }

    if (metersState.status == UtilitiesMetersStatus.empty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.utilitiesTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: _buildScrollableSingle(
              EmptyStateView(
                icon: Icons.electrical_services_outlined,
                title: l10n.utilitiesEmptyHeading,
                subtitle: l10n.utilitiesEmptyBody,
                action: FilledButton(
                  onPressed: () => context.push(Routes.metersCreate_),
                  child: Text(l10n.utilitiesEmptyCta),
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: _buildFab(context, l10n, colors),
      );
    }

    if (metersState.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.utilitiesRefreshError)));
        controller.clearBackgroundError();
      });
    }

    final filtered = _filterMeters(metersState.meters, metersState, l10n);

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: _buildFab(context, l10n, colors),
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(LogicalKeyboardKey.keyF, control: true):
                  _focusSearch,
              const SingleActivator(LogicalKeyboardKey.escape):
                  _clearOrDismissSearch,
            },
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final breakpoint = constraints.breakpoint;
                  final hPad = switch (breakpoint) {
                    LayoutBreakpoint.compact => HoomiOneUi.minimumSideMargin,
                    LayoutBreakpoint.medium => HoomiSpacing.lg,
                    LayoutBreakpoint.expanded => HoomiSpacing.xl,
                  };

                  return CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: HoomiOneUiSliverContent(
                          maxWidth: HoomiOneUi.defaultMaxContentWidth,
                          padding: EdgeInsets.zero,
                          // When optional app bar support is enabled, hide this
                          // page header so the title remains single-source.
                          child: HoomiOneUiViewingHeader(
                            title: l10n.utilitiesTitle,
                            subtitle: l10n.utilitiesDashboardSubtitle,
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            hPad,
                            HoomiSpacing.sm,
                            hPad,
                            0,
                          ),
                          child: HoomiOneUiFocusBlock(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.md,
                              vertical: HoomiSpacing.sm,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    focusNode: _searchFocusNode,
                                    onChanged: _onSearchChanged,
                                    textInputAction: TextInputAction.search,
                                    decoration: InputDecoration(
                                      hintText: l10n.utilitiesSearchHint,
                                      prefixIcon: const Icon(
                                        Icons.search_outlined,
                                      ),
                                      suffixIcon:
                                          _searchFocusNode.hasFocus ||
                                              _searchQuery.isNotEmpty
                                          ? IconButton(
                                              icon: const Icon(Icons.clear),
                                              onPressed: () {
                                                if (_searchQuery.isNotEmpty) {
                                                  _searchController.clear();
                                                  _onSearchChanged('');
                                                } else {
                                                  _searchFocusNode.unfocus();
                                                }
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
                                            horizontal: HoomiSpacing.sm,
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
                                                    tooltip: l10n
                                                        .utilitiesFilterTooltip,
                                                    onPressed: () =>
                                                        _showFilterSheet(
                                                          context,
                                                        ),
                                                  ),
                                                  if (_selectedTypes.isNotEmpty)
                                                    Positioned(
                                                      top: 8,
                                                      right: 8,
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
                                                            '${_selectedTypes.length}',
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
                                                tooltip: l10n.utilitiesSortBy,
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
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: hPad,
                            vertical: HoomiSpacing.sm,
                          ),
                          child: Row(
                            children: [
                              HoomiViewToggle<UtilitiesViewMode>(
                                options: [
                                  HoomiViewOption(
                                    value: UtilitiesViewMode.list,
                                    icon: Icons.format_list_bulleted,
                                    label: l10n.utilitiesViewList,
                                  ),
                                  HoomiViewOption(
                                    value: UtilitiesViewMode.grid,
                                    icon: Icons.grid_view_outlined,
                                    label: l10n.utilitiesViewGrid,
                                  ),
                                  HoomiViewOption(
                                    value: UtilitiesViewMode.table,
                                    icon: Icons.table_chart_outlined,
                                    label: l10n.utilitiesViewTable,
                                  ),
                                ],
                                selected: _viewMode,
                                showLabels:
                                    constraints.maxWidth >= 840 &&
                                    !HoomiOneUi.isLargeText(context),
                                onChanged: (v) {
                                  setState(() => _viewMode = v);
                                  _saveViewMode(v);
                                },
                              ),
                              const Spacer(),
                              if (_viewMode == UtilitiesViewMode.table)
                                ActionChip(
                                  onPressed: _showColumnsSheet,
                                  label: Text(l10n.columns),
                                  avatar: const Icon(
                                    Icons.view_column_outlined,
                                    size: 18,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      if (filtered.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: _buildNoMatchesState(context, l10n, colors),
                        )
                      else if (_viewMode == UtilitiesViewMode.grid)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            hPad,
                            HoomiSpacing.xs,
                            hPad,
                            0,
                          ),
                          sliver: SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 400,
                                  mainAxisExtent:
                                      HoomiOneUi.isLargeText(context)
                                      ? 200
                                      : 130,
                                  mainAxisSpacing: HoomiSpacing.sm,
                                  crossAxisSpacing: HoomiSpacing.sm,
                                ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => _buildCard(
                                context,
                                filtered[index],
                                metersState,
                              ),
                              childCount: filtered.length,
                            ),
                          ),
                        )
                      else if (_viewMode == UtilitiesViewMode.list)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            hPad,
                            HoomiSpacing.xs,
                            hPad,
                            0,
                          ),
                          sliver: SliverList.separated(
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: HoomiSpacing.sm),
                            itemBuilder: (context, index) => _buildCard(
                              context,
                              filtered[index],
                              metersState,
                            ),
                          ),
                        )
                      else
                        SliverToBoxAdapter(
                          child: UtilitiesTableView(
                            meters: filtered,
                            state: metersState,
                            visibleColumns: _visibleColumns,
                            onTap: (id) =>
                                context.push(Routes.meterDetail_(id: id)),
                          ),
                        ),
                      const SliverPadding(
                        padding: EdgeInsets.only(bottom: HoomiSpacing.xl2),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    MeterOut meter,
    UtilitiesMetersState state,
  ) {
    final stats = state.meterStatsById[meter.id];
    final statsLoading =
        state.isLoadingStats && (stats == null || stats.costToDate.total == 0);
    return UtilitiesMeterCard(
      meter: meter,
      stats: stats,
      statsLoading: statsLoading,
      onTap: () => context.push(Routes.meterDetail_(id: meter.id)),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.utilitiesFilterByType,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                StatefulBuilder(
                  builder: (context, setStateSheet) {
                    return Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: _allMeterTypes.map((type) {
                        final selected = _selectedTypes.contains(type);
                        return FilterChip(
                          selected: selected,
                          showCheckmark: false,
                          avatar: Icon(
                            meterTypeIcon(type),
                            size: 16,
                            color: selected
                                ? colors.accentInk
                                : meterTypeColor(colors, type),
                          ),
                          label: Text(meterTypeLabel(l10n, type)),
                          onSelected: (_) {
                            _toggleType(type);
                            setStateSheet(() {});
                          },
                          selectedColor: colors.accent,
                          backgroundColor: colors.surface,
                          labelStyle: TextStyle(
                            color: selected ? colors.accentInk : colors.ink,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusXl,
                            ),
                            side: BorderSide(
                              color: selected
                                  ? colors.accent
                                  : colors.hairlineSoft,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
                const SizedBox(height: HoomiSpacing.xl),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showSortSheet() async {
    final picked =
        await showModalBottomSheet<({UtilitiesSortKey key, bool asc})>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          builder: (_) =>
              UtilitiesSortSheet(currentKey: _sortKey, currentAsc: _sortAsc),
        );
    if (picked != null) {
      setState(() {
        _sortKey = picked.key;
        _sortAsc = picked.asc;
      });
    }
  }

  Widget _buildNoMatchesState(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return EmptyStateView(
      icon: Icons.search_off_outlined,
      title: l10n.utilitiesNoMatchesTitle,
      subtitle: l10n.utilitiesNoMatchesBody,
      action: OutlinedButton.icon(
        onPressed: _clearFilters,
        icon: const Icon(Icons.filter_alt_off_outlined),
        label: Text(l10n.utilitiesClearFilters),
      ),
    );
  }

  Widget _buildScrollableSingle(Widget child) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: child,
        ),
      ),
    );
  }

  Widget _buildLoadingSkeleton(BuildContext context, HoomiColors colors) {
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: [
          for (var i = 0; i < 3; i++)
            SizedBox(
              width: 380,
              height: 120,
              child: _CardSkeleton(colors: colors),
            ),
        ],
      ),
    );
  }

  Widget _buildFab(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return FloatingActionButton(
      heroTag: null,
      tooltip: l10n.utilitiesAddMeterTooltip,
      backgroundColor: colors.accent,
      foregroundColor: colors.accentInk,
      onPressed: () => context.push(Routes.metersCreate_),
      child: const Icon(Icons.add),
    );
  }

  List<MeterOut> _filterMeters(
    List<MeterOut> meters,
    UtilitiesMetersState state,
    AppLocalizations l10n,
  ) {
    final query = _searchQuery.trim().toLowerCase();
    var list = meters.where((m) {
      if (_selectedTypes.isNotEmpty && !_selectedTypes.contains(m.type)) {
        return false;
      }
      if (query.isEmpty) return true;
      return m.name.toLowerCase().contains(query);
    }).toList();

    list.sort((a, b) {
      int cmp;
      switch (_sortKey) {
        case UtilitiesSortKey.name:
          cmp = a.name.compareTo(b.name);
          break;
        case UtilitiesSortKey.type:
          final aType = meterTypeLabel(l10n, a.type);
          final bType = meterTypeLabel(l10n, b.type);
          cmp = aType.compareTo(bType);
          break;
        case UtilitiesSortKey.consumed:
          final aStats = state.meterStatsById[a.id];
          final bStats = state.meterStatsById[b.id];
          final aVal = aStats?.consumed ?? 0.0;
          final bVal = bStats?.consumed ?? 0.0;
          cmp = aVal.compareTo(bVal);
          break;
        case UtilitiesSortKey.cost:
          final aStats = state.meterStatsById[a.id];
          final bStats = state.meterStatsById[b.id];
          final aVal = aStats?.costToDate.total ?? 0.0;
          final bVal = bStats?.costToDate.total ?? 0.0;
          cmp = aVal.compareTo(bVal);
          break;
        case UtilitiesSortKey.balance:
          final aStats = state.meterStatsById[a.id];
          final bStats = state.meterStatsById[b.id];
          final aVal = aStats?.balance ?? 0.0;
          final bVal = bStats?.balance ?? 0.0;
          cmp = aVal.compareTo(bVal);
          break;
      }
      return _sortAsc ? cmp : -cmp;
    });

    return list;
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton({required this.colors});
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final base = colors.hairlineSoft;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft, width: 1),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: base),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 140, height: 12, color: base),
                const SizedBox(height: HoomiSpacing.sm),
                Container(width: 90, height: 10, color: base),
                const SizedBox(height: HoomiSpacing.xs),
                Container(width: double.infinity, height: 10, color: base),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _typeKey(MeterType type) => switch (type) {
  MeterType.electricity => 'electricity',
  MeterType.gas => 'gas',
  MeterType.water => 'water',
  MeterType.heating => 'heating',
  MeterType.heat => 'heat',
  MeterType.solar => 'solar',
  MeterType.other => 'other',
};

MeterType? _typeFromKey(String key) {
  for (final type in _allMeterTypes) {
    if (_typeKey(type) == key) return type;
  }
  return null;
}
