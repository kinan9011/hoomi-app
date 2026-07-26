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
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/features/recipes/data/recipe_list_controller.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'widgets/recipe_card.dart';
import 'widgets/recipe_filter_sheet.dart';

class RecipesScreen extends ConsumerStatefulWidget {
  // Future optional app bar support:
  final bool showAppBar;

  const RecipesScreen({
    super.key,
      required this.showAppBar,
  });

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
  String? _readinessFilter;
  String _sort = 'recent';

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadViewMode();
      if (!mounted) return;

      final state = ref.read(recipeListControllerProvider);
      final initialSearch = state.query.q?.trim() ?? '';
      if (_searchCtrl.text != initialSearch) {
        _searchCtrl.value = TextEditingValue(
          text: initialSearch,
          selection: TextSelection.collapsed(offset: initialSearch.length),
        );
        setState(() {});
      }

      if (state.recipes.isEmpty &&
          state.status != RecipeListStatus.loading &&
          state.status != RecipeListStatus.failure) {
        await ref
            .read(recipeListControllerProvider.notifier)
            .applyQuery(state.query);
      }
    });
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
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
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchCtrl.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeListControllerProvider);
    final controller = ref.read(recipeListControllerProvider.notifier);
    final mediaQuery = MediaQuery.of(context);
    final l10n = AppLocalizations.of(context)!;
    final visibleRecipes = _prepareRecipes(state.recipes);
    final hasVerticalObstruction = _verticalObstruction(
      mediaQuery.displayFeatures,
      mediaQuery.size,
    ) !=
        null;
    final showCompactFab =
        mediaQuery.size.width < 600 && !hasVerticalObstruction;

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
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
            final renderGrid = _isGridView;

            return RefreshIndicator(
              onRefresh: _refresh,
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
                  if (state.status == RecipeListStatus.loading &&
                      state.recipes.isNotEmpty)
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        layout.startInset,
                        HoomiSpacing.sm,
                        layout.endInset,
                        0,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: LinearProgressIndicator(
                          semanticsLabel: l10n.recipeListRefreshing,
                        ),
                      ),
                    ),
                  if (state.status == RecipeListStatus.failure &&
                      state.recipes.isNotEmpty)
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        layout.startInset,
                        HoomiSpacing.sm,
                        layout.endInset,
                        0,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _RefreshErrorBanner(
                          message: l10n.recipeListRefreshFailed,
                          retryLabel: l10n.tryLoadingAgain,
                          onRetry: controller.retry,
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
                      renderGrid: renderGrid,
                      textScale: textScale,
                      l10n: l10n,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 96)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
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
        Text(
          l10n.recipeListTitle,
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.08,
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
      onPressed: () => context.push(Routes.recipesNew_),
      icon: const Icon(Icons.add),
      label: Text(l10n.recipeListEmptyCta),
    );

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
            final search = _buildSearchField(context, colors, l10n);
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
        const SizedBox(height: HoomiSpacing.sm),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: state.status == RecipeListStatus.loading &&
              state.recipes.isEmpty
              ? Text(
            l10n.recipeListLoading,
            key: const ValueKey('recipe-loading-label'),
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.inkSoft,
            ),
          )
              : Text(
            l10n.recipeListResultsCount(visibleCount),
            key: ValueKey(visibleCount),
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.inkSoft,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(
      BuildContext context,
      HoomiColors colors,
      AppLocalizations l10n,
      ) {
    return TextField(
      controller: _searchCtrl,
      focusNode: _searchFocusNode,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.recipeListSearchHint,
        prefixIcon: const Icon(Icons.search_outlined),
        suffixIcon: _searchCtrl.text.isEmpty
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
      onChanged: (value) {
        setState(() {});
        _scheduleSearch(value);
      },
      onSubmitted: (value) {
        _searchDebounce?.cancel();
        _queueSearch(value);
      },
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
          tooltip:
          _isGridView ? l10n.recipeListViewList : l10n.recipeListViewGrid,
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

  Widget _buildFilterButton(
      RecipeListState state,
      AppLocalizations l10n,
      ) {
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
        tooltip: l10n.recipeListFilterTooltip,
        onPressed: _showFilterSheet,
      ),
    );
  }

  Widget _buildContent({
    required RecipeListState state,
    required List<RecipeOutSummary> recipes,
    required double availableWidth,
    required double adaptiveWidth,
    required bool renderGrid,
    required double textScale,
    required AppLocalizations l10n,
  }) {
    final controller = ref.read(recipeListControllerProvider.notifier);
    final hasActiveQuery = _hasActiveQuery(state);

    if (state.status == RecipeListStatus.loading && state.recipes.isEmpty) {
      return SliverToBoxAdapter(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: LoadingView(
            message: l10n.recipeListLoading,
            semanticsLabel: l10n.recipeListLoading,
          ),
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
            onRetry: controller.retry,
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
                ? TextButton(
              onPressed: _clearAllFilters,
              child: Text(l10n.recipeListFilteredEmptyCta),
            )
                : FilledButton.icon(
              onPressed: () => context.push(Routes.recipesNew_),
              icon: const Icon(Icons.add),
              label: Text(l10n.recipeListEmptyCta),
            ),
          ),
        ),
      );
    }

    if (renderGrid) {
      final crossAxisCount = _gridColumnCount(adaptiveWidth, textScale);
      final totalSpacing = HoomiSpacing.md * (crossAxisCount - 1);
      final tileWidth = (availableWidth - totalSpacing) / crossAxisCount;
      final extraScale = textScale > 1 ? textScale - 1 : 0.0;
      final detailsExtent = 122 + extraScale * 88;
      final tileExtent = tileWidth * 9 / 16 + detailsExtent;
      return SliverGrid(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              key: ValueKey(recipe.id),
              recipe: recipe,
              onTap: () => context.push(
                Routes.recipesDetail_(id: recipe.id),
              ),
            );
          },
          childCount: recipes.length,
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
            alignment: AlignmentDirectional.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxListWidth),
              child: Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                child: RecipeCard(
                  key: ValueKey(recipe.id),
                  recipe: recipe,
                  isListLayout: true,
                  onTap: () => context.push(
                    Routes.recipesDetail_(id: recipe.id),
                  ),
                ),
              ),
            ),
          );
        },
        childCount: recipes.length,
      ),
    );
  }

  List<RecipeOutSummary> _prepareRecipes(List<RecipeOutSummary> recipes) {
    final filtered = _readinessFilter == null
        ? List<RecipeOutSummary>.from(recipes)
        : recipes
        .where(
          (recipe) =>
      recipe.readiness?.status.toJson() == _readinessFilter,
    )
        .toList(growable: true);

    if (_sort == 'stocked') {
      filtered.sort(
            (a, b) => (b.readiness?.coveragePercent ?? 0).compareTo(
          a.readiness?.coveragePercent ?? 0,
        ),
      );
    }
    return filtered;
  }

  bool _hasActiveQuery(RecipeListState state) {
    final query = state.query;
    return (query.q?.trim().isNotEmpty ?? false) ||
        query.categoryId != null ||
        (query.tag?.isNotEmpty ?? false) ||
        query.favorites == true ||
        _readinessFilter != null;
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

  void _scheduleSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      _searchDebounceDuration,
          () => _queueSearch(value),
    );
  }

  Future<void> _clearSearch() async {
    _searchDebounce?.cancel();
    _searchCtrl.clear();
    setState(() {});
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

        final query = RecipeQuery(
          q: normalizedNext,
          categoryId: current.categoryId,
          tag: current.tag,
          favorites: current.favorites,
        );

        try {
          await ref
              .read(recipeListControllerProvider.notifier)
              .applyQuery(query);
        } catch (_) {
          if (!mounted) return;
          _showQueryFailure();
        }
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
    await _waitForSearchIdle();
    if (!mounted) return;
    final query = ref.read(recipeListControllerProvider).query;
    try {
      await ref
          .read(recipeListControllerProvider.notifier)
          .applyQuery(query);
    } catch (_) {
      if (mounted) _showQueryFailure();
    }
  }

  void _showQueryFailure() {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.recipeListQueryFailed)));
  }

  void _clearAllFilters() {
    _searchDebounce?.cancel();
    _queuedSearch = '';
    _searchCtrl.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _readinessFilter = null;
      _sort = 'recent';
    });
    ref.read(recipeListControllerProvider.notifier).clearFilters();
    unawaited(_queueSearch(''));
  }

  Widget _buildFab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FloatingActionButton(
      heroTag: null,
      tooltip: l10n.recipeListEmptyCta,
      onPressed: () => context.push(Routes.recipesNew_),
      child: const Icon(Icons.add),
    );
  }

  Future<void> _showFilterSheet() async {
    final controller = ref.read(recipeListControllerProvider.notifier);
    final storedQuery = ref.read(recipeListControllerProvider).query;
    final search = _searchCtrl.text.trim();
    final currentQuery = RecipeQuery(
      q: search.isEmpty ? null : search,
      categoryId: storedQuery.categoryId,
      tag: storedQuery.tag,
      favorites: storedQuery.favorites,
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
        currentReadiness: _readinessFilter ?? 'all',
        currentSort: _sort,
        onApply: (query, readiness, sort) async {
          _searchDebounce?.cancel();
          await _waitForSearchIdle();
          if (!mounted) return;
          await controller.applyQuery(query);
          if (!mounted) return;
          setState(() {
            _readinessFilter = readiness == 'all' ? null : readiness;
            _sort = sort;
          });
        },
      ),
    );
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
    final regionInnerInset =
    centeredInset > baseInset ? centeredInset : baseInset;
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

  Rect? _verticalObstruction(
      List<DisplayFeature> features,
      Size screenSize,
      ) {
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

class _RefreshErrorBanner extends StatelessWidget {
  const _RefreshErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Material(
      color: colors.danger.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stackAction = constraints.maxWidth < 520 ||
                MediaQuery.textScalerOf(context).scale(1) > 1.3;
            final messageRow = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(message)),
              ],
            );
            if (stackAction) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  messageRow,
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: onRetry,
                      child: Text(retryLabel),
                    ),
                  ),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: messageRow),
                TextButton(onPressed: onRetry, child: Text(retryLabel)),
              ],
            );
          },
        ),
      ),
    );
  }
}