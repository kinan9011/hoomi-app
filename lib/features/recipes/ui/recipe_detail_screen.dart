import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../data/recipe_detail_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/recipe_add_to_list_sheet.dart';
import 'widgets/recipe_gallery_strip.dart';
import 'widgets/recipe_ingredient_row.dart';
import 'widgets/recipe_readiness_badge.dart';
import 'widgets/recipe_step_row.dart';
import 'widgets/recipe_tag_row.dart';
import 'widgets/recipe_card.dart';

class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recipeDetailControllerProvider(recipeId));
    final controller = ref.read(recipeDetailControllerProvider(recipeId).notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    ref.listen(
      recipeDetailControllerProvider(recipeId).select((s) => s.deleteStatus),
      (prev, next) {
        if (next == RecipeMutationStatus.success) {
          controller.clearDeleteFeedback();
          if (context.mounted) {
            context.pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(const SnackBar(content: Text('Recipe deleted')));
          }
        }
      },
    );

    if (state.status == RecipeDetailStatus.loading) {
      return Scaffold(
        appBar: AppBar(),
        body: const LoadingView(
          message: 'Loading recipe…',
          semanticsLabel: 'Loading recipe…',
        ),
      );
    }

    if (state.status == RecipeDetailStatus.failure || state.detail == null) {
      return Scaffold(
        appBar: AppBar(),
        body: ErrorView(
          message: 'Could not load recipe.',
          retryLabel: 'Retry',
          onRetry: controller.retry,
        ),
      );
    }

    final recipe = state.detail!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(
              recipe.name,
              overflow: TextOverflow.ellipsis,
            ),
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  recipe.isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
                  color: recipe.isFavorite ? colors.danger : null,
                ),
                onPressed: controller.toggleFavorite,
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit',
                onPressed: () => context.push('${AppRoutes.recipeDetail(recipeId)}/edit'),
              ),
              IconButton(
                icon: Icon(Icons.delete_outlined, color: colors.danger),
                tooltip: 'Delete',
                onPressed: () => _onDelete(context, recipeId, ref),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: _body(context, recipe, colors, textTheme, controller),
          ),
        ],
      ),
    );
  }

  void _onDelete(BuildContext context, String id, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outlined,
        title: 'Delete Recipe',
        description:
            'This will permanently delete the recipe and all its data. This cannot be undone.',
        destructiveLabel: 'Delete Recipe',
        keepLabel: 'Keep',
        onConfirm: () {
          ref.read(recipeDetailControllerProvider(id).notifier).deleteRecipe();
        },
      ),
    );
  }

  Widget _body(
    BuildContext context,
    RecipeOut recipe,
    HoomiColors colors,
    TextTheme textTheme,
    RecipeDetailController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: HoomiSpacing.md),
          _coverHeader(recipe, colors, textTheme),
          _addToListButton(context, recipeId, colors),
          const SizedBox(height: HoomiSpacing.lg),
          _ingredientsSection(recipe, colors, textTheme),
          const SizedBox(height: HoomiSpacing.xl),
          _stepsSection(recipe, textTheme),
          const SizedBox(height: HoomiSpacing.xl),
          if (recipe.photos.isNotEmpty) ...[
            _gallerySection(recipe, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
          if (recipe.tags.isNotEmpty) ...[
            _tagsSection(recipe, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
          if (recipe.relatedRecipes.isNotEmpty) ...[
            _relatedSection(recipe, context, textTheme),
            const SizedBox(height: HoomiSpacing.xl),
          ],
        ],
      ),
    );
  }

  Widget _coverHeader(RecipeOut recipe, HoomiColors colors, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: recipe.coverUrl != null
              ? AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(recipe.coverUrl!, fit: BoxFit.cover),
                )
              : AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: colors.surfaceAlt,
                    child: Icon(Icons.image_outlined, size: 48, color: colors.inkMuted),
                  ),
                ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Row(
          children: [
            Icon(Icons.timer_outlined, size: 16, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              recipe.prepTime > 0 ? '${recipe.prepTime} min' : '—',
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Icon(Icons.people_outlined, size: 16, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              recipe.servings > 0 ? '${recipe.servings} servings' : '—',
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeReadinessBadge(readiness: recipe.readiness),
        if (recipe.description.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(recipe.description, style: textTheme.bodyLarge),
        ],
      ],
    );
  }

  Widget _addToListButton(BuildContext context, String id, HoomiColors colors) {
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.md),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: const Icon(Icons.add_shopping_cart_outlined),
          label: const Text('Add to Shopping List'),
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(HoomiSpacing.radiusXl),
              ),
            ),
            builder: (_) => RecipeAddToListSheet(
              recipeId: id,
              rangeKey: _currentMonthRangeKey(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _ingredientsSection(RecipeOut recipe, HoomiColors colors, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Ingredients'),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recipe.ingredients.length,
          separatorBuilder: (ctx, idx) =>
              Divider(color: colors.hairlineSoft, height: 1),
          itemBuilder: (_, i) =>
              RecipeIngredientRow(ingredient: recipe.ingredients[i]),
        ),
      ],
    );
  }

  Widget _stepsSection(RecipeOut recipe, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Steps'),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recipe.steps.length,
          itemBuilder: (_, i) => RecipeStepRow(step: recipe.steps[i]),
        ),
      ],
    );
  }

  Widget _gallerySection(RecipeOut recipe, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Gallery'),
        const SizedBox(height: HoomiSpacing.md),
        RecipeGalleryStrip(photos: recipe.photos),
      ],
    );
  }

  Widget _tagsSection(RecipeOut recipe, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Tags'),
        const SizedBox(height: HoomiSpacing.sm),
        RecipeTagRow(tags: recipe.tags),
      ],
    );
  }

  Widget _relatedSection(RecipeOut recipe, BuildContext context, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'Related Recipes'),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: recipe.relatedRecipes.length,
            separatorBuilder: (ctx, idx) => const SizedBox(width: HoomiSpacing.sm),
            itemBuilder: (_, i) {
              final r = recipe.relatedRecipes[i];
              return SizedBox(
                width: 160,
                child: RecipeCard(
                  recipe: r,
                  onTap: () => context.push(AppRoutes.recipeDetail(r.id)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _currentMonthRangeKey() {
    final now = DateTime.now();
    final lastDay = DateTime(now.year, now.month + 1, 0).day;
    String pad2(int n) => n.toString().padLeft(2, '0');
    return '${now.year}-${pad2(now.month)}-01,${now.year}-${pad2(now.month)}-${pad2(lastDay)}';
  }
}
