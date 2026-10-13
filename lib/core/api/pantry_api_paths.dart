// Pantry module REST API path constants — all 4 domains (food, supplies, shopping, recipes, meal-plans).

// ignore_for_file: prefer_single_quotes

abstract final class PantryApiPaths {
  // --- Food ---

  /// GET (paginated `{items,total}`; query keys: see `FoodItemQuery`) /
  /// POST (201, body `FoodItemCreate`, 409 on duplicate name) food items.
  static const String foodItems = '/api/v1/food/items';

  /// GET (plain array, name A→Z, with `itemCount`) / POST (201; 409
  /// `conflict` on a duplicate name) categories. Publishes `food.mutation`.
  static const String foodCategories = '/api/v1/food/categories';

  /// GET active food recalls (warnings) for the group — plain array.
  static const String foodSafetyAlerts = '/api/v1/food/warnings';

  /// Trigger a full-group warning re-match and return refreshed list.
  static const String foodWarningsCheck = '/api/v1/food/warnings/check';

  /// GET `{expiredCount, expiringSoonCount}` (expired: <= today;
  /// soon: after today, within 7 days).
  static const String foodExpiryStats = '/api/v1/food/expiry-stats';

  /// GET `[{locationId, locationName, count}]`, largest first; the
  /// no-location bucket has `locationId: ''`.
  static const String foodItemsByLocation = '/api/v1/food/items/by-location';

  /// GET `{entries,total}`, newest first; filters `foodItemId`, `action`,
  /// `from`/`to`; `limit` (default 5, max 200) and `offset`.
  static const String foodAuditLog = '/api/v1/food/audit';

  /// GET `?ean=` (8–14 digits) → OpenFoodFacts product; 404 unknown,
  /// 429 after 30 lookups/min per group.
  static const String foodBarcodeSearch = '/api/v1/food/barcode';

  /// GET `{totalItems, expiringSoon, stockValue (cents), healthScore}`;
  /// optional `?days=` expiring window (default 7).
  static const String foodStats = '/api/v1/food/items/stats';

  /// GET / PUT (replaces every field) / DELETE (204) a single food item.
  static String foodItem(String id) => '/api/v1/food/items/$id';

  /// PATCH `{quantity>0}` (fractional allowed) — consumes across batches
  /// first-expiry-first; over-consuming answers 422 `validation_failed`.
  static String foodItemConsume(String id) => '/api/v1/food/items/$id/consume';

  /// PUT (no body) — marks only the earliest-expiring active batch consumed;
  /// 409 `conflict` when every batch is already consumed.
  static String foodItemMarkConsumed(String id) =>
      '/api/v1/food/items/$id/mark-consumed';

  /// GET (plain array, earliest expiry first) / POST (201, quantity > 0)
  /// batches of a food item.
  static String foodItemBatches(String id) => '/api/v1/food/items/$id/batches';

  /// PUT (omitted = unchanged, `""` clears) / DELETE (204) a batch; 409
  /// `conflict` on a duplicate batch number.
  static String foodItemBatch(String itemId, String batchId) =>
      '/api/v1/food/items/$itemId/batches/$batchId';

  /// GET `[{id, createdAt, price, previousPrice}]` (cents), newest first.
  static String foodItemPriceHistory(String id) =>
      '/api/v1/food/items/$id/price-history';

  /// GET / PUT / DELETE (204; items keep existing, uncategorised) a category.
  static String foodCategory(String id) => '/api/v1/food/categories/$id';

  // --- Supplies ---

  /// List / create supply items.
  static const String suppliesItems = '/api/v1/supplies/items';

  /// List / create supply categories.
  static const String suppliesCategories = '/api/v1/supplies/categories';

  /// Supply stats for the group.
  static const String suppliesStats = '/api/v1/supplies/stats';

  /// GET / PUT / DELETE a single supply item.
  static String suppliesItem(String id) => '/api/v1/supplies/items/$id';

  /// Record a restock event for a supply item.
  static String suppliesItemRestock(String id) =>
      '/api/v1/supplies/items/$id/restock';

  /// Record a consumption event for a supply item (decrements quantity).
  static String suppliesItemConsume(String id) =>
      '/api/v1/supplies/items/$id/consume';

  /// List / create batches for a supply item.
  static String suppliesItemBatches(String id) =>
      '/api/v1/supplies/items/$id/batches';

  /// GET / PATCH / DELETE a specific supply batch.
  static String suppliesItemBatch(String itemId, String batchId) =>
      '/api/v1/supplies/items/$itemId/batches/$batchId';

  /// GET / PATCH / DELETE a supply category.
  static String suppliesCategory(String id) =>
      '/api/v1/supplies/categories/$id';

  // --- Shopping ---

  /// List / create shopping lists.
  static const String shoppingLists = '/api/v1/shopping/lists';

  /// List / create stores.
  static const String shoppingStores = '/api/v1/shopping/stores';

  /// GET / PUT (full replace) / DELETE a shopping list.
  static String shoppingList(String id) => '/api/v1/shopping/lists/$id';

  /// List / add items to a shopping list.
  static String shoppingListItems(String id) =>
      '/api/v1/shopping/lists/$id/items';

  /// GET / PUT (full replace) / DELETE an item on a shopping list.
  static String shoppingListItem(String listId, String itemId) =>
      '/api/v1/shopping/lists/$listId/items/$itemId';

  /// Toggle checked status of a shopping list item.
  static String shoppingListItemToggle(String listId, String itemId) =>
      '/api/v1/shopping/lists/$listId/items/$itemId/toggle';

  /// Mark a shopping list as complete.
  static String shoppingListComplete(String id) =>
      '/api/v1/shopping/lists/$id/complete';

  /// PATCH: archive a shopping list.
  static String shoppingListArchive(String id) =>
      '/api/v1/shopping/lists/$id/archive';

  /// Restore an archived list (to completed if it had been, else active).
  static String shoppingListUnarchive(String id) =>
      '/api/v1/shopping/lists/$id/unarchive';

  /// Save a shopping list as a reusable template.
  static String shoppingListSaveAsTemplate(String id) =>
      '/api/v1/shopping/lists/$id/save-as-template';

  /// Create a shopping list from an existing template id.
  static String shoppingListFromTemplate(String templateId) =>
      '/api/v1/shopping/lists/from-template/$templateId';

  /// GET / PUT (full replace) / DELETE a store.
  static String shoppingStore(String id) => '/api/v1/shopping/stores/$id';

  /// SSE stream for real-time collaboration on a shopping list.
  static String shoppingListSse(String id) => '/api/v1/shopping/lists/$id/sse';

  /// Items without food/supplies link after complete (foodItemId == null && suppliesItemId == null).
  static String shoppingListUnlinkedItems(String id) =>
      '/api/v1/shopping/lists/$id/unlinked-items';

  /// Items added since template creation.
  static String shoppingListNewItems(String id) =>
      '/api/v1/shopping/lists/$id/new-items';

  /// Push selected items back to source template.
  static String shoppingListSyncItems(String id) =>
      '/api/v1/shopping/lists/$id/sync-items';

  /// Move item to another list (single id, no list_id).
  static String shoppingItemMove(String id) =>
      '/api/v1/shopping/items/$id/move';

