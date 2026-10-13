import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import 'widgets/subscription_card.dart';
import 'widgets/subscription_columns_sheet.dart';
import 'widgets/subscription_filter_sheet.dart';
import 'widgets/subscription_grid_card.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_sort_sheet.dart';
import 'widgets/subscription_table_view.dart';

/// All subscriptions with search, filters, sort and list / grid / table views.
///
/// Draws its own AppBar (manifest: show_drawer / show_back_button false).
/// View mode, table columns and sort survive restarts via shared prefs.
class SubscriptionTrackerListScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerListScreen({super.key});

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
    // The list controller outlives this screen, so restore the query it is
    // still filtering by instead of showing an empty box over filtered rows.
    _searchController = TextEditingController(
      text: ref.read(subscriptionTrackerListControllerProvider).searchQuery,
    );
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);
    _loadUiPrefs();
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keySubscriptionViewMode);
    final cols = await prefs.getString(Env.keySubscriptionVisibleColumns);
    final sort = decodeSubscriptionSort(
      await prefs.getString(kSubscriptionSortPrefKey),
    );
    if (!mounted) return;
    setState(() {
      final savedMode = SubscriptionViewMode.values.asNameMap()[mode];
      if (savedMode != null) _viewMode = savedMode;
      if (cols != null) {
        final byName = SubscriptionTableColumn.values.asNameMap();
        final parsed = cols
            .split(',')
            .map((name) => byName[name])
            .whereType<SubscriptionTableColumn>()
            .toSet();
        if (parsed.isNotEmpty) _visibleColumns = parsed;
      }
      if (sort != null) {
        _sortKey = sort.key;
        _sortAsc = sort.asc;
      }
    });
  }

  Future<void> _savePref(String key, String value) =>
      ref.read(serverPreferencesStoreProvider).setString(key, value);

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  SubscriptionTrackerListController get _controller =>
      ref.read(subscriptionTrackerListControllerProvider.notifier);

  void _onSearchChanged(String value) {
    _controller.setSearchQuery(value);
    setState(() {});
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

  void _clearFilters() {
    _searchController.clear();
    _controller
      ..setSearchQuery('')
      ..applyFilters(category: null, active: null, pausedOnly: false);
    setState(() {});
  }

  void _openCreate() => context.push(Routes.subscriptionTrackerCreate_);

  void _openDetail(String id) =>
      context.push(Routes.subscriptionTrackerDetail_(id: id));

  Future<void> _showFilterSheet() async {
    final state = ref.read(subscriptionTrackerListControllerProvider);
    final controller = _controller;
    final extraCategories = {
      ...?ref.read(subscriptionTrackerCategoriesProvider).asData?.value,
      for (final s in state.allSubscriptions) s.category,
    }.toList()..sort();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SubscriptionFilterSheet(
        initialCategory: state.categoryFilter,
        initialActive: state.activeFilter,
        initialPausedOnly: state.pausedOnly,
        extraCategories: extraCategories,
        // Date filters stay hidden: the list endpoint has no date contract.
        onApply: ({category, active, pausedOnly, from, to}) {
          controller.applyFilters(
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
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) =>
              SubscriptionSortSheet(currentKey: _sortKey, currentAsc: _sortAsc),
        );
    if (picked == null || !mounted) return;
    setState(() {
      _sortKey = picked.key;
      _sortAsc = picked.asc;
    });
    await _savePref(
      kSubscriptionSortPrefKey,
      encodeSubscriptionSort(picked.key, picked.asc),
    );
  }

  Future<void> _showColumnsSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SubscriptionColumnsSheet(
        initialColumns: _visibleColumns,
        onApply: (newCols) {
          setState(() => _visibleColumns = newCols);
          _savePref(
            Env.keySubscriptionVisibleColumns,
            newCols.map((e) => e.name).join(','),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(subscriptionTrackerListControllerProvider);
    // Keep the category list warm so custom categories show in the filter.
    ref.watch(subscriptionTrackerCategoriesProvider);
    final density = ref.watch(appearanceNotifierProvider).density;

    final activeFilterCount = [
      state.categoryFilter != null,
      state.activeFilter != null,
      state.pausedOnly,
    ].where((v) => v).length;
    final hasActiveFilters =
        activeFilterCount > 0 || state.searchQuery.isNotEmpty;

    final sorted = sortSubscriptions(
      state.filteredSubscriptions,
      _sortKey,
      ascending: _sortAsc,
    );
    final sidePadding = HoomiOneUi.horizontalInset(context);
    final largeText = HoomiOneUi.isLargeText(context);
    final showExtendedFab =
        MediaQuery.sizeOf(context).width >= 840 && !largeText;
    final showContentControls =
        state.allSubscriptions.isNotEmpty || hasActiveFilters;
    final isInitialLoading =
        (state.status == SubscriptionTrackerListStatus.loading ||
            state.status == SubscriptionTrackerListStatus.initial) &&
        state.allSubscriptions.isEmpty;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyF, control: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.escape): _clearOrDismissSearch,
      },
      child: FocusTraversalGroup(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              l10n.subTrackerAllSubscriptions,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.file_upload_outlined),
                tooltip: l10n.subTrackerImportTitle,
                onPressed: () =>
                    context.push(Routes.subscriptionTrackerImport_),
              ),
              IconButton(
                icon: const Icon(Icons.bar_chart_outlined),
                tooltip: l10n.subTrackerExpensesTooltip,
                onPressed: () =>
                    context.push(Routes.subscriptionTrackerExpenses_),
              ),
            ],
          ),
          floatingActionButton: showExtendedFab
              ? FloatingActionButton.extended(
                  heroTag: null,
                  tooltip: l10n.subTrackerAddSubscription,
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                  onPressed: _openCreate,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.subTrackerAddSubscription),
                )
              : FloatingActionButton(
                  heroTag: null,
                  tooltip: l10n.subTrackerAddSubscription,
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                  onPressed: _openCreate,
                  child: const Icon(Icons.add),
                ),
          body: HoomiFoldAwarePane(
            child: SafeArea(
              top: false,
              child: RefreshIndicator.adaptive(
                onRefresh: _controller.refresh,
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: <Widget>[
                    if (showContentControls)
                      SliverToBoxAdapter(
                        child: HoomiOneUiSliverContent(
                          maxWidth: HoomiOneUi.defaultMaxContentWidth,
                          padding: const EdgeInsets.only(
                            top: HoomiSpacing.md,
                            bottom: HoomiSpacing.sm,
                          ),
                          child: _buildToolbar(
                            context,
                            l10n,
                            colors,
                            activeFilterCount,
                          ),
                        ),
                      ),
                    if (showContentControls && !isInitialLoading)
                      SliverToBoxAdapter(
                        child: HoomiOneUiSliverContent(
                          maxWidth: HoomiOneUi.defaultMaxContentWidth,
                          padding: const EdgeInsets.only(
                            bottom: HoomiSpacing.sm,
                          ),
                          child: _buildResultSummary(
                            context,
                            l10n,
                            colors,
                            count: sorted.length,
                            hasActiveFilters: hasActiveFilters,
                          ),
                        ),
                      ),
                    if (isInitialLoading)
                      SliverToBoxAdapter(
                        child: Semantics(
                          label: l10n.subTrackerLoadingSubscriptions,
                          liveRegion: true,
                          child: _buildLoadingSkeleton(colors),
                        ),
                      )
                    else if (state.status ==
                            SubscriptionTrackerListStatus.failure &&
                        state.allSubscriptions.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: ErrorView(
                          message: l10n.subTrackerErrorList,
                          retryLabel: l10n.retry,
                          onRetry: _controller.load,
                        ),
                      )
                    else if (state.allSubscriptions.isEmpty &&
                        !hasActiveFilters)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: EmptyStateView(
                          icon: Icons.receipt_long_outlined,
                          title: l10n.subscriptionsEmptyTitle,
                          subtitle: l10n.subTrackerEmptyBodyList,
                          action: Wrap(
                            alignment: WrapAlignment.center,
                            spacing: HoomiSpacing.sm,
                            runSpacing: HoomiSpacing.sm,
                            children: [
                              FilledButton.icon(
                                onPressed: _openCreate,
                                icon: const Icon(Icons.add),
                                label: Text(l10n.subTrackerAddSubscription),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => context.push(
                                  Routes.subscriptionTrackerImport_,
                                ),
                                icon: const Icon(Icons.file_upload_outlined),
                                label: Text(l10n.subTrackerImportTitle),
                              ),
                            ],
                          ),
                        ),
                      )
                    else ...<Widget>[
                      if (state.error != null)
                        SliverToBoxAdapter(
                          child: HoomiOneUiSliverContent(
                            maxWidth: HoomiOneUi.defaultMaxContentWidth,
                            padding: const EdgeInsets.only(
                              bottom: HoomiSpacing.sm,
                            ),
                            child: HoomiInlineErrorBanner(
                              message: l10n.subTrackerErrorList,
                              retryLabel: l10n.retry,
                              onRetry: _controller.load,
                            ),
                          ),
                        ),
                      if (sorted.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateView(
                            icon: Icons.search_off_outlined,
                            title: l10n.subTrackerNoMatchesTitle,
                            subtitle: l10n.subTrackerNoMatchesBody,
                            action: OutlinedButton.icon(
                              onPressed: _clearFilters,
                              icon: const Icon(Icons.filter_alt_off_outlined),
                              label: Text(l10n.subTrackerClearFilters),
                            ),
                          ),
                        )
                      else if (_viewMode == SubscriptionViewMode.grid)
                        SliverPadding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: sidePadding,
                          ),
                          sliver: SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: largeText ? 480 : 320,
                                  mainAxisExtent:
                                      SubscriptionGridCard.extentFor(context),
                                  mainAxisSpacing: HoomiSpacing.sm,
                                  crossAxisSpacing: HoomiSpacing.sm,
                                ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => SubscriptionGridCard(
                                key: ValueKey(sorted[index].id),
                                subscription: sorted[index],
                                onTap: () => _openDetail(sorted[index].id),
                              ),
                              childCount: sorted.length,
                            ),
                          ),
                        )
                      else if (_viewMode == SubscriptionViewMode.list)
                        SliverPadding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: sidePadding,
                          ),
                          sliver: SliverList.separated(
                            itemCount: sorted.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: HoomiSpacing.sm),
                            itemBuilder: (context, index) => SubscriptionCard(
                              key: ValueKey(sorted[index].id),
                              subscription: sorted[index],
                              density: density,
                              onTap: () => _openDetail(sorted[index].id),
                            ),
                          ),
                        )
                      else
                        SliverToBoxAdapter(
                          child: HoomiOneUiResponsiveContent(
                            child: SubscriptionTableView(
                              subscriptions: sorted,
                              visibleColumns: _visibleColumns,
                              onTap: _openDetail,
                            ),
                          ),
                        ),
                    ],
                    // Room for the FAB over the last row.
                    const SliverToBoxAdapter(
                      child: SizedBox(height: HoomiSpacing.xl2 * 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToolbar(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
    int activeFilterCount,
  ) {
    final search = TextField(
      controller: _searchController,
      focusNode: _searchFocusNode,
      onChanged: _onSearchChanged,
      textInputAction: TextInputAction.search,
      autocorrect: false,
      decoration: InputDecoration(
        hintText: l10n.subTrackerSearchHint,
        prefixIcon: const Icon(Icons.search_outlined),
        suffixIcon:
            _searchFocusNode.hasFocus || _searchController.text.isNotEmpty
            ? IconButton(
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                onPressed: _clearOrDismissSearch,
                icon: const Icon(Icons.clear),
              )
            : null,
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

    final filter = HoomiFilterButton(
      label: l10n.subTrackerFilterTooltip,
      activeFilterCount: activeFilterCount,
      onPressed: _showFilterSheet,
    );
    final sort = Tooltip(
      message: l10n.subTrackerSortBy,
      child: FilledButton.tonalIcon(
        onPressed: _showSortSheet,
        icon: Icon(_sortAsc ? Icons.arrow_upward : Icons.arrow_downward),
        label: Text(subscriptionSortLabel(l10n, _sortKey)),
      ),
    );
    final views = HoomiViewToggle<SubscriptionViewMode>(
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
          MediaQuery.sizeOf(context).width >= 840 &&
          !HoomiOneUi.isLargeText(context),
      onChanged: (value) {
        setState(() => _viewMode = value);
        _savePref(Env.keySubscriptionViewMode, value.name);
      },
    );
    final columns = ActionChip(
      onPressed: _showColumnsSheet,
      label: Text(l10n.subTrackerColumns),
      avatar: const Icon(Icons.view_column_outlined, size: 18),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Buttons never share a row with the search field on phones or at
        // large text: a Row there squeezes their labels letter by letter.
        final wide =
            constraints.maxWidth >= 720 && !HoomiOneUi.isLargeText(context);
        // Wrap (not Row/Expanded) lets each control keep its natural width
        // and move to the next line when space runs out.
        final controls = Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            filter,
            sort,
            views,
            if (_viewMode == SubscriptionViewMode.table) columns,
          ],
        );
        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: search),
              const SizedBox(width: HoomiSpacing.md),
              Flexible(child: controls),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            search,
            const SizedBox(height: HoomiSpacing.sm),
            controls,
          ],
        );
      },
    );
  }

  Widget _buildResultSummary(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors, {
    required int count,
    required bool hasActiveFilters,
  }) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: HoomiSpacing.sm,
      children: [
        Semantics(
          liveRegion: true,
          child: Text(
            l10n.stListResultCount(count),
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
        ),
        if (hasActiveFilters)
          TextButton.icon(
            onPressed: _clearFilters,
            icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
            label: Text(l10n.subTrackerClearFilters),
          ),
      ],
    );
  }

  Widget _buildLoadingSkeleton(HoomiColors colors) {
    Widget bar(double widthFactor, double height) => FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: colors.hairlineSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
      ),
    );

    return ExcludeSemantics(
      child: HoomiOneUiResponsiveContent(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Column(
          children: [
            for (var i = 0; i < 5; i++)
              Container(
                margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                padding: const EdgeInsets.all(HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(HoomiSpacing.lg),
                  border: Border.all(color: colors.hairlineSoft),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bar(0.6, 14),
                    const SizedBox(height: HoomiSpacing.sm),
                    bar(0.35, 10),
                    const SizedBox(height: HoomiSpacing.md),
                    bar(0.8, 10),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
