// Pantry module REST API path constants — all 4 domains (food, supplies, shopping, recipes, meal-plans).

// ignore_for_file: prefer_single_quotes

abstract final class PantryApiPaths {
  // --- Food ---

  /// List / create food items.
  static const String foodItems = '/api/v1/pantry/food/items';

  /// List / create food categories.
  static const String foodCategories = '/api/v1/pantry/food/categories';

  /// Food safety alerts feed.
  static const String foodSafetyAlerts = '/api/v1/pantry/food/safety-alerts';

  /// Food audit log.
  static const String foodAuditLog = '/api/v1/pantry/food/audit-log';

  /// Barcode search for food items.
  static const String foodBarcodeSearch = '/api/v1/pantry/food/barcode';

  /// Aggregate food stats for the group.
  static const String foodStats = '/api/v1/pantry/food/items/stats';

  /// GET / PATCH / DELETE a single food item.
  static String foodItem(String id) => '/api/v1/pantry/food/items/$id';

  /// Record a consumption event for a food item.
  static String foodItemConsume(String id) => '/api/v1/pantry/food/items/$id/consume';

  /// List / create batches for a food item.
  static String foodItemBatches(String id) => '/api/v1/pantry/food/items/$id/batches';

  /// GET / PATCH / DELETE a specific batch.
  static String foodItemBatch(String itemId, String batchId) =>
      '/api/v1/pantry/food/items/$itemId/batches/$batchId';

  /// GET / PATCH / DELETE a food category.
  static String foodCategory(String id) => '/api/v1/pantry/food/categories/$id';

  // --- Supplies ---

  /// List / create supply items.
  static const String suppliesItems = '/api/v1/pantry/supplies/items';

  /// List / create supply categories.
  static const String suppliesCategories = '/api/v1/pantry/supplies/categories';

  /// Supply stats for the group.
  static const String suppliesStats = '/api/v1/pantry/supplies/stats';

  /// Low-stock alert feed for supplies.
  static const String suppliesLowStock = '/api/v1/pantry/supplies/low-stock';

  /// GET / PATCH / DELETE a single supply item.
  static String suppliesItem(String id) => '/api/v1/pantry/supplies/items/$id';

  /// Record a restock event for a supply item.
  static String suppliesItemRestock(String id) => '/api/v1/pantry/supplies/items/$id/restock';

  /// List / create batches for a supply item.
  static String suppliesItemBatches(String id) => '/api/v1/pantry/supplies/items/$id/batches';

  /// GET / PATCH / DELETE a specific supply batch.
  static String suppliesItemBatch(String itemId, String batchId) =>
      '/api/v1/pantry/supplies/items/$itemId/batches/$batchId';

  /// GET / PATCH / DELETE a supply category.
  static String suppliesCategory(String id) => '/api/v1/pantry/supplies/categories/$id';

  // --- Shopping ---

  /// List / create shopping lists.
  static const String shoppingLists = '/api/v1/pantry/shopping/lists';

  /// List / create stores.
  static const String shoppingStores = '/api/v1/pantry/shopping/stores';

  /// List / create shopping list templates.
  static const String shoppingTemplates = '/api/v1/pantry/shopping/templates';

  /// Shopping analytics dashboard data.
  static const String shoppingAnalytics = '/api/v1/pantry/shopping/analytics';

  /// GET / PATCH / DELETE a shopping list.
  static String shoppingList(String id) => '/api/v1/pantry/shopping/lists/$id';

  /// List / add items to a shopping list.
  static String shoppingListItems(String id) => '/api/v1/pantry/shopping/lists/$id/items';

  /// GET / PATCH / DELETE an item on a shopping list.
  static String shoppingListItem(String listId, String itemId) =>
      '/api/v1/pantry/shopping/lists/$listId/items/$itemId';

  /// Mark a shopping list as complete.
  static String shoppingListComplete(String id) => '/api/v1/pantry/shopping/lists/$id/complete';

  /// Create a shopping list from a template.
  static String shoppingListFromTemplate(String templateId) =>
      '/api/v1/pantry/shopping/templates/$templateId/create-list';

  /// Save a shopping list as a reusable template.
  static String shoppingListSaveAsTemplate(String id) =>
      '/api/v1/pantry/shopping/lists/$id/save-template';

  /// GET / PATCH / DELETE a store.
  static String shoppingStore(String id) => '/api/v1/pantry/shopping/stores/$id';

  /// List / create aisles for a store.
  static String shoppingStoreAisles(String id) => '/api/v1/pantry/shopping/stores/$id/aisles';

  /// GET / PATCH / DELETE a specific aisle.
  static String shoppingStoreAisle(String storeId, String aisleId) =>
      '/api/v1/pantry/shopping/stores/$storeId/aisles/$aisleId';

  /// Category-to-aisle mapping configuration for a store.
  static String shoppingStoreAisleMapping(String storeId) =>
      '/api/v1/pantry/shopping/stores/$storeId/category-mapping';