  /// Upload an item photo (multipart, `file` field).
  static String shoppingItemPhotoUpload(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Download an item photo as bytes.
  static String shoppingItemPhotoServe(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Delete an item photo.
  static String shoppingItemPhotoDelete(String id) =>
      '/api/v1/shopping/items/$id/photo';

  /// Shopping analytics: per-period spending totals.
  static String shoppingAnalyticsSpending(String? period, int? months) {
    final q = <String, String>{};
    if (period != null) q['period'] = period;
    if (months != null) q['months'] = '$months';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/spending$qs';
  }

  /// Shopping analytics: most-frequently purchased items.
  static String shoppingAnalyticsFrequency(int? limit) {
    final q = <String, String>{};
    if (limit != null) q['limit'] = '$limit';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/frequency$qs';
  }

  /// Shopping analytics: seasonal suggestions for current/picked month.
  static String shoppingAnalyticsSeasonal(int? month) {
    final q = <String, String>{};
    if (month != null) q['month'] = '$month';
    final qs = q.isEmpty ? '' : '?${Uri(queryParameters: q).query}';
    return '/api/v1/shopping/analytics/seasonal$qs';
  }

  // --- Recipes ---

  /// List / create recipes.
  static const String recipes = '/api/v1/recipes';

  /// Scrape a recipe from a public URL (returns preview payload).
  static const String recipeScrape = '/api/v1/recipes/scrape';

  /// Import a recipe from an external URL or payload.
  static const String recipeImport = '/api/v1/recipes/import';

  /// List / create recipe tags.
  static const String recipeTags = '/api/v1/recipes/tags';

  /// Shopping price history feed.
  static const String shoppingPriceHistory = '/api/v1/shopping/price-history';

  /// GET / PUT / DELETE a recipe.
  static String recipe(String id) => '/api/v1/recipes/$id';

  /// List / add ingredients for a recipe.
  static String recipeIngredients(String id) =>
      '/api/v1/recipes/$id/ingredients';

  /// Reorder a recipe's ingredients (PUT `{ingredientIds}`).
  static String recipeIngredientsReorder(String id) =>
      '/api/v1/recipes/$id/ingredients/reorder';

  /// PUT / DELETE a specific ingredient (no recipeId in path).
  static String recipeIngredient(String ingredientId) =>
      '/api/v1/recipes/ingredients/$ingredientId';

  /// List / create steps for a recipe.
  static String recipeSteps(String id) => '/api/v1/recipes/$id/steps';

  /// PUT / DELETE a specific step (no recipeId in path).
  static String recipeStep(String stepId) => '/api/v1/recipes/steps/$stepId';

  /// Reorder steps for a recipe (PUT).
  static String recipeStepsReorder(String id) =>
      '/api/v1/recipes/$id/steps/reorder';

  /// Upload / replace a photo for a recipe step (POST).
  static String recipeStepPhoto(String stepId) =>
      '/api/v1/recipes/steps/$stepId/photo';

  /// List / upload photos for a recipe.
  static String recipePhotos(String id) => '/api/v1/recipes/$id/photos';

  /// PUT / DELETE a specific recipe photo (no recipeId in path).
  static String recipePhoto(String photoId) =>
      '/api/v1/recipes/photos/$photoId';

  /// Set a photo as the recipe cover (PUT, no recipeId in path).
  static String recipePhotoCover(String photoId) =>
      '/api/v1/recipes/photos/$photoId/cover';

  /// Serve a photo's binary file (GET).
  static String recipePhotoFile(String photoId) =>
      '/api/v1/recipes/photos/$photoId/file';

  /// Reorder photos for a recipe (PUT).
  static String recipePhotosReorder(String id) =>
      '/api/v1/recipes/$id/photos/reorder';

  /// Attach a tag to a recipe (POST, tagId is in path, no body).
  static String recipeTagAttach(String recipeId, String tagId) =>
      '/api/v1/recipes/$recipeId/tags/$tagId';

  /// Detach a tag from a recipe (DELETE).
  static String recipeTagDetach(String recipeId, String tagId) =>
      '/api/v1/recipes/$recipeId/tags/$tagId';

  /// Toggle favourite status for a recipe.
  static String recipeFavorite(String id) => '/api/v1/recipes/$id/favorite';

  /// Link a related recipe (POST).
  static String recipeLinkAdd(String recipeId, String targetId) =>
      '/api/v1/recipes/$recipeId/links/$targetId';

  /// Unlink a related recipe (DELETE).
  static String recipeLinkRemove(String recipeId, String targetId) =>
      '/api/v1/recipes/$recipeId/links/$targetId';

  /// Add recipe ingredients to a shopping list.
  static String recipeAddToShoppingList(String id) =>
      '/api/v1/recipes/$id/add-to-list';

  /// PUT / DELETE a recipe tag (no separate GET endpoint).
  static String recipeTag(String id) => '/api/v1/recipes/tags/$id';

  // ──────────────────────────────────────────────────────────────────────────
  // Phantom paths removed in Phase 94 — backend has no separate endpoints for
  // recipe categories, readiness, related. Categories live in food module;
  // readiness and related recipes are embedded in `RecipeOut`.
  // Removed: recipeCategories, recipeCategory(id), recipeReadiness(id),
  //          recipeRelated(id), recipeRelatedLink(recipeId, relatedId)
  // Use `foodCategories` / `foodCategory(id)` for recipe categories.
  // ──────────────────────────────────────────────────────────────────────────

  // --- Meal Planning ---

  /// List / create meal plans.
  static const String mealPlans = '/api/v1/meal-plans';

  /// GET / PATCH / DELETE a meal plan.
  static String mealPlan(String id) => '/api/v1/meal-plans/$id';

  // ──────────────────────────────────────────────────────────────────────────
  // Phantom paths removed in Phase 93 — backend only mounts GET/POST/DELETE
  // on `/meal-plans` and `/meal-plans/{id}` (no entries, no shopping-list
  // generation, no nutrition). See `pantry/docs/api/divergences.md` #9.
  // Removed: mealPlanEntries, mealPlanEntry, mealPlanToShoppingList,
  //          mealPlanNutrition
  // ──────────────────────────────────────────────────────────────────────────

  // --- SSE ---

  /// POST /api/v1/sse/token — issues a short-lived (5 min, 64-char hex)
  /// single-use token used as `?access_token=<hex>` for the shopping-list
  /// SSE stream. Requires normal JWT auth. See `v1_ctrl_sse_token.go`.
  static const String sseToken = '/api/v1/sse/token';
}
