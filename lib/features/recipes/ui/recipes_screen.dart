import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/shimmer_box.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'widgets/recipe_card.dart';
import 'widgets/recipe_filter_sheet.dart';

class RecipesScreen extends ConsumerStatefulWidget {
  /// When true the screen draws its own AppBar. The manifest route
  /// (`recipesRoot`, `show_drawer: true`) lets the shell draw it instead.
  final bool showAppBar;

  const RecipesScreen({super.key, required this.showAppBar});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  static const _viewModeKey = 'recipe-view-mode';
  static const _searchDebounceDuration = Duration(milliseconds: 350);
  static const _maxContentWidth = 1200.0;
  static const _maxListWidth = 840.0;

  bool _isGridView = true;
  late final TextEditingController _searchCtrl;
  late final FocusNode _searchFocusNode;
  Timer? _searchDebounce;
  String? _queuedSearch;
  bool _searchRequestInFlight = false;
  Completer<void>? _searchIdleCompleter;

  /// Number of list queries started by this screen that have not finished.
  /// The controller keeps showing the previous results while a query runs,
  /// so this drives the inline progress bar.
  int _pendingQueries = 0;
  String? _readinessFilter;
  String _sort = RecipeSort.name;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocusNode = FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadViewMode();
      if (!mounted) return;

      final state = ref.read(recipeListControllerProvider);
      final serverSort = RecipeSort.fromServer(state.query.sort);
      if (serverSort != _sort) setState(() => _sort = serverSort);
      final initialSearch = state.query.q?.trim() ?? '';
      if (_searchCtrl.text != initialSearch) {
        _searchCtrl.value = TextEditingValue(
          text: initialSearch,
          selection: TextSelection.collapsed(offset: initialSearch.length),
        );
      }

