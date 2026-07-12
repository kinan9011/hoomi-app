import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/recipe_list_controller.dart';
import '../models/recipe_models.dart';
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

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(recipeListControllerProvider.notifier).applyQuery(const RecipeQuery());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeListControllerProvider);
    final controller = ref.read(recipeListControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == RecipeListStatus.loading && state.recipes.isEmpty) {
      return Scaffold(
        body: const LoadingView(
          message: 'Loading recipes…',
          semanticsLabel: 'Loading recipes…',
        ),
        floatingActionButton: _fab(context),
      );
    }

    if (state.status == RecipeListStatus.failure && state.recipes.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: 'Could not load recipes. Check your connection and try again.',
          retryLabel: 'Retry',
          onRetry: controller.retry,
        ),
        floatingActionButton: _fab(context),
      );
    }

    return Scaffold(
      floatingActionButton: _fab(context),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Recipes'),
            pinned: true,
            leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
            actions: [
              _gridListToggle(colors),
              _filterBadge(state, colors),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (q) => _onSearchChanged(q, state),
                decoration: InputDecoration(
                  hintText: 'Search recipes…',
                  prefixIcon: const Icon(Icons.search_outlined),
                  filled: true,
                  fillColor: colors.surfaceAlt,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            sliver: _buildContent(state, context),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(RecipeListState state, BuildContext context) {
    if (state.recipes.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateView(
          icon: Icons.menu_book_outlined,
          title: 'No recipes yet',
          subtitle: 'Add your first recipe to get started.',
          action: TextButton(
            onPressed: () => context.push(Routes.recipesNew_),
            child: const Text('Add Recipe'),
          ),
        ),
      );
    }

    if (_isGridView) {
      return SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (ctx, i) => RecipeCard(
            recipe: state.recipes[i],
            onTap: () => context.push(Routes.recipesDetail_(id: state.recipes[i].id)),
          ),
          childCount: state.recipes.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
          childAspectRatio: 0.72,
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (ctx, i) => RecipeCard(
          recipe: state.recipes[i],
          onTap: () => context.push(Routes.recipesDetail_(id: state.recipes[i].id)),
        ),
        childCount: state.recipes.length,
      ),
    );
  }

  Widget _fab(BuildContext context) {
    return FloatingActionButton(
      tooltip: 'Add Recipe',
      onPressed: () => context.push(Routes.recipesNew_),
      child: const Icon(Icons.add),
    );
  }

  Widget _gridListToggle(HoomiColors colors) {
    return IconButton(
      icon: Icon(_isGridView ? Icons.view_list_outlined : Icons.grid_view_outlined),
      tooltip: _isGridView ? 'List view' : 'Grid view',
      onPressed: () => setState(() => _isGridView = !_isGridView),
    );
  }

  Widget _filterBadge(RecipeListState state, HoomiColors colors) {
    final count = _activeFilterCount(state);
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.tune_outlined),
          tooltip: 'Filter recipes',
          onPressed: _showFilterSheet,
        ),
        if (count > 0)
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
                  '$count',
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
    );
  }

  int _activeFilterCount(RecipeListState state) {
    return (state.query.tag?.length ?? 0) +
        (state.query.favorites == true ? 1 : 0);
  }

  void _onSearchChanged(String q, RecipeListState state) {
    ref.read(recipeListControllerProvider.notifier).applyQuery(
          RecipeQuery(
            q: q.isEmpty ? null : q,
            tag: state.query.tag,
            favorites: state.query.favorites,
          ),
        );
  }

  void _showFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => RecipeFilterSheet(
        currentQuery: ref.read(recipeListControllerProvider).query,
        onApply: (q) async {
          await ref.read(recipeListControllerProvider.notifier).applyQuery(q);
        },
      ),
    );
  }
}