  /// Optimised trip route for a list at a given store.
  static String shoppingListTrip(String id, String storeId) =>
      '/api/v1/pantry/shopping/lists/$id/trip/$storeId';

  /// GET / PATCH / DELETE a shopping list template.
  static String shoppingTemplate(String id) => '/api/v1/pantry/shopping/templates/$id';

  /// SSE stream for real-time collaboration on a shopping list.
  static String shoppingListSse(String id) => '/api/v1/pantry/shopping/lists/$id/sse';

  // --- Recipes ---

  /// List / create recipes.
  static const String recipes = '/api/v1/pantry/recipes';

  /// List / create recipe categories.
  static const String recipeCategories = '/api/v1/pantry/recipes/categories';

  /// List / create recipe tags.
  static const String recipeTags = '/api/v1/pantry/recipes/tags';

  /// Import a recipe from an external URL or payload.
  static const String recipeImport = '/api/v1/pantry/recipes/import';

  /// Recipe search / filter endpoint.
  static const String recipeSearch = '/api/v1/pantry/recipes/search';

  /// GET / PATCH / DELETE a recipe.
  static String recipe(String id) => '/api/v1/pantry/recipes/$id';

  /// List / add ingredients for a recipe.
  static String recipeIngredients(String id) => '/api/v1/pantry/recipes/$id/ingredients';

  /// GET / PATCH / DELETE a specific ingredient.
  static String recipeIngredient(String recipeId, String ingredientId) =>
      '/api/v1/pantry/recipes/$recipeId/ingredients/$ingredientId';

  /// List / create steps for a recipe.
  static String recipeSteps(String id) => '/api/v1/pantry/recipes/$id/steps';

  /// GET / PATCH / DELETE a specific step.
  static String recipeStep(String recipeId, String stepId) =>
      '/api/v1/pantry/recipes/$recipeId/steps/$stepId';

  /// Upload / replace a photo for a recipe step.
  static String recipeStepPhoto(String recipeId, String stepId) =>
      '/api/v1/pantry/recipes/$recipeId/steps/$stepId/photo';

  /// List / upload photos for a recipe.
  static String recipePhotos(String id) => '/api/v1/pantry/recipes/$id/photos';

  /// GET / DELETE a specific recipe photo.
  static String recipePhoto(String recipeId, String photoId) =>
      '/api/v1/pantry/recipes/$recipeId/photos/$photoId';

  /// Set a photo as the recipe cover.
  static String recipePhotoCover(String recipeId, String photoId) =>
      '/api/v1/pantry/recipes/$recipeId/photos/$photoId/cover';

  /// Attach a tag to a recipe (POST).
  static String recipeTagAttach(String id) => '/api/v1/pantry/recipes/$id/tags';

  /// Detach a tag from a recipe (DELETE).
  static String recipeTagDetach(String recipeId, String tagId) =>
      '/api/v1/pantry/recipes/$recipeId/tags/$tagId';

  /// Toggle favourite status for a recipe.
  static String recipeFavorite(String id) => '/api/v1/pantry/recipes/$id/favorite';

  /// Compute pantry readiness for a recipe.
  static String recipeReadiness(String id) => '/api/v1/pantry/recipes/$id/readiness';

  /// List related recipes.
  static String recipeRelated(String id) => '/api/v1/pantry/recipes/$id/related';

  /// Link / unlink a related recipe.
  static String recipeRelatedLink(String recipeId, String relatedId) =>
      '/api/v1/pantry/recipes/$recipeId/related/$relatedId';

  /// Add recipe ingredients to a shopping list.
  static String recipeAddToShoppingList(String id) =>
      '/api/v1/pantry/recipes/$id/add-to-shopping';

  /// GET / PATCH / DELETE a recipe category.
  static String recipeCategory(String id) => '/api/v1/pantry/recipes/categories/$id';

  /// GET / PATCH / DELETE a recipe tag.
  static String recipeTag(String id) => '/api/v1/pantry/recipes/tags/$id';

  // --- Meal Planning ---

  /// List / create meal plans.
  static const String mealPlans = '/api/v1/pantry/meal-plans';

  /// GET / PATCH / DELETE a meal plan.
  static String mealPlan(String id) => '/api/v1/pantry/meal-plans/$id';

  /// List / create entries within a meal plan.
  static String mealPlanEntries(String id) => '/api/v1/pantry/meal-plans/$id/entries';

  /// GET / PATCH / DELETE a specific meal plan entry.
  static String mealPlanEntry(String planId, String entryId) =>
      '/api/v1/pantry/meal-plans/$planId/entries/$entryId';

  /// Generate a shopping list from a meal plan.
  static String mealPlanToShoppingList(String id) =>
      '/api/v1/pantry/meal-plans/$id/shopping-list';

  /// Nutritional summary for a meal plan.
  static String mealPlanNutrition(String id) => '/api/v1/pantry/meal-plans/$id/nutrition';
}