      // The provider loads on creation. Re-fetch only when it settled empty
      // (e.g. cached empty result from an earlier visit).
      if (state.recipes.isEmpty &&
          state.status != RecipeListStatus.loading &&
          state.status != RecipeListStatus.failure) {
        await _runQuery(state.query);
      }
    });
  }

  Future<void> _loadViewMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final mode = prefs.getString(_viewModeKey);
      if (!mounted || (mode != 'grid' && mode != 'list')) return;
      setState(() => _isGridView = mode == 'grid');
    } catch (_) {
      // View preference persistence is non-critical. Keep the default mode.
    }
  }

  Future<void> _saveViewMode(bool grid) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_viewModeKey, grid ? 'grid' : 'list');
    } catch (_) {
      // The selected mode remains active for this session.
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchCtrl.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeListControllerProvider);
    // Keep the search box in sync when the query changes from elsewhere
    // (e.g. "Show recipes" on the tags screen, or a provider rebuild), but
    // never while the user's own search is pending.
    ref.listen<String?>(recipeListControllerProvider.select((s) => s.query.q), (
      _,
      next,
    ) {
      if (_searchRequestInFlight || (_searchDebounce?.isActive ?? false)) {
        return;
      }
      final text = next?.trim() ?? '';
      if (_searchCtrl.text.trim() == text) return;
      _searchCtrl.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    });
    final mediaQuery = MediaQuery.of(context);
    final l10n = AppLocalizations.of(context)!;
    final visibleRecipes = _prepareRecipes(state.recipes);
    final hasVerticalObstruction =
        _verticalObstruction(mediaQuery.displayFeatures, mediaQuery.size) !=
        null;
    final showCompactFab =
        mediaQuery.size.width < 600 && !hasVerticalObstruction;
    final hasResults = state.recipes.isNotEmpty;
    final showInlineProgress =
        hasResults && _pendingQueries > 0 && !state.isRefreshing;
    // The controller keeps the previous results (and status) when a reload
    // fails, so a stale-results failure is signalled only by `error`.
    final showStaleError =
        hasResults && state.error != null && _pendingQueries == 0;

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(title: Text(l10n.recipeListTitle))
          : null,
      floatingActionButton: showCompactFab ? _buildFab(context) : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final layout = _contentLayout(
              context,
              constraints.maxWidth,
              mediaQuery,
            );
            final textScale = mediaQuery.textScaler.scale(1);

            return RefreshIndicator(
              onRefresh: _refresh,
              child: NotificationListener<ScrollNotification>(
                onNotification: _maybeLoadMore,
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        layout.startInset,
                        HoomiSpacing.md,
                        layout.endInset,
                        0,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _buildHeader(
                          context,
                          state,
                          visibleRecipes.length,
                          showInlinePrimaryAction: !showCompactFab,
                        ),
                      ),
                    ),
                    if (showInlineProgress)
                      SliverPadding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          layout.startInset,
                          HoomiSpacing.sm,
                          layout.endInset,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: LinearProgressIndicator(
                            key: const ValueKey('recipe-list-progress'),
                            semanticsLabel: l10n.recipeListRefreshing,
                          ),
                        ),
                      ),
                    if (showStaleError)
                      SliverPadding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          layout.startInset,
                          HoomiSpacing.sm,
                          layout.endInset,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: HoomiInlineErrorBanner(
                            key: const ValueKey('recipe-list-stale-error'),
                            message: l10n.recipeListRefreshFailed,
                            retryLabel: l10n.tryLoadingAgain,
                            onRetry: () => unawaited(_refresh()),
                          ),
                        ),
                      ),
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        layout.startInset,
                        HoomiSpacing.md,
                        layout.endInset,
                        HoomiSpacing.md,
                      ),
                      sliver: _buildContent(
                        state: state,
                        recipes: visibleRecipes,
                        availableWidth: layout.contentWidth,
                        adaptiveWidth:
                            layout.contentWidth + HoomiSpacing.md * 2,
                        textScale: textScale,
                        l10n: l10n,
                      ),
                    ),
                    if (state.hasMore && visibleRecipes.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Center(
                          child: state.isLoadingMore
                              ? const Padding(
                                  padding: EdgeInsets.all(HoomiSpacing.md),
                                  child: CircularProgressIndicator(),
                                )
                              : TextButton(
                                  key: const ValueKey('recipe-list-load-more'),
                                  onPressed: () => unawaited(
                                    ref
                                        .read(
                                          recipeListControllerProvider.notifier,
                                        )
                                        .loadMore(),
                                  ),
                                  child: Text(l10n.recipesListLoadMore),
                                ),
                        ),
                      ),
                    // Keeps the last card clear of the FAB.
                    const SliverToBoxAdapter(child: SizedBox(height: 96)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    RecipeListState state,
    int visibleCount, {
    required bool showInlinePrimaryAction,
  }) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.recipeListTitle,
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.08,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          l10n.recipeListSubtitle,
          style: theme.textTheme.bodyLarge?.copyWith(color: colors.inkSoft),
        ),
      ],
    );
    final primaryAction = FilledButton.icon(
      onPressed: _openCreate,
      icon: const Icon(Icons.add),
      label: Text(l10n.recipeListEmptyCta),
    );
    final initialLoading =
        state.status == RecipeListStatus.loading && state.recipes.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final stackPrimaryAction =
                constraints.maxWidth < 720 || textScale > 1.4;
            if (!showInlinePrimaryAction) return titleBlock;
            if (stackPrimaryAction) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  titleBlock,
                  const SizedBox(height: HoomiSpacing.md),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: primaryAction,
                  ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: titleBlock),
                const SizedBox(width: HoomiSpacing.md),
                primaryAction,
              ],
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.lg),
        LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            final useSingleRow =
                constraints.maxWidth >= 840 && textScale <= 1.3;
            final search = _buildSearchField(colors, l10n);
            final actions = _buildActionBar(context, state, l10n);

            if (useSingleRow) {
              return Row(
                children: [
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: search,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  actions,
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                search,
                const SizedBox(height: HoomiSpacing.sm),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: actions,
                ),
              ],
            );
          },
        ),
        _ActiveFilters(
          query: state.query,
          readiness: _readinessFilter,
          onEdit: _showFilterSheet,
          onRemoveFavorites: () =>
              _updateQuery(state.query, clearFavorites: true),
          onRemoveCategory: () =>
              _updateQuery(state.query, clearCategory: true),
          onRemoveTag: (tag) => _updateQuery(
            state.query,
            tags: [...?state.query.tag]..remove(tag),
          ),
          onRemoveReadiness: () => setState(() => _readinessFilter = null),
          onClearAll: _clearAllFilters,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Semantics(
          liveRegion: true,
          child: Text(
            initialLoading
                ? l10n.recipeListLoading
                : l10n.recipeListResultsCount(visibleCount),
            key: const ValueKey('recipe-results-count'),
            style: theme.textTheme.labelLarge?.copyWith(color: colors.inkSoft),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(HoomiColors colors, AppLocalizations l10n) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _searchCtrl,
      builder: (context, value, _) => TextField(
        controller: _searchCtrl,
        focusNode: _searchFocusNode,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: l10n.recipeListSearchHint,
          prefixIcon: const Icon(Icons.search_outlined),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  tooltip: l10n.recipeListClearSearch,
                  onPressed: _clearSearch,
                ),
          filled: true,
          fillColor: colors.surfaceAlt,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            borderSide: BorderSide.none,
          ),
        ),
        onTapOutside: (_) => _searchFocusNode.unfocus(),
        onChanged: _scheduleSearch,
        onSubmitted: (value) {
          _searchDebounce?.cancel();
          unawaited(_queueSearch(value));
        },
      ),
    );
  }

  Widget _buildActionBar(
    BuildContext context,
    RecipeListState state,
    AppLocalizations l10n,
  ) {
    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        IconButton.filledTonal(
          icon: Icon(
            _isGridView ? Icons.view_list_outlined : Icons.grid_view_outlined,
          ),
          tooltip: _isGridView
              ? l10n.recipeListViewList
              : l10n.recipeListViewGrid,
          onPressed: _toggleViewMode,
        ),
        _buildFilterButton(state, l10n),
        IconButton(
          onPressed: () => context.push(Routes.recipesTags_),
          icon: const Icon(Icons.sell_outlined),
          tooltip: l10n.recipeListTagsTooltip,
        ),
        IconButton(
          onPressed: () => context.push(Routes.recipesMealPlan_),
          icon: const Icon(Icons.calendar_month_outlined),
          tooltip: l10n.recipeListMealPlanTooltip,
        ),
      ],
    );
  }

  Widget _buildFilterButton(RecipeListState state, AppLocalizations l10n) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final count = _activeFilterCount(state);

    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      backgroundColor: colors.accent,
      textColor: colors.accentInk,
      alignment: AlignmentDirectional.topEnd,
      child: IconButton(
        icon: const Icon(Icons.tune_outlined),
        tooltip: count > 0
            ? '${l10n.recipeListFilterTooltip} ($count)'
            : l10n.recipeListFilterTooltip,
        onPressed: _showFilterSheet,
      ),
    );
  }

  Widget _buildContent({
    required RecipeListState state,
    required List<RecipeOutSummary> recipes,
    required double availableWidth,
    required double adaptiveWidth,
    required double textScale,
    required AppLocalizations l10n,
  }) {
    final hasActiveQuery = _hasActiveQuery(state);
    final crossAxisCount = _isGridView
        ? _gridColumnCount(adaptiveWidth, textScale)
        : 1;
    final totalSpacing = HoomiSpacing.md * (crossAxisCount - 1);
    final tileWidth = (availableWidth - totalSpacing) / crossAxisCount;
    final extraScale = textScale > 1 ? textScale - 1 : 0.0;
    final tileExtent =
        tileWidth * 9 / 16 +
        kRecipeGridCardDetailsExtent +
        extraScale * kRecipeGridCardDetailsScaleExtent;

    if ((state.status == RecipeListStatus.loading ||
            state.status == RecipeListStatus.initial) &&
        state.recipes.isEmpty) {
      return SliverToBoxAdapter(
        child: _RecipeListSkeleton(
          label: l10n.recipeListLoading,
          columns: crossAxisCount,
          tileExtent: _isGridView ? tileExtent : 128,
          maxWidth: _isGridView ? null : _maxListWidth,
        ),
      );
    }

    if (state.status == RecipeListStatus.failure && state.recipes.isEmpty) {
      return SliverToBoxAdapter(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.recipeListLoadFailed,
            retryLabel: l10n.tryLoadingAgain,
            onRetry: () => unawaited(_runQuery(state.query)),
          ),
        ),
      );
    }

    if (recipes.isEmpty) {
      final isFilteredEmpty = hasActiveQuery || state.recipes.isNotEmpty;
      return SliverToBoxAdapter(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: EmptyStateView(
            icon: isFilteredEmpty
                ? Icons.search_off_outlined
                : Icons.menu_book_outlined,
            title: isFilteredEmpty
                ? l10n.recipeListFilteredEmpty
                : l10n.recipeListEmpty,
            subtitle: isFilteredEmpty
                ? l10n.recipeListFilteredEmptyBody
                : l10n.recipeListEmptyBody,
            action: isFilteredEmpty
                ? OutlinedButton.icon(
                    onPressed: _clearAllFilters,
                    icon: const Icon(Icons.filter_alt_off_outlined),
                    label: Text(l10n.recipeListFilteredEmptyCta),
                  )
                : FilledButton.icon(
                    onPressed: _openCreate,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.recipeListEmptyCta),
                  ),
          ),
        ),
      );
    }

    if (_isGridView) {
      return SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              key: ValueKey(recipe.id),
              recipe: recipe,
              onTap: () => _openDetail(recipe.id),
            );
          },
          childCount: recipes.length,
          findChildIndexCallback: (key) =>
              _indexOfKey(recipes, key as ValueKey<String>),
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: HoomiSpacing.md,
          mainAxisSpacing: HoomiSpacing.md,
          mainAxisExtent: tileExtent,
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final recipe = recipes[index];
          return Align(
            key: ValueKey(recipe.id),
            alignment: AlignmentDirectional.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxListWidth),
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: HoomiSpacing.sm,
                ),
                child: RecipeCard(
                  recipe: recipe,
                  isListLayout: true,
                  onTap: () => _openDetail(recipe.id),
                ),
              ),
            ),
          );
        },
        childCount: recipes.length,
        findChildIndexCallback: (key) =>
            _indexOfKey(recipes, key as ValueKey<String>),
      ),
    );
  }

  /// Fetches the next page when the user scrolls near the end.
  bool _maybeLoadMore(ScrollNotification notification) {
    if (notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter < 600) {
      final state = ref.read(recipeListControllerProvider);
      if (state.hasMore && !state.isLoadingMore) {
        unawaited(ref.read(recipeListControllerProvider.notifier).loadMore());
      }
    }
    return false;
  }

  int? _indexOfKey(List<RecipeOutSummary> recipes, ValueKey<String> key) {
    final index = recipes.indexWhere((recipe) => recipe.id == key.value);
    return index < 0 ? null : index;
  }

  void _openDetail(String id) => context.push(Routes.recipesDetail_(id: id));

  void _openCreate() => context.push(Routes.recipesNew_);

  List<RecipeOutSummary> _prepareRecipes(List<RecipeOutSummary> recipes) {
    final filtered = _readinessFilter == null
        ? List<RecipeOutSummary>.of(recipes)
        : recipes
              .where(
                (recipe) =>
                    recipe.readiness?.status.toJson() == _readinessFilter,
              )
              .toList();

    int byName(RecipeOutSummary a, RecipeOutSummary b) {
      final cmp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return cmp != 0 ? cmp : a.id.compareTo(b.id);
    }

    // "Most recent" is the server's order (updatedAt, newest first).
    if (_sort == RecipeSort.recent) return filtered;

    // List.sort is not stable, so every comparator ends in a deterministic
    // tie-breaker to keep cards from jumping between rebuilds.
    if (_sort == RecipeSort.stocked) {
      filtered.sort((a, b) {
        final cmp = (b.readiness?.coveragePercent ?? -1).compareTo(
          a.readiness?.coveragePercent ?? -1,
        );
        return cmp != 0 ? cmp : byName(a, b);
      });
    } else {
      filtered.sort(byName);
    }
    return filtered;
  }

  bool _hasActiveQuery(RecipeListState state) {
    final query = state.query;
    return (query.q?.trim().isNotEmpty ?? false) ||
        _activeFilterCount(state) > 0;
  }

  int _activeFilterCount(RecipeListState state) {
    final query = state.query;
    return (query.categoryId != null ? 1 : 0) +
        (query.tag?.length ?? 0) +
        (query.favorites == true ? 1 : 0) +
        (_readinessFilter != null ? 1 : 0);
  }

  int _gridColumnCount(double width, double textScale) {
    if (textScale > 1.6) {
      return width < 900 ? 1 : 2;
    }
    if (width < 600) return 1;
    if (width < 840) return 2;
    if (width < 1100) return 3;
    return 4;
  }

  void _toggleViewMode() {
    final next = !_isGridView;
    setState(() => _isGridView = next);
    unawaited(_saveViewMode(next));
  }

  /// Runs [query] through the controller and tracks it for the progress bar.
  Future<void> _runQuery(RecipeQuery query) async {
    setState(() => _pendingQueries++);
    try {
      await ref.read(recipeListControllerProvider.notifier).applyQuery(query);
    } finally {
      if (mounted) setState(() => _pendingQueries--);
    }
  }

  /// Re-runs the current query with one field changed.
  void _updateQuery(
    RecipeQuery current, {
    bool clearCategory = false,
    bool clearFavorites = false,
    List<String>? tags,
  }) {
    final nextTags = tags ?? current.tag;
    unawaited(
      _runQuery(
        RecipeQuery(
          q: current.q,
          categoryId: clearCategory ? null : current.categoryId,
          tag: nextTags == null || nextTags.isEmpty ? null : nextTags,
          favorites: clearFavorites ? null : current.favorites,
          sort: current.sort,
        ),
      ),
    );
  }

  void _scheduleSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      _searchDebounceDuration,
      () => unawaited(_queueSearch(value)),
    );
  }

  Future<void> _clearSearch() async {
    _searchDebounce?.cancel();
    _searchCtrl.clear();
    await _queueSearch('');
  }

  Future<void> _queueSearch(String value) async {
    _queuedSearch = value.trim();
    if (_searchRequestInFlight) return;

    _searchRequestInFlight = true;
    final idleCompleter = Completer<void>();
    _searchIdleCompleter = idleCompleter;
    try {
      while (mounted && _queuedSearch != null) {
        final nextSearch = _queuedSearch!;
        _queuedSearch = null;

        final current = ref.read(recipeListControllerProvider).query;
        final currentSearch = current.q?.trim();
        final normalizedCurrent = currentSearch == null || currentSearch.isEmpty
            ? null
            : currentSearch;
        final normalizedNext = nextSearch.isEmpty ? null : nextSearch;
        if (normalizedCurrent == normalizedNext) continue;

        await _runQuery(
          RecipeQuery(
            q: normalizedNext,
            categoryId: current.categoryId,
            tag: current.tag,
            favorites: current.favorites,
            sort: current.sort,
          ),
        );
      }
    } finally {
      _searchRequestInFlight = false;
      if (!idleCompleter.isCompleted) idleCompleter.complete();
      if (identical(_searchIdleCompleter, idleCompleter)) {
        _searchIdleCompleter = null;
      }
    }
  }

  Future<void> _waitForSearchIdle() async {
    final completer = _searchIdleCompleter;
    if (completer != null) await completer.future;
  }

  Future<void> _refresh() async {
    _searchDebounce?.cancel();
    await _waitForSearchIdle();
    if (!mounted) return;
    final search = _searchCtrl.text.trim();
    final query = ref.read(recipeListControllerProvider).query;
    if ((query.q ?? '') != search) {
      // A debounced search never ran; refresh with what the user typed.
      await _queueSearch(search);
      return;
    }
    await ref.read(recipeListControllerProvider.notifier).refresh();
  }

  void _clearAllFilters() {
    _searchDebounce?.cancel();
    _queuedSearch = null;
    _searchCtrl.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _readinessFilter = null;
      _sort = RecipeSort.name;
    });
    unawaited(_runQuery(const RecipeQuery()));
  }

  Widget _buildFab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FloatingActionButton.extended(
      heroTag: null,
      onPressed: _openCreate,
      icon: const Icon(Icons.add),
      label: Text(l10n.recipeListEmptyCta),
    );
  }

  Future<void> _showFilterSheet() async {
    final storedQuery = ref.read(recipeListControllerProvider).query;
    final search = _searchCtrl.text.trim();
    final currentQuery = RecipeQuery(
      q: search.isEmpty ? null : search,
      categoryId: storedQuery.categoryId,
      tag: storedQuery.tag,
      favorites: storedQuery.favorites,
      sort: storedQuery.sort,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => RecipeFilterSheet(
        currentQuery: currentQuery,
        currentReadiness: _readinessFilter ?? RecipeReadinessFilter.all,
        currentSort: _sort,
        onApply: (query, readiness, sort) async {
          _searchDebounce?.cancel();
          await _waitForSearchIdle();
          if (!mounted) return;
          // Readiness and sort are client-side: apply them immediately.
          setState(() {
            _readinessFilter = readiness == RecipeReadinessFilter.all
                ? null
                : readiness;
            _sort = sort;
          });
          final latest = ref.read(recipeListControllerProvider);
          if (_sameQuery(latest.query, query) && latest.error == null) return;
          await _runQuery(query);
        },
      ),
    );
  }

  static bool _sameQuery(RecipeQuery a, RecipeQuery b) {
    String? norm(String? v) => v == null || v.trim().isEmpty ? null : v.trim();
    final aTags = [...?a.tag]..sort();
    final bTags = [...?b.tag]..sort();
    return norm(a.q) == norm(b.q) &&
        a.categoryId == b.categoryId &&
        (a.favorites == true) == (b.favorites == true) &&
        a.sort == b.sort &&
        aTags.join('\u0000') == bTags.join('\u0000');
  }

  _ContentLayout _contentLayout(
    BuildContext context,
    double viewportWidth,
    MediaQueryData mediaQuery,
  ) {
    const baseInset = HoomiSpacing.md;
    final obstruction = _verticalObstruction(
      mediaQuery.displayFeatures,
      mediaQuery.size,
    );

    var regionStart = 0.0;
    var regionWidth = viewportWidth;
    if (obstruction != null && mediaQuery.size.width > 0) {
      final scale = viewportWidth / mediaQuery.size.width;
      final obstructionLeft = obstruction.left * scale;
      final obstructionRight = obstruction.right * scale;
      final leadingPaneWidth = obstructionLeft;
      final trailingPaneWidth = viewportWidth - obstructionRight;
      if (trailingPaneWidth > leadingPaneWidth) {
        regionStart = obstructionRight;
        regionWidth = trailingPaneWidth;
      } else {
        regionWidth = leadingPaneWidth;
      }
    }

    final boundedWidth = regionWidth < _maxContentWidth
        ? regionWidth
        : _maxContentWidth;
    final centeredInset = (regionWidth - boundedWidth) / 2 + baseInset;
    final regionInnerInset = centeredInset > baseInset
        ? centeredInset
        : baseInset;
    final physicalStart = regionStart + regionInnerInset;
    final physicalEnd =
        viewportWidth - (regionStart + regionWidth) + regionInnerInset;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final directionalStart = isRtl ? physicalEnd : physicalStart;
    final directionalEnd = isRtl ? physicalStart : physicalEnd;
    final rawContentWidth = viewportWidth - physicalStart - physicalEnd;
    final contentWidth = rawContentWidth > 0 ? rawContentWidth : 0.0;

    return _ContentLayout(
      startInset: directionalStart,
      endInset: directionalEnd,
      contentWidth: contentWidth,
    );
  }

  Rect? _verticalObstruction(List<DisplayFeature> features, Size screenSize) {
    for (final feature in features) {
      final bounds = feature.bounds;
      final splitsWidth = bounds.left > 0 && bounds.right < screenSize.width;
      final spansMostOfHeight = bounds.height >= screenSize.height * 0.5;
      if (splitsWidth && spansMostOfHeight) return bounds;
    }
    return null;
  }
}

