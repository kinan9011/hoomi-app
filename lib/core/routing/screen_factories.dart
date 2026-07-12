import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/food/ui/food_audit_screen.dart';
import '../../features/food/ui/food_batches_screen.dart';
import '../../features/food/ui/food_by_location_screen.dart';
import '../../features/food/ui/food_categories_screen.dart';
import '../../features/food/ui/food_dashboard_screen.dart';
import '../../features/food/ui/food_item_create_screen.dart';
import '../../features/food/ui/food_item_detail_screen.dart';
import '../../features/food/ui/food_items_list_screen.dart';
import '../../features/recipes/ui/meal_plan_calendar_screen.dart';
import '../../features/recipes/ui/recipe_create_screen.dart';
import '../../features/recipes/ui/recipe_detail_screen.dart';
import '../../features/recipes/ui/recipe_tags_screen.dart';
import '../../features/recipes/ui/recipes_screen.dart';
import '../../features/shopping/ui/shopping_analytics_screen.dart';
import '../../features/shopping/ui/shopping_list_detail_screen.dart';
import '../../features/shopping/ui/shopping_lists_screen.dart';
import '../../features/shopping/ui/shopping_store_detail_screen.dart';
import '../../features/shopping/ui/shopping_stores_screen.dart';
import '../../features/shopping/ui/shopping_templates_screen.dart';
import '../../features/shopping/ui/shopping_trip_screen.dart';
import '../../features/supplies/ui/supplies_batches_screen.dart';
import '../../features/supplies/ui/supplies_categories_screen.dart';
import '../../features/supplies/ui/supplies_list_screen.dart';
import '../../features/supplies/ui/supply_item_create_screen.dart';
import '../../features/supplies/ui/supply_item_detail_screen.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/feature_placeholder_view.dart';
import 'navigation_destinations.dart';

typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

final Map<String, ScreenFactory> screenFactories = {
  'pantryRoot': (c, s) => const FoodDashboardScreen(),
  'pantryFood': (c, s) => const FoodItemsListScreen(),
  'pantryFoodNew': (c, s) => const FoodItemCreateScreen(),
  'pantryFoodCategories': (c, s) => const FoodCategoriesScreen(),
  'pantryFoodByLocation': (c, s) => const FoodByLocationScreen(),
  'pantryFoodAuditGlobal': (c, s) => const FoodAuditScreen(),
  'pantryFoodDetail': (c, s) =>
      FoodItemDetailScreen(itemId: s.pathParameters['id']!),
  'pantryFoodBatches': (c, s) =>
      FoodBatchesScreen(itemId: s.pathParameters['id']!),
  'pantryFoodEdit': (c, s) =>
      FoodItemCreateScreen(itemId: s.pathParameters['id']!),
  'pantryFoodItemAudit': (c, s) =>
      FoodAuditScreen(itemId: s.pathParameters['id']),
  'pantrySupplies': (c, s) => const SuppliesListScreen(),
  'pantrySuppliesNew': (c, s) => const SupplyItemCreateScreen(),
  'pantrySuppliesCategories': (c, s) => const SuppliesCategoriesScreen(),
  'pantrySuppliesDetail': (c, s) =>
      SupplyItemDetailScreen(itemId: s.pathParameters['id']!),
  'pantrySuppliesBatches': (c, s) =>
      SuppliesBatchesScreen(itemId: s.pathParameters['id']!),
  'shoppingRoot': (c, s) {
    final showCreate = s.uri.queryParameters['showCreate'] == 'true';
    return ShoppingListsScreen(showCreateSheet: showCreate);
  },
  'shoppingStores': (c, s) => const ShoppingStoresScreen(),
  'shoppingStoreDetail': (c, s) =>
      ShoppingStoreDetailScreen(storeId: s.pathParameters['id']!),
  'shoppingTemplates': (c, s) => const ShoppingTemplatesScreen(),
  'shoppingAnalytics': (c, s) => const ShoppingAnalyticsScreen(),
  'shoppingListDetail': (c, s) =>
      ShoppingListDetailScreen(listId: s.pathParameters['id']!),
  'shoppingListTrip': (c, s) => ShoppingTripScreen(
        listId: s.pathParameters['id']!,
        storeId: s.uri.queryParameters['storeId'],
      ),
  'recipesRoot': (c, s) => const RecipesScreen(),
  'recipesNew': (c, s) => const RecipeCreateScreen(),
  'recipesCategories': (c, s) {
    final l10n = AppLocalizations.of(c)!;
    final dest = destinationByRoute('/recipes/categories');
    return FeaturePlaceholderView(
      icon: dest?.icon ?? Icons.apps_outlined,
      title: dest?.placeholderTitleBuilder?.call(l10n) ??
          dest?.labelBuilder(l10n) ??
          l10n.featureComingNext,
      body: dest?.placeholderBodyBuilder?.call(l10n) ??
          l10n.modulePlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  },
  'recipesTags': (c, s) => const RecipeTagsScreen(),
  'recipesMealPlan': (c, s) => const MealPlanCalendarScreen(),
  'recipesDetail': (c, s) =>
      RecipeDetailScreen(recipeId: s.pathParameters['id']!),
  'recipesDetailEdit': (c, s) =>
      RecipeCreateScreen(recipeId: s.pathParameters['id']!),
};