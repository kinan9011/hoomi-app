import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/utilities_meters_controller.dart';
import '../models/utilities_models.dart';
import 'utilities_meter_detail_screen.dart';
import 'widgets/utilities_columns_sheet.dart';
import 'widgets/utilities_list_enums.dart';
import 'widgets/utilities_meter_card.dart';
import 'widgets/utilities_reading_form_sheet.dart';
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
    final l10n = AppLocalizations.of(context)!;
    showGlassSheet<void>(
      context,
      title: l10n.columns,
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

  /// Opens the reading sheet for [meter] (the dashboard's meters can be
  /// switched in the sheet) and refreshes the cards after a save.
  Future<void> _addReading(MeterOut meter, List<MeterOut> meters) async {
    final saved = await showUtilitiesReadingSheet(
      context,
      meterId: meter.id,
      meters: meters,
    );
    if (saved != true || !mounted) return;
    ref.invalidate(meterStatsProvider);
    unawaited(ref.read(utilitiesMetersControllerProvider.notifier).refresh());
  }

  /// Stats, contracts and devices are per meter: with one meter go straight
  /// there, otherwise ask which meter first.
  Future<void> _openForMeter(
    List<MeterOut> meters,
    String Function(String id) route,
  ) async {
    if (meters.isEmpty) return;
    var id = meters.first.id;
    if (meters.length > 1) {
      final l10n = AppLocalizations.of(context)!;
      final picked = await showGlassSheet<String>(
        context,
        title: l10n.utilitiesMeterPickerTitle,
        builder: (ctx) => GlassList(
          children: [
            for (final m in meters)
              HRow(
                leading: MeterThumb(meter: m, size: 40),
                title: Text(m.name),
                subtitle: Text(meterTypeLabel(l10n, m.type)),
                trailing: Icon(Icons.chevron_right, color: ctx.glass.inkMuted),
                onTap: () => Navigator.of(ctx).pop(m.id),
              ),
          ],
        ),
      );
      if (picked == null) return;
      id = picked;
    }
    if (!mounted) return;
    context.push(route(id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final metersState = ref.watch(utilitiesMetersControllerProvider);
    final controller = ref.read(utilitiesMetersControllerProvider.notifier);

    if (metersState.status == UtilitiesMetersStatus.loading &&
        metersState.meters.isEmpty) {
      return _frame(
        onRefresh: _refresh,
        child: _scrollableSingle(_buildLoadingSkeleton()),
      );
    }

    if (metersState.status == UtilitiesMetersStatus.failure &&
        metersState.meters.isEmpty) {
      return _frame(
        onRefresh: _refresh,
        child: _scrollableSingle(
          ErrorView(
            message: l10n.utilitiesErrorState,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    if (metersState.status == UtilitiesMetersStatus.empty) {
      return _frame(
        onRefresh: _refresh,
        child: _scrollableSingle(
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _Header(
                  meters: const [],
                  onAddMeter: () => context.push(Routes.metersCreate_),
                  onOpen: _openForMeter,
                ),
              ),
              EmptyStateView(
                icon: Icons.electrical_services_outlined,
                title: l10n.utilitiesEmptyHeading,
                subtitle: l10n.utilitiesEmptyBody,
                action: HButton(
                  icon: Icons.add_rounded,
                  label: l10n.utilitiesEmptyCta,
                  onPressed: () => context.push(Routes.metersCreate_),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (metersState.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        showHToast(
          context,
          l10n.utilitiesRefreshError,
          icon: Icons.cloud_off_outlined,
        );
        controller.clearBackgroundError();
      });
    }

    final filtered = _filterMeters(metersState.meters, metersState, l10n);
    final meters = metersState.meters;

    return _frame(
      onRefresh: _refresh,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.keyF, control: true):
              _focusSearch,
          const SingleActivator(LogicalKeyboardKey.escape):
              _clearOrDismissSearch,
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            // GlassScreen gutters: 16 on phones; 32+ and centred at 1120.
            final side = width >= 900
                ? math.max(32.0, (width - GlassScreen.maxContentWidth) / 2)
                : 16.0;
            final Widget content;
            if (filtered.isEmpty) {
              content = _buildNoMatchesState(l10n);
            } else if (_viewMode == UtilitiesViewMode.grid) {
              content = _CardGrid(
                children: [
                  for (final m in filtered)
                    UtilitiesMeterTile(
                      key: ValueKey(m.id),
                      meter: m,
                      stats: metersState.meterStatsById[m.id],
                      statsLoading: _statsLoading(metersState, m),
                      onTap: () => context.push(Routes.meterDetail_(id: m.id)),
                      onAddReading: () => _addReading(m, meters),
                    ),
                ],
              );
            } else if (_viewMode == UtilitiesViewMode.list) {
              content = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < filtered.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _buildCard(context, filtered[i], metersState),
                  ],
                ],
              );
            } else {
              content = UtilitiesTableView(
                meters: filtered,
                state: metersState,
                visibleColumns: _visibleColumns,
                onTap: (id) => context.push(Routes.meterDetail_(id: id)),
              );
            }

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              // Bottom inset keeps the last card clear of the bar.
              padding: EdgeInsetsDirectional.fromSTEB(side, 4, side, 40),
              children: [
                _Header(
                  meters: meters,
                  onAddMeter: () => context.push(Routes.metersCreate_),
                  onOpen: _openForMeter,
                ),
                Row(
                  children: [
                    Expanded(
                      child: _SearchField(
                        controller: _searchController,
                        focusNode: _searchFocusNode,
                        hint: l10n.utilitiesSearchHint,
                        onChanged: _onSearchChanged,
                      ),
                    ),
                    const SizedBox(width: 6),
                    HIconButton(
                      icon: Icons.tune_rounded,
                      label: l10n.utilitiesFilterTooltip,
                      size: 48,
                      badgeCount: _selectedTypes.isEmpty
                          ? null
                          : _selectedTypes.length,
                      onPressed: () => _showFilterSheet(context),
                    ),
                    HIconButton(
                      icon: Icons.swap_vert_rounded,
                      label: l10n.utilitiesSortBy,
                      size: 48,
                      onPressed: _showSortSheet,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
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
                          width >= 840 && !HoomiOneUi.isLargeText(context),
                      onChanged: (v) {
                        setState(() => _viewMode = v);
                        _saveViewMode(v);
                      },
                    ),
                    if (_viewMode == UtilitiesViewMode.table)
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Center(
                          widthFactor: 1,
                          child: HChip(
                            icon: Icons.view_column_outlined,
                            label: l10n.columns,
                            onTap: _showColumnsSheet,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                content,
              ],
            );
          },
        ),
      ),
    );
  }

  /// Transparent scaffold + fold-aware pane + pull-to-refresh around every
  /// state. The shell draws the top bar at this branch root.
  Widget _frame({
    required Future<void> Function() onRefresh,
    required Widget child,
  }) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar
          ? shellTopBar(context, actions: const [])
          : null,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: RefreshIndicator(onRefresh: onRefresh, child: child),
        ),
      ),
    );
  }

  /// Pull-to-refresh: the meter list and the cards' monthly stats (change %
  /// and bars).
  Future<void> _refresh() {
    ref.invalidate(meterStatsProvider);
    return ref.read(utilitiesMetersControllerProvider.notifier).refresh();
  }

  bool _statsLoading(UtilitiesMetersState state, MeterOut meter) {
    final stats = state.meterStatsById[meter.id];
    return state.isLoadingStats &&
        (stats == null || stats.costToDate.total == 0);
  }

  Widget _buildCard(
    BuildContext context,
    MeterOut meter,
    UtilitiesMetersState state,
  ) {
    return UtilitiesMeterCard(
      meter: meter,
      stats: state.meterStatsById[meter.id],
      statsLoading: _statsLoading(state, meter),
      onTap: () => context.push(Routes.meterDetail_(id: meter.id)),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await showGlassSheet<void>(
      context,
      title: l10n.utilitiesFilterByType,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateSheet) {
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in _allMeterTypes)
                HChip(
                  icon: meterTypeIcon(type),
                  label: meterTypeLabel(l10n, type),
                  selected: _selectedTypes.contains(type),
                  onTap: () {
                    _toggleType(type);
                    setStateSheet(() {});
                  },
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final picked = await showGlassSheet<({UtilitiesSortKey key, bool asc})>(
      context,
      title: AppLocalizations.of(context)!.utilitiesSortBy,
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

  Widget _buildNoMatchesState(AppLocalizations l10n) {
    return EmptyStateView(
      icon: Icons.search_off_outlined,
      title: l10n.utilitiesNoMatchesTitle,
      subtitle: l10n.utilitiesNoMatchesBody,
      action: HButton.tonal(
        icon: Icons.filter_alt_off_outlined,
        label: l10n.utilitiesClearFilters,
        onPressed: _clearFilters,
      ),
    );
  }

  Widget _scrollableSingle(Widget child) {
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

  Widget _buildLoadingSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (var i = 0; i < 3; i++)
            const SizedBox(width: 380, height: 120, child: _CardSkeleton()),
        ],
      ),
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

/// `BigTitle` plus the design's top-bar icons (stats, contracts, devices,
/// add meter); the shell owns the bar at this root. On phones the buttons
/// sit above the title so it keeps its width.
class _Header extends StatelessWidget {
  const _Header({
    required this.meters,
    required this.onAddMeter,
    required this.onOpen,
  });

  final List<MeterOut> meters;
  final VoidCallback onAddMeter;
  final void Function(List<MeterOut>, String Function(String id)) onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = BigTitle(
      title: l10n.utilitiesTitle,
      subtitle: l10n.utilitiesDashboardSubtitle,
      module: HoomiModule.utilities,
    );
    final buttons = Wrap(
      alignment: WrapAlignment.end,
      children: [
        if (meters.isNotEmpty)
          for (final (icon, label, route) in [
            (
              Icons.insights_rounded,
              l10n.utilitiesStatsSectionTitle,
              (String id) => Routes.meterStats_(id: id),
            ),
            (
              Icons.description_outlined,
              l10n.utilitiesContractsTitle,
              (String id) => Routes.meterContracts_(id: id),
            ),
            (
              Icons.devices_other_rounded,
              l10n.utilitiesDevicesTitle,
              (String id) => Routes.meterDevices_(id: id),
            ),
          ])
            HIconButton(
              icon: icon,
              label: label,
              size: 48,
              onPressed: () => onOpen(meters, route),
            ),
        HIconButton(
          icon: Icons.add_rounded,
          label: l10n.utilitiesAddMeterTooltip,
          accent: true,
          size: 48,
          onPressed: onAddMeter,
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
          spacing: 4.0,
          children: [
            Expanded(child: title),
            buttons,
          ],
        );
      },
    );
  }
}

/// Search pill in the `HField` look; a plain [TextField] so Ctrl+F can
/// focus it through [focusNode].
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.hint,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 4, 0),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 22, color: g.inkMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: hText(context, 16),
              cursorColor: g.accent,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                hintText: hint,
                hintStyle: hText(
                  context,
                  16,
                  color: g.ink.withValues(alpha: 0.55),
                ),
              ),
            ),
          ),
          ListenableBuilder(
            listenable: Listenable.merge([controller, focusNode]),
            builder: (context, _) {
              if (controller.text.isEmpty && !focusNode.hasFocus) {
                return const SizedBox(width: 8);
              }
              return IconButton(
                tooltip: AppLocalizations.of(context)!.commonClear,
                icon: Icon(Icons.cancel_rounded, size: 20, color: g.inkMuted),
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    controller.clear();
                    onChanged('');
                  } else {
                    focusNode.unfocus();
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

/// 1 column on phones, 2 from 568, 3 from 860 (design `useCols(1, 3)`).
class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 860
            ? 3
            : width >= 568
            ? 2
            : 1;
        const gap = 12.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i += cols) ...[
              if (i > 0) const SizedBox(height: gap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var j = i; j < i + cols; j++) ...[
                    if (j > i) const SizedBox(width: gap),
                    Expanded(
                      child: j < children.length
                          ? children[j]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    final base = context.glass.field;
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: base,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 140, height: 12, color: base),
                const SizedBox(height: 8),
                Container(width: 90, height: 10, color: base),
                const SizedBox(height: 6),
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
