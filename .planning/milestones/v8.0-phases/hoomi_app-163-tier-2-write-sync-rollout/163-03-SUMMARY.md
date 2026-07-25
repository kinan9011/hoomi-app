# Plan 163-03: CachedRecipes + CachedTemplates — Summary

## Outcome
Replicated the maintenance decorator pattern for `recipes` and `templates`.

## What was built
- `lib/features/recipes/data/cached_recipes_repository.dart` — `CachedRecipesRepository implements RecipesRepository` (~30 pass-through methods for sub-resources: ingredients, steps, photos, tags, categories, favorites, related, shopping list).
- `lib/features/recipes/data/cached_recipes_repository_provider.dart` — provider.
- `lib/features/templates/data/cached_templates_repository.dart` — `CachedTemplatesRepository implements TemplatesRepository`.
- `lib/features/templates/data/cached_templates_repository_provider.dart` — provider.
- 2 test files: 8 + 6 = 14 behavior tests.

## Surface (decorated CRUD only)
- **Recipes**: `fetchRecipes`, `fetchRecipe`, `createRecipe`, `updateRecipe`, `deleteRecipe` (full outbox + cache). `recipe_add_to_list` and other sub-resource mutations pass through to the inner (D-04: shopping-list mutation, out of scope).
- **Templates**: `fetchTemplates`, `fetchTemplate`, `createTemplate`, `updateTemplate`, `deleteTemplate` (full outbox + cache). `duplicateTemplate` and `createItemFromTemplate` pass through.

## Tests
14 / 14 pass.

## Notes
- `recipe_add_to_list` is intentionally NOT wrapped. The recipe detail screen calling it will go to network; that is the documented Phase 162 + 163 boundary (shopping stays read-only-offline per Phase 162 D-15).
- The RecipesRepository surface is large (30+ methods); the sub-resource methods are pass-throughs to the inner repository. Future work can wrap them with their own entity types.

## Commit
`0e9684a8 feat(163-03): CachedRecipes + CachedTemplates + 14 tests`
