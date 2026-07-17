import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../recipes/data/recipe_list_controller.dart';

class ActiveRecipesWidget extends ConsumerWidget {
  const ActiveRecipesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recipeListControllerProvider);
    final items = state.recipes.take(3).toList();

    if (state.status == RecipeListStatus.loading && items.isEmpty) {
      return const SizedBox(
        height: 96,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.status == RecipeListStatus.failure && items.isEmpty) {
      return EmptyStateView(
        icon: Icons.error_outline,
        title: 'Failed to load recipes',
      );
    }
    if (items.isEmpty) {
      return EmptyStateView(
        icon: Icons.menu_book_outlined,
        title: 'No recipes yet',
        subtitle: 'Add your first recipe to get started.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final recipe in items) ...[
          _RecipeRow(recipeId: recipe.id, recipeName: recipe.name),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ],
    );
  }
}

class _RecipeRow extends StatelessWidget {
  const _RecipeRow({required this.recipeId, required this.recipeName});

  final String recipeId;
  final String recipeName;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.menu_book_outlined),
      title: Text(recipeName),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.go(Routes.recipesDetail_(id: recipeId)),
    );
  }
}
