import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/subscription_card.dart';
import 'widgets/subscription_columns_sheet.dart';
import 'widgets/subscription_filter_sheet.dart';
import 'widgets/subscription_grid_card.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_sort_sheet.dart';
import 'widgets/subscription_table_view.dart';

class SubscriptionTrackerListScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerListScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<SubscriptionTrackerListScreen> createState() =>
      _SubscriptionTrackerListScreenState();
}

class _SubscriptionTrackerListScreenState
    extends ConsumerState<SubscriptionTrackerListScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  SubscriptionViewMode _viewMode = SubscriptionViewMode.list;
  Set<SubscriptionTableColumn> _visibleColumns = SubscriptionTableColumn.values
      .toSet();
  SubscriptionSortKey _sortKey = SubscriptionSortKey.nextBilling;
  bool _sortAsc = true;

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
    final mode = await prefs.getString(Env.keySubscriptionViewMode);
    final cols = await prefs.getString(Env.keySubscriptionVisibleColumns);
    if (!mounted) return;
    setState(() {
      if (mode != null) {
        _viewMode = SubscriptionViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => SubscriptionViewMode.list,
        );
      }
      if (cols != null) {
        final parsed = cols
            .split(',')
            .map((s) {
              try {
                return SubscriptionTableColumn.values.byName(s);
              } catch (_) {
                return null;
              }
            })
            .whereType<SubscriptionTableColumn>()
            .toSet();
        if (parsed.isNotEmpty) {
          _visibleColumns = parsed;
        }
      }
    });
  }

  Future<void> _saveViewMode(SubscriptionViewMode mode) async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    await prefs.setString(Env.keySubscriptionViewMode, mode.name);
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref
        .read(subscriptionTrackerListControllerProvider.notifier)
        .setSearchQuery(value);
    setState(() {});
  }

  void _clearFilters() {
    _searchController.clear();
    ref.read(subscriptionTrackerListControllerProvider.notifier)
      ..setSearchQuery('')
      ..applyFilters(category: null, active: null, pausedOnly: false);
    setState(() {});
  }

  Future<void> _showFilterSheet() async {
    final state = ref.read(subscriptionTrackerListControllerProvider);
    final notifier = ref.read(
      subscriptionTrackerListControllerProvider.notifier,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SubscriptionFilterSheet(
        initialCategory: state.categoryFilter,
        initialActive: state.activeFilter,
        initialPausedOnly: state.pausedOnly,
        onApply: ({category, active, pausedOnly, from, to}) {
          // Date filters are intentionally not shown here because the list
          // controller has no date-range contract.
          notifier.applyFilters(
            category: category,
            active: active,
            pausedOnly: pausedOnly,
          );
        },
      ),
    );
  }

  Future<void> _showSortSheet() async {
    final picked =
        await showModalBottomSheet<({SubscriptionSortKey key, bool asc})>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          builder: (_) =>
              SubscriptionSortSheet(currentKey: _sortKey, currentAsc: _sortAsc),
        );
    if (picked != null) {
      setState(() {
        _sortKey = picked.key;
        _sortAsc = picked.asc;
      });
    }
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
      builder: (_) => SubscriptionColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (newCols) async {
          setState(() {
            _visibleColumns = newCols;
          });
          final prefs = ref.read(serverPreferencesStoreProvider);
          await prefs.setString(
            Env.keySubscriptionVisibleColumns,
            newCols.map((e) => e.name).join(','),
          );
        },
      ),
    );
  }

  List<TrackedSubscriptionOut> _sorted(List<TrackedSubscriptionOut> items) {
    final list = List<TrackedSubscriptionOut>.from(items);
    list.sort((a, b) {
      int cmp;
      switch (_sortKey) {
        case SubscriptionSortKey.name:
          cmp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
          break;
        case SubscriptionSortKey.category:
          cmp = a.category.compareTo(b.category);
          break;
        case SubscriptionSortKey.amount:
          cmp = a.amount.compareTo(b.amount);
          break;
        case SubscriptionSortKey.nextBilling:
          cmp = a.nextBilling.compareTo(b.nextBilling);
          break;
        case SubscriptionSortKey.status:
          final aStatus = a.cancelledAt != null ? 2 : (a.isPaused ? 1 : 0);
          final bStatus = b.cancelledAt != null ? 2 : (b.isPaused ? 1 : 0);
          cmp = aStatus.compareTo(bStatus);
          break;
      }
      return _sortAsc ? cmp : -cmp;
    });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(subscriptionTrackerListControllerProvider);
    final controller = ref.read(
      subscriptionTrackerListControllerProvider.notifier,
    );
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == SubscriptionTrackerListStatus.loading &&
        state.allSubscriptions.isEmpty) {
      return Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        appBar: AppBar(
          title: Text(l10n.subTrackerAllSubscriptions),
          backgroundColor: colors.bgRaised,
        ),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: _buildScrollableSingle(
                _buildLoadingSkeleton(context, colors),
              ),
            ),
          ),
        ),
      );
    }

    if (state.status == SubscriptionTrackerListStatus.failure &&
        state.allSubscriptions.isEmpty) {
      return Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        appBar: AppBar(
          title: Text(l10n.subTrackerAllSubscriptions),
          backgroundColor: colors.bgRaised,
        ),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: _buildScrollableSingle(
                ErrorView(
                  message: l10n.subTrackerErrorList,
                  retryLabel: l10n.retry,
                  onRetry: controller.load,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final hasActiveFilters =
        state.categoryFilter != null ||
        state.activeFilter != null ||
        state.pausedOnly ||
        state.searchQuery.isNotEmpty;

    if (state.status == SubscriptionTrackerListStatus.empty &&
        state.allSubscriptions.isEmpty &&
        !hasActiveFilters) {
      return Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        appBar: AppBar(
          title: Text(l10n.subTrackerAllSubscriptions),
          backgroundColor: colors.bgRaised,
        ),
        body: HoomiFoldAwarePane(
          child: SafeArea(
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: _buildScrollableSingle(
                EmptyStateView(
                  icon: Icons.receipt_long_outlined,
                  title: l10n.subTrackerNoSubscriptions,
                  subtitle: l10n.subTrackerEmptyBodyList,
                  action: FilledButton(
                    onPressed: () =>
                        context.push(Routes.subscriptionTrackerCreate_),
                    child: Text(l10n.subTrackerAddSubscription),
                  ),
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: _buildFab(context, l10n, colors),
      );
    }

    final activeFilterCount = [
      state.categoryFilter != null,
      state.activeFilter != null,
      state.pausedOnly,
    ].where((v) => v).length;

    final sorted = _sorted(state.filteredSubscriptions);

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(
        title: Text(l10n.subTrackerAllSubscriptions),
        backgroundColor: colors.bgRaised,
      ),
      floatingActionButton: _buildFab(context, l10n, colors),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final portrait =
                    MediaQuery.sizeOf(context).height >=
                    MediaQuery.sizeOf(context).width;
                final targetWidth = (width * (portrait ? 0.90 : 0.75)).clamp(
                  0,
                  HoomiOneUi.defaultMaxContentWidth,
                );
                final hPad = width < 600
                    ? HoomiOneUi.minimumSideMargin
                    : ((width - targetWidth) / 2).clamp(
                        HoomiOneUi.minimumSideMargin,
                        double.infinity,
                      );

                return CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (state.error != null)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            hPad,
                            HoomiSpacing.sm,
                            hPad,
                            0,
                          ),
                          child: HoomiInlineErrorBanner(
                            message: l10n.subTrackerErrorList,
                            retryLabel: l10n.retry,
                            onRetry: controller.load,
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
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                focusNode: _searchFocusNode,
                                onChanged: _onSearchChanged,
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  hintText: l10n.subTrackerSearchHint,
                                  prefixIcon: const Icon(Icons.search_outlined),
                                  suffixIcon:
                                      _searchFocusNode.hasFocus ||
                                          _searchController.text.isNotEmpty
                                      ? IconButton(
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
                                                    .subTrackerFilterTooltip,
                                                onPressed: () =>
                                                    _showFilterSheet(),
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
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color:
                                                              colors.accentInk,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.swap_vert),
                                            tooltip: l10n.subTrackerSortBy,
                                            onPressed: _showSortSheet,
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.import_contacts,
                                            ),
                                            tooltip: l10n.subTrackerImportTitle,
                                            onPressed: () => context.push(
                                              Routes.subscriptionTrackerImport_,
                                            ),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: hPad,
                          vertical: HoomiSpacing.sm,
                        ),
                        child: Row(
                          children: [
                            HoomiViewToggle<SubscriptionViewMode>(
                              options: [
                                HoomiViewOption(
                                  value: SubscriptionViewMode.list,
                                  icon: Icons.format_list_bulleted,
                                  label: l10n.subTrackerViewList,
                                ),
                                HoomiViewOption(
                                  value: SubscriptionViewMode.grid,
                                  icon: Icons.grid_view_outlined,
                                  label: l10n.subTrackerViewGrid,
                                ),
                                HoomiViewOption(
                                  value: SubscriptionViewMode.table,
                                  icon: Icons.table_chart_outlined,
                                  label: l10n.subTrackerViewTable,
                                ),
                              ],
                              selected: _viewMode,
                              showLabels:
                                  constraints.maxWidth >= 720 ||
                                  HoomiOneUi.isLargeText(context),
                              onChanged: (value) {
                                setState(() => _viewMode = value);
                                _saveViewMode(value);
                              },
                            ),
                            const Spacer(),
                            if (_viewMode == SubscriptionViewMode.table)
                              ActionChip(
                                onPressed: _showColumnsSheet,
                                label: Text(l10n.subTrackerColumns),
                                avatar: const Icon(
                                  Icons.view_column_outlined,
                                  size: 18,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (sorted.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _buildNoMatchesState(context, l10n, colors),
                      )
                    else if (_viewMode == SubscriptionViewMode.grid)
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
                                mainAxisExtent: HoomiOneUi.isLargeText(context)
                                    ? 190
                                    : 150,
                                mainAxisSpacing: HoomiSpacing.sm,
                                crossAxisSpacing: HoomiSpacing.sm,
                              ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => SubscriptionGridCard(
                              subscription: sorted[index],
                              onTap: () => context.push(
                                Routes.subscriptionTrackerDetail_(
                                  id: sorted[index].id,
                                ),
                              ),
                            ),
                            childCount: sorted.length,
                          ),
                        ),
                      )
                    else if (_viewMode == SubscriptionViewMode.list)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          hPad,
                          HoomiSpacing.xs,
                          hPad,
                          0,
                        ),
                        sliver: SliverList.separated(
                          itemCount: sorted.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: HoomiSpacing.sm),
                          itemBuilder: (context, index) => SubscriptionCard(
                            subscription: sorted[index],
                            density: density,
                            onTap: () => context.push(
                              Routes.subscriptionTrackerDetail_(
                                id: sorted[index].id,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      SliverToBoxAdapter(
                        child: SubscriptionTableView(
                          subscriptions: sorted,
                          visibleColumns: _visibleColumns,
                          onTap: (id) => context.push(
                            Routes.subscriptionTrackerDetail_(id: id),
                          ),
                        ),
                      ),
                    const SliverPadding(
                      padding: EdgeInsets.only(
                        bottom: HoomiSpacing.xl2 * 2,
                      ), // Extra padding for FAB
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

  Widget _buildNoMatchesState(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return EmptyStateView(
      icon: Icons.search_off_outlined,
      title: l10n.subTrackerNoMatchesTitle,
      subtitle: l10n.subTrackerNoMatchesBody,
      action: OutlinedButton.icon(
        onPressed: _clearFilters,
        icon: const Icon(Icons.filter_alt_off_outlined),
        label: Text(l10n.subTrackerClearFilters),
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
    final base = colors.hairlineSoft;
    return HoomiOneUiResponsiveContent(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: [
          for (var i = 0; i < 4; i++)
            Container(
              width: 380,
              height: 120,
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
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: base,
                    ),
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
                        Container(
                          width: double.infinity,
                          height: 10,
                          color: base,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
      tooltip: l10n.subTrackerAddSubscription,
      backgroundColor: colors.accent,
      foregroundColor: colors.accentInk,
      onPressed: () => context.push(Routes.subscriptionTrackerCreate_),
      child: const Icon(Icons.add),
    );
  }
}
