import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../recipes/data/recipes_repository.dart';
import '../../recipes/models/recipe_models.dart';

/// Recipes whose ingredients link this food (`ingredient.foodItem.id`), for
/// the food detail's "Cook it" section. Read-only.
///
/// No server query answers "recipes using food X" (`GET /recipes` filters
/// by name/description, category, tag and favourites only, and its rows
/// carry no ingredients). The cheapest honest match: search recipes by the
/// food's name (first 5 hits), then keep the ones whose detail really links
/// this food — at most 6 GETs, made only while the recipes module is usable.
/// Recipes that never mention the food in their name or description are
/// missed. A failed search gives an empty list (the section hides); a
/// failed candidate is skipped.
final foodRecipeMatchesProvider = FutureProvider.autoDispose
    .family<List<RecipeOut>, ({String id, String name})>((ref, food) async {
      final repository = ref.watch(recipesRepositoryProvider);
      final List<RecipeOutSummary> candidates;
      try {
        candidates = await repository.fetchRecipes(
          RecipeQuery(q: food.name.trim(), page: 1, pageSize: 5),
        );
      } catch (error, stack) {
        printError(error, stack, '[foodRecipeMatches] search failed');
        return const <RecipeOut>[];
      }
      final recipes = await Future.wait([
        for (final candidate in candidates)
          repository
              .fetchRecipe(candidate.id)
              .then<RecipeOut?>(
                (recipe) => recipe,
                onError: (Object error, StackTrace stack) {
                  printError(error, stack, '[foodRecipeMatches] detail failed');
                  return null;
                },
              ),
      ]);
      return [
        for (final recipe in recipes.whereType<RecipeOut>())
          if (recipe.ingredients.any((i) => i.foodItem?.id == food.id)) recipe,
      ];
    });
