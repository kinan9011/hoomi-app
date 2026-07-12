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
import '../../features/printing/ui/printing_backup_screen.dart';
import '../../features/printing/ui/printing_dashboard_config_screen.dart';
import '../../features/printing/ui/printing_dashboard_screen.dart';
import '../../features/printing/ui/printing_extra_field_defs_screen.dart';
import '../../features/printing/ui/printing_manufacturers_screen.dart';
import '../../features/printing/ui/printing_materials_screen.dart';
import '../../features/printing/ui/printing_printer_detail_screen.dart';
import '../../features/printing/ui/printing_printers_list_screen.dart';
import '../../features/printing/ui/printing_settings_screen.dart';
import '../../features/printing/ui/printing_spool_create_screen.dart';
import '../../features/printing/ui/printing_spool_detail_screen.dart';
import '../../features/printing/ui/printing_weight_history_screen.dart';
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
import '../../features/utilities/ui/utilities_contract_form_screen.dart';
import '../../features/utilities/ui/utilities_contract_list_screen.dart';
import '../../features/utilities/ui/utilities_dashboard_screen.dart';
import '../../features/utilities/ui/utilities_device_list_screen.dart';
import '../../features/utilities/ui/utilities_meter_detail_screen.dart';
import '../../features/utilities/ui/utilities_meter_form_screen.dart';
import '../../features/utilities/ui/utilities_reading_history_screen.dart';
import '../../features/utilities/ui/utilities_stats_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_budgets_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_calendar_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_create_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_detail_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_import_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_list_screen.dart';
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
  'printingRoot': (c, s) => const PrintingDashboardScreen(),
  'printingCreate': (c, s) => const PrintingSpoolCreateScreen(),
  'printingMaterials': (c, s) => const PrintingMaterialsScreen(),
  'printingManufacturers': (c, s) => const PrintingManufacturersScreen(),
  'printingPrinters': (c, s) => const PrintingPrintersListScreen(),
  'printingPrintersCreate': (c, s) => const PrintingPrintersListScreen(),
  'printingPrinterDetail': (c, s) =>
      PrintingPrinterDetailScreen(printerId: s.pathParameters['id']!),
  'printingPrinterEdit': (c, s) =>
      PrintingPrinterDetailScreen(printerId: s.pathParameters['id']!),
  'printingSettings': (c, s) => const PrintingSettingsScreen(),
  'printingExtraFieldDefs': (c, s) => const PrintingExtraFieldDefsScreen(),
  'printingBackup': (c, s) => const PrintingBackupScreen(),
  'printingDashboardConfig': (c, s) => const PrintingDashboardConfigScreen(),
  'printingInventory': (c, s) {
    final l10n = AppLocalizations.of(c)!;
    final dest = destinationByRoute('/3d-printing/inventory');
    return FeaturePlaceholderView(
      icon: dest?.icon ?? Icons.inventory_2_outlined,
      title: dest?.placeholderTitleBuilder?.call(l10n) ??
          dest?.labelBuilder(l10n) ??
          l10n.featureComingNext,
      body: dest?.placeholderBodyBuilder?.call(l10n) ??
          l10n.modulePlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  },
  'printingLocations': (c, s) {
    final l10n = AppLocalizations.of(c)!;
    final dest = destinationByRoute('/3d-printing/locations');
    return FeaturePlaceholderView(
      icon: dest?.icon ?? Icons.location_on_outlined,
      title: dest?.placeholderTitleBuilder?.call(l10n) ??
          dest?.labelBuilder(l10n) ??
          l10n.featureComingNext,
      body: dest?.placeholderBodyBuilder?.call(l10n) ??
          l10n.modulePlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  },
  'printingSpoolDetail': (c, s) =>
      PrintingSpoolDetailScreen(spoolId: s.pathParameters['id']!),
  'printingSpoolWeightHistory': (c, s) =>
      PrintingWeightHistoryScreen(spoolId: s.pathParameters['id']!),
  'utilitiesRoot': (c, s) => const UtilitiesDashboardScreen(),
  'metersCreate': (c, s) => const UtilitiesMeterFormScreen(),
  'meterDetail': (c, s) =>
      UtilitiesMeterDetailScreen(meterId: s.pathParameters['id']!),
  'meterEdit': (c, s) =>
      UtilitiesMeterFormScreen(meterId: s.pathParameters['id']!),
  'meterContracts': (c, s) =>
      UtilitiesContractListScreen(meterId: s.pathParameters['id']!),
  'meterContractCreate': (c, s) =>
      UtilitiesContractFormScreen(meterId: s.pathParameters['id']!),
  'meterContractEdit': (c, s) => UtilitiesContractFormScreen(
        meterId: s.pathParameters['id']!,
        contractId: s.pathParameters['cid']!,
      ),
  'meterReadings': (c, s) =>
      UtilitiesReadingHistoryScreen(meterId: s.pathParameters['id']!),
  'meterDevices': (c, s) =>
      UtilitiesDeviceListScreen(meterId: s.pathParameters['id']!),
  'meterStats': (c, s) =>
      UtilitiesStatsScreen(meterId: s.pathParameters['id']!),
  'subscriptionTrackerRoot': (c, s) =>
      const SubscriptionTrackerDashboardScreen(),
  'subscriptionTrackerAll': (c, s) => const SubscriptionTrackerListScreen(),
  'subscriptionTrackerCreate': (c, s) =>
      const SubscriptionTrackerCreateScreen(),
  'subscriptionTrackerExpenses': (c, s) =>
      const SubscriptionTrackerExpensesScreen(),
  'subscriptionTrackerCalendar': (c, s) =>
      const SubscriptionTrackerCalendarScreen(),
  'subscriptionTrackerBudgets': (c, s) =>
      const SubscriptionTrackerBudgetsScreen(),
  'subscriptionTrackerImport': (c, s) =>
      const SubscriptionTrackerImportScreen(),
  'subscriptionTrackerDetail': (c, s) => SubscriptionTrackerDetailScreen(
        subscriptionId: s.pathParameters['id']!,
      ),
  'subscriptionTrackerEdit': (c, s) => SubscriptionTrackerCreateScreen(
        subscriptionId: s.pathParameters['id']!,
      ),
};