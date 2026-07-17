import 'dart:async';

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
  const RecipesScreen({super.key});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  bool _isGridView = true;
  late TextEditingController _searchCtrl;
  late final FocusNode _searchFocusNode;
  Timer? _searchDebounce;
  String? _readinessFilter; // client-side filter on top of server query
  String _sort = 'recent';

  static const _viewModeKey = 'recipe-view-mode';

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadViewMode();
      if (!mounted) return;
      ref
          .read(recipeListControllerProvider.notifier)
          .applyQuery(const RecipeQuery());
    });
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadViewMode() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = prefs.getString(_viewModeKey);
    if (mode == 'grid' || mode == 'list') {
      setState(() => _isGridView = mode == 'grid');
    }
  }

  Future<void> _saveViewMode(bool grid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_viewModeKey, grid ? 'grid' : 'list');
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    if (state.status == RecipeListStatus.loading && state.recipes.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.recipeListLoading,
          semanticsLabel: l10n.recipeListLoading,
        ),
        floatingActionButton: _fab(context),
      );
    }

    if (state.status == RecipeListStatus.failure && state.recipes.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.foodItemsError,
          retryLabel: l10n.tryLoadingAgain,
          onRetry: controller.retry,
        ),
        floatingActionButton: _fab(context),
      );
    }

    return Scaffold(
      floatingActionButton: _fab(context),
      body: Center(
        child:  CustomScrollView(
            slivers: [
              // SliverAppBar(
              //   title: Text(l10n.recipeListTitle),
              //   pinned: true,
              //   leading: IconButton(
              //     icon: const Icon(Icons.arrow_back),
              //     onPressed: () => context.go(Routes.dashboard_),
              //   ),
              // ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                    HoomiSpacing.md,
                    0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          focusNode: _searchFocusNode,
                          decoration: InputDecoration(
                            hintText: l10n.recipeListSearchHint,
                            prefixIcon: const Icon(Icons.search_outlined),
                            suffixIcon:
                                _searchFocusNode.hasFocus ||
                                    _searchCtrl.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      if (_searchCtrl.text.isNotEmpty) {
                                        _searchCtrl.clear();
                                      } else {
                                        _searchFocusNode.unfocus();
                                      }
                                      setState(() {});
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
                          ),
                          onChanged: (q) {
                            _onSearchChanged(q);
                            setState(() {});
                          },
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
                                    _gridListToggle(colors, l10n),
                                    _filterBadge(state, colors, l10n),
                                    IconButton(
                                      onPressed: () =>
                                          context.push(Routes.recipesTags_),
                                      icon: const Icon(Icons.tag),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          context.push(Routes.recipesMealPlan_),
                                      icon: const Icon(Icons.calendar_month),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                sliver: _buildContent(state, context, l10n),
              ),
            ],
          ),
      ),
    );
  }

  Widget _buildContent(
    RecipeListState state,
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final all = state.recipes;
    if (all.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateView(
          icon: Icons.menu_book_outlined,
          title: l10n.recipeListEmpty,
          subtitle: l10n.recipeListEmptyBody,
          action: TextButton(
            onPressed: () => context.push(Routes.recipesNew_),
            child: Text(l10n.recipeListEmptyCta),
          ),
        ),
      );
    }

    final filtered = _readinessFilter == null
        ? all
        : all
              .where((r) => r.readiness?.status.toJson() == _readinessFilter)
              .toList();
    final sorted = [...filtered];
    if (_sort == 'stocked') {
      sorted.sort(
        (a, b) => (b.readiness?.coveragePercent ?? 0).compareTo(
          a.readiness?.coveragePercent ?? 0,
        ),
      );
    }

    final hasFilter =
        _readinessFilter != null || state.query != const RecipeQuery();
    if (sorted.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.recipeListFilteredEmpty,
          subtitle: l10n.recipeListFilteredEmptyBody,
          action: hasFilter
              ? TextButton(
                  onPressed: () {
                    _readinessFilter = null;
                    _searchCtrl.clear();
                    _sort = 'recent';
                    ref
                        .read(recipeListControllerProvider.notifier)
                        .clearFilters();
                  },
                  child: Text(l10n.recipeListFilteredEmptyCta),
                )
              : null,
        ),
      );
    }

    if (_isGridView) {
      final screenWidth = MediaQuery.sizeOf(context).width;
      final crossAxisCount = (screenWidth / 180).floor().clamp(2, 6);
      return SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (ctx, i) => RecipeCard(
            recipe: sorted[i],
            onTap: () => context.push(Routes.recipesDetail_(id: sorted[i].id)),
          ),
          childCount: sorted.length,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
          childAspectRatio: 0.58,
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (ctx, i) => Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
          child: RecipeCard(
            recipe: sorted[i],
            onTap: () => context.push(Routes.recipesDetail_(id: sorted[i].id)),
          ),
        ),
        childCount: sorted.length,
      ),
    );
  }

  Widget _fab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FloatingActionButton(
      tooltip: l10n.recipeListEmptyCta,
      onPressed: () => context.push(Routes.recipesNew_),
      child: const Icon(Icons.add),
    );
  }

  Widget _gridListToggle(HoomiColors colors, AppLocalizations l10n) {
    return IconButton(
      icon: Icon(
        _isGridView ? Icons.view_list_outlined : Icons.grid_view_outlined,
      ),
      tooltip: _isGridView ? l10n.recipeListViewList : l10n.recipeListViewGrid,
      onPressed: () {
        setState(() => _isGridView = !_isGridView);
        _saveViewMode(_isGridView);
      },
    );
  }

  Widget _filterBadge(RecipeListState state, HoomiColors colors, AppLocalizations l10n) {
    final count = _activeFilterCount(state);
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      backgroundColor: colors.accent,
      textColor: colors.accentInk,
      offset: const Offset(-8, 8),
      child: IconButton(
        icon: const Icon(Icons.tune_outlined),
        tooltip: l10n.recipeListFilterTooltip,
        onPressed: _showFilterSheet,
      ),
    );
  }

  int _activeFilterCount(RecipeListState state) {
    final q = state.query;
    return (q.categoryId != null ? 1 : 0) +
        (q.tag?.length ?? 0) +
        (q.favorites == true ? 1 : 0) +
        (_readinessFilter != null ? 1 : 0);
  }

  void _onSearchChanged(String q) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      final current = ref.read(recipeListControllerProvider).query;
      ref
          .read(recipeListControllerProvider.notifier)
          .applyQuery(
            RecipeQuery(
              q: q.isEmpty ? null : q,
              categoryId: current.categoryId,
              tag: current.tag,
              favorites: current.favorites,
            ),
          );
    });
  }

  Future<void> _showFilterSheet() async {
    final controller = ref.read(recipeListControllerProvider.notifier);
    final currentQuery = ref.read(recipeListControllerProvider).query;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => RecipeFilterSheet(
        currentQuery: currentQuery,
        currentReadiness: _readinessFilter ?? 'all',
        currentSort: _sort,
        onApply: (q, readiness, sort) async {
          await controller.applyQuery(q);
          if (!mounted) return;
          setState(() {
            _readinessFilter = readiness == 'all' ? null : readiness;
            _sort = sort;
          });
        },
      ),
    );
  }
}