class _ContentLayout {
  const _ContentLayout({
    required this.startInset,
    required this.endInset,
    required this.contentWidth,
  });

  final double startInset;
  final double endInset;
  final double contentWidth;
}

/// Removable chips for the server and client filters that are in effect, so
/// users can see why the list is narrowed and undo one filter in one tap.
class _ActiveFilters extends StatelessWidget {
  const _ActiveFilters({
    required this.query,
    required this.readiness,
    required this.onEdit,
    required this.onRemoveFavorites,
    required this.onRemoveCategory,
    required this.onRemoveTag,
    required this.onRemoveReadiness,
    required this.onClearAll,
  });

  final RecipeQuery query;
  final String? readiness;

  /// Tapping a chip body opens the filter sheet; its delete icon removes it.
  final VoidCallback onEdit;
  final VoidCallback onRemoveFavorites;
  final VoidCallback onRemoveCategory;
  final ValueChanged<String> onRemoveTag;
  final VoidCallback onRemoveReadiness;
  final VoidCallback onClearAll;

  String _readinessLabel(AppLocalizations l10n, String value) {
    return switch (value) {
      'ready' => l10n.recipeReadinessReady,
      'partial' => l10n.recipeReadinessPartial,
      'missing' => l10n.recipeReadinessMissing,
      'needs-linking' => l10n.recipeReadinessNeedsLinking,
      _ => value,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final chips = <Widget>[
      if (query.favorites == true)
        _chip(
          l10n,
          key: 'favorites',
          icon: Icons.favorite_outline,
          label: l10n.recipeListFilterFavorites,
          onDeleted: onRemoveFavorites,
        ),
      if (query.categoryId != null)
        _chip(
          l10n,
          key: 'category',
          icon: Icons.category_outlined,
          label: l10n.recipeListFilterCategory,
          onDeleted: onRemoveCategory,
        ),
      for (final tag in query.tag ?? const <String>[])
        _chip(
          l10n,
          key: 'tag-$tag',
          icon: Icons.sell_outlined,
          label: tag,
          onDeleted: () => onRemoveTag(tag),
        ),
      if (readiness != null)
        _chip(
          l10n,
          key: 'readiness',
          icon: Icons.inventory_2_outlined,
          label: _readinessLabel(l10n, readiness!),
          onDeleted: onRemoveReadiness,
        ),
    ];

    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.sm),
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ...chips,
          if (chips.length > 1)
            TextButton(
              key: const ValueKey('recipe-filter-clear-all'),
              onPressed: onClearAll,
              child: Text(l10n.recipesClearAllFilters),
            ),
        ],
      ),
    );
  }

  Widget _chip(
    AppLocalizations l10n, {
    required String key,
    required IconData icon,
    required String label,
    required VoidCallback onDeleted,
  }) {
    return InputChip(
      key: ValueKey('recipe-active-filter-$key'),
      avatar: Icon(icon, size: 18),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      onDeleted: onDeleted,
      onPressed: onEdit,
      deleteButtonTooltipMessage: l10n.recipesRemoveFilter(label),
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}

/// Shimmering placeholders shaped like the real grid/list while the first
/// page loads.
class _RecipeListSkeleton extends StatelessWidget {
  const _RecipeListSkeleton({
    required this.label,
    required this.columns,
    required this.tileExtent,
    this.maxWidth,
  });

  final String label;
  final int columns;
  final double tileExtent;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final rows = columns == 1 ? 4 : 2;
    Widget tile() => ShimmerBox(
      baseColor: colors.surfaceAlt,
      highlightColor: colors.surface,
      child: Container(
        height: tileExtent,
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
      ),
    );

    final grid = Column(
      children: [
        for (var r = 0; r < rows; r++) ...[
          if (r > 0) const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              for (var c = 0; c < columns; c++) ...[
                if (c > 0) const SizedBox(width: HoomiSpacing.md),
                Expanded(child: tile()),
              ],
            ],
          ),
        ],
      ],
    );

    return Semantics(
      key: const ValueKey('recipe-list-skeleton'),
      label: label,
      liveRegion: true,
      child: ExcludeSemantics(
        child: maxWidth == null
            ? grid
            : Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth!),
                  child: grid,
                ),
              ),
      ),
    );
  }
}
