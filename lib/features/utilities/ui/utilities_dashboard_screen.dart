import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meters_controller.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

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
  const UtilitiesDashboardScreen({super.key});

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

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _hydrateFromRoute());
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

    final filtered = _filterMeters(metersState.meters);

    return Scaffold(
      floatingActionButton: _buildFab(context, l10n, colors),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final hPad = switch (breakpoint) {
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
                      l10n.utilitiesTitle,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      IconButton(
                        tooltip: l10n.utilitiesRefreshAction,
                        icon: const Icon(Icons.refresh),
                        onPressed: controller.refresh,
                      ),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        hPad,
                        HoomiSpacing.sm,
                        hPad,
                        0,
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
                                prefixIcon: const Icon(Icons.search_outlined),
                                suffixIcon: _searchFocusNode.hasFocus || _searchQuery.isNotEmpty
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
                                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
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
                                    physics: const NeverScrollableScrollPhysics(),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.tune_outlined),
                                              tooltip: l10n.utilitiesFilterTooltip,
                                              onPressed: () => _showFilterSheet(context),
                                            ),
                                            if (_selectedTypes.isNotEmpty)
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
                                                      '${_selectedTypes.length}',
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
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: HoomiSpacing.sm),
                      child: Row(
                        children: [
                          _ViewToggle(
                            viewMode: _viewMode,
                            onChanged: (v) => setState(() => _viewMode = v),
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
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 400,
                              mainAxisExtent: 130,
                              mainAxisSpacing: HoomiSpacing.sm,
                              crossAxisSpacing: HoomiSpacing.sm,
                            ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              _buildCard(context, filtered[index], metersState),
                          childCount: filtered.length,
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(hPad, HoomiSpacing.xs, hPad, 0),
                      sliver: SliverList.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
                        itemBuilder: (context, index) => _buildCard(context, filtered[index], metersState),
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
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
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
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
                            color: selected ? colors.accentInk : meterTypeColor(colors, type),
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
                            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                            side: BorderSide(
                              color: selected ? colors.accent : colors.hairlineSoft,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }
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
    // Basic sort placeholder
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
      tooltip: l10n.utilitiesAddMeterTooltip,
      backgroundColor: colors.accent,
      foregroundColor: colors.accentInk,
      onPressed: () => context.push(Routes.metersCreate_),
      child: const Icon(Icons.add),
    );
  }

  List<MeterOut> _filterMeters(List<MeterOut> meters) {
    final query = _searchQuery.trim().toLowerCase();
    return meters
        .where((m) {
          if (_selectedTypes.isNotEmpty && !_selectedTypes.contains(m.type)) {
            return false;
          }
          if (query.isEmpty) return true;
          return m.name.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.viewMode, required this.onChanged});

  final UtilitiesViewMode viewMode;
  final ValueChanged<UtilitiesViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<UtilitiesViewMode>(
      segments: const [
        ButtonSegment(
          value: UtilitiesViewMode.list,
          icon: Icon(Icons.format_list_bulleted),
        ),
        ButtonSegment(
          value: UtilitiesViewMode.grid,
          icon: Icon(Icons.grid_view_outlined),
        ),
        ButtonSegment(
          value: UtilitiesViewMode.table,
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
