import 'package:flutter/material.dart';
import '../../features/items/ui/trash_bin_screen.dart';
import '../../features/expenses/ui/expenses_envelopes_screen.dart';
import '../../features/expenses/ui/expenses_clusters_screen.dart';
import '../../features/_shared/module_off_notice.dart';
import 'package:go_router/go_router.dart';

import '../../features/calendar/ui/calendar_screen.dart';
import '../offline/requires_connection_screen.dart';
import '../../features/dashboard/ui/dashboard_screen.dart';
import '../../features/migration/ui/homebox_import_screen.dart';
import '../../features/migration/models/migration_models.dart';
import '../../features/migration/ui/import_hub_screen.dart';
import '../../features/migration/ui/live_import_screen.dart';
import '../../features/migration/ui/spoolman_import_screen.dart';
import '../../features/expenses/ui/expenses_account_detail_screen.dart';
import '../../features/expenses/ui/expenses_account_form_screen.dart';
import '../../features/expenses/ui/expenses_account_list_screen.dart';
import '../../features/expenses/ui/expenses_budget_detail_screen.dart';
import '../../features/expenses/ui/expenses_budget_form_screen.dart';
import '../../features/expenses/ui/expenses_budget_list_screen.dart';
import '../../features/expenses/ui/expenses_category_form_screen.dart';
import '../../features/expenses/ui/expenses_category_list_screen.dart';
import '../../features/expenses/ui/expenses_category_reorder_screen.dart';
import '../../features/expenses/ui/expenses_exchange_rates_screen.dart';
import '../../features/expenses/ui/expenses_explorer_form_screen.dart';
import '../../features/expenses/ui/expenses_explorer_results_screen.dart';
import '../../features/expenses/ui/expenses_explorers_screen.dart';
import '../../features/expenses/ui/expenses_format_preferences_screen.dart';
import '../../features/expenses/ui/expenses_import_screen.dart';
import '../../features/expenses/ui/expenses_settings_screen.dart';
import '../../features/expenses/ui/expenses_mcp_info_screen.dart';
import '../../features/expenses/ui/expenses_statistics_screen.dart';
import '../../features/expenses/ui/expenses_tag_groups_screen.dart';
import '../../features/expenses/ui/expenses_tags_screen.dart';
import '../../features/expenses/ui/expenses_template_form_screen.dart';
import '../../features/expenses/ui/expenses_templates_screen.dart';
import '../../features/expenses/ui/expenses_transaction_detail_screen.dart';
import '../../features/expenses/ui/expenses_transaction_form_screen.dart';
import '../../features/expenses/ui/expenses_transactions_all_screen.dart';
import '../../features/expenses/ui/expenses_transactions_map_view.dart';
import '../../features/expenses/ui/money_hub_screen.dart';
import '../../features/expenses/ui/widgets/expenses_location_map_picker_screen.dart';
import '../../features/food/ui/food_audit_screen.dart';
import '../../features/food/ui/food_batches_screen.dart';
import '../../features/food/ui/food_by_location_screen.dart';
import '../../features/food/ui/food_categories_screen.dart';
import '../../features/food/ui/food_dashboard_screen.dart';
import '../../features/food/ui/food_item_create_screen.dart';
import '../../features/food/ui/food_item_detail_screen.dart';
import '../../features/food/ui/food_items_list_screen.dart';
import '../../features/maintenance/ui/maintenance_screen.dart';
import '../../features/maintenance/ui/maintenance_task_detail_screen.dart';
import '../../features/notifications/ui/notification_channel_settings_screen.dart';
import '../../features/notifications/ui/notification_preferences_screen.dart';
import '../../features/notifications/ui/notifications_screen.dart';
import '../../features/payments/ui/screens/paywall_screen.dart';
import '../../features/payments/ui/screens/self_host_purchase_screen.dart';
// import '../../features/printing/ui/printing_backup_screen.dart';
// import '../../features/printing/ui/printing_dashboard_config_screen.dart';
import '../../features/printing/ui/printing_attention_screen.dart';
import '../../features/printing/ui/printing_catalog_screen.dart';
import '../../features/printing/ui/printing_dashboard_screen.dart';
import '../../features/printing/ui/printing_inventory_screen.dart';
import '../../features/printing/ui/printing_label_presets_screen.dart';
// import '../../features/printing/ui/printing_extra_field_defs_screen.dart';
import '../../features/printing/ui/printing_locations_screen.dart';
import '../../features/printing/ui/printing_manufacturers_screen.dart';
import '../../features/printing/ui/printing_materials_screen.dart';
import '../../features/printing/ui/printing_printer_detail_screen.dart';
import '../../features/printing/ui/printing_printers_list_screen.dart';
import '../../features/printing/ui/printing_settings_screen.dart';
import '../../features/printing/ui/printing_spool_create_screen.dart';
import '../../features/printing/ui/printing_spool_detail_screen.dart';
import '../../features/printing/ui/printing_weight_history_screen.dart';
import '../../features/profile/ui/edit_profile_screen.dart';
import '../../features/profile/ui/profile_screen.dart';
import '../../features/profile/ui/security_screen.dart';
import '../../features/scanner/ui/printing_qr_scan_screen.dart';
import '../../features/recipes/ui/cook_mode_screen.dart';
import '../../features/recipes/ui/meal_plan_calendar_screen.dart';
import '../../features/recipes/ui/recipe_create_screen.dart';
import '../../features/recipes/ui/recipe_detail_screen.dart';
import '../../features/recipes/ui/recipe_tags_screen.dart';
import '../../features/recipes/ui/recipes_screen.dart';
import '../../features/locations/ui/floor_plan_screen.dart';
import '../../features/locations/ui/location_detail_screen.dart';
import '../../features/locations/ui/locations_screen.dart';
import '../../features/reports/ui/reports_screen.dart';
import '../../features/items/ui/item_activity_screen.dart';
import '../../features/items/ui/item_detail_screen.dart';
import '../../features/items/ui/item_form_screen.dart';
import '../../features/items/ui/item_lending_screen.dart';
import '../../features/items/ui/items_list_screen.dart';
import '../../features/items/data/item_form_controller.dart';
import '../../features/shell/ui/more_menu_screen.dart';
import '../../features/tags/ui/tag_detail_screen.dart';
import '../../features/tags/ui/tags_list_screen.dart';
import '../../features/settings/ui/about_screen.dart';
import '../../features/settings/ui/support_screen.dart';
import '../../features/settings/ui/api_keys_screen.dart';
import '../../features/settings/ui/appearance_screen.dart';
import '../../features/settings/ui/change_password_screen.dart';
import '../../features/settings/ui/collection_screen.dart';
import '../../features/settings/ui/sync_diagnostics_screen.dart';
import '../../features/settings/ui/imports_screen.dart';
import '../../features/settings/ui/invites_screen.dart';
import '../../features/settings/ui/members_screen.dart';
import '../../features/settings/ui/modules_screen.dart';
import '../../features/settings/ui/notification_log_screen.dart';
import '../../features/settings/ui/notifiers_screen.dart';
import '../../features/settings/ui/roles_screen.dart';
import '../../features/settings/ui/shares_screen.dart';
import '../../features/settings/ui/settings_screen.dart';
import '../../features/settings/ui/subscription_screen.dart';
import '../../features/settings/ui/tools_screen.dart';
import '../../features/settings/ui/trash_screen.dart';
import '../../features/shopping/ui/shopping_analytics_screen.dart';
import '../../features/shopping/ui/shopping_list_detail_screen.dart';
import '../../features/shopping/ui/shopping_lists_screen.dart';
import '../../features/shopping/ui/shopping_store_detail_screen.dart';
import '../../features/shopping/ui/shopping_stores_screen.dart';
import '../../features/shopping/ui/shopping_templates_screen.dart';
import '../../features/shopping/ui/shopping_trip_screen.dart';
import '../../features/supplies/ui/supplies_categories_screen.dart';
import '../../features/supplies/ui/supply_item_create_screen.dart';
import '../../features/supplies/ui/supply_item_detail_screen.dart';
import '../../features/supplies/models/supplies_models.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_budgets_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_create_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_detail_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_import_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_list_screen.dart';
import '../../features/templates/ui/template_detail_screen.dart';
import '../../features/templates/ui/templates_screen.dart';
import '../../features/utilities/ui/utilities_contract_form_screen.dart';
import '../../features/utilities/ui/utilities_contract_list_screen.dart';
import '../../features/utilities/ui/utilities_dashboard_screen.dart';
import '../../features/utilities/ui/utilities_device_list_screen.dart';
import '../../features/utilities/ui/utilities_meter_detail_screen.dart';
import '../../features/utilities/ui/utilities_meter_form_screen.dart';
import '../../features/utilities/ui/utilities_reading_history_screen.dart';
import '../../features/utilities/ui/utilities_stats_screen.dart';
import '../../features/wardrobe/ui/calendar/wardrobe_calendar_screen.dart';
import '../../features/wardrobe/ui/items/wardrobe_item_detail_screen.dart';
import '../../features/wardrobe/ui/items/wardrobe_item_form_screen.dart';
import '../../features/wardrobe/ui/items/wardrobe_care_search_screen.dart';
import '../../features/wardrobe/ui/items/wardrobe_today_screen.dart';
import '../../features/wardrobe/ui/lifecycle/wardrobe_lending_screen.dart';
import '../../features/wardrobe/ui/ai/wardrobe_ai_audit_screen.dart';
import '../../features/wardrobe/ui/ai/wardrobe_ai_screen.dart';
import '../../features/wardrobe/ui/ai/wardrobe_ai_settings_screen.dart';
import '../../features/wardrobe/ui/looks/wardrobe_look_detail_screen.dart';
import '../../features/wardrobe/ui/looks/wardrobe_look_form_screen.dart';
import '../../features/wardrobe/ui/looks/wardrobe_looks_screen.dart';
import '../../features/wardrobe/ui/reports/wardrobe_reports_screen.dart';
import '../../features/wardrobe/ui/sharing/wardrobe_shares_screen.dart';
import '../../features/wardrobe/ui/transfer/wardrobe_import_screen.dart';
import '../../features/wardrobe/ui/trips/wardrobe_trip_detail_screen.dart';
import '../../features/wardrobe/ui/trips/wardrobe_trip_form_screen.dart';
import '../../features/wardrobe/ui/trips/wardrobe_trips_screen.dart';
import '../../features/wardrobe/ui/wardrobe_home_screen.dart';
import '../../features/wardrobe/ui/wishlist/wardrobe_wishlist_detail_screen.dart';
import '../../features/wardrobe/ui/wishlist/wardrobe_wishlist_form_screen.dart';
import '../../features/wardrobe/ui/wishlist/wardrobe_wishlist_screen.dart';

typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

final Map<String, ScreenFactory> screenFactories = {
  'dashboard': (c, s) => ModuleOffNotice(
    moduleId: s.uri.queryParameters['moduleOff'],
    child: const DashboardScreen(),
  ),
  'items': (c, s) => const ItemsListScreen(),
  'itemsNew': (c, s) => ItemFormScreen(
    args: ItemFormArgs.create(
      initialBarcode: s.uri.queryParameters['barcode'],
      parentId: s.uri.queryParameters['parentId'],
      initialLocationId: s.uri.queryParameters['locationId'],
    ),
  ),
  'itemsDetail': (c, s) => ItemDetailScreen(itemId: s.pathParameters['id']!),
  'itemsEdit': (c, s) =>
      ItemFormScreen(args: ItemFormArgs.edit(s.pathParameters['id']!)),
  'itemsActivity': (c, s) =>
      ItemActivityScreen(itemId: s.pathParameters['id']!),
  'itemsLending': (c, s) => ItemLendingScreen(itemId: s.pathParameters['id']!),
  'locations': (c, s) =>
      LocationsScreen(openCreate: s.uri.queryParameters['create'] == '1'),
  'locationsTags': (c, s) => const TagsListScreen(),
  'locationDetail': (c, s) =>
      LocationDetailScreen(locationId: s.pathParameters['id']!),
  'locationFloorPlan': (c, s) => FloorPlanScreen(
    locationId: s.pathParameters['id']!,
    locationName: s.extra as String?,
  ),
  'trash': (c, s) => const TrashBinScreen(),
  'tags': (c, s) =>
      TagsListScreen(openCreate: s.uri.queryParameters['create'] == '1'),
  'tagDetail': (c, s) => TagDetailScreen(tagId: s.pathParameters['id']!),
  'more': (c, s) => const MoreMenuScreen(),
  'settings': (c, s) => const SettingsScreen(),
  'pantryRoot': (c, s) => const FoodDashboardScreen(),
  'pantryFood': (c, s) => const FoodItemsListScreen(),
  'pantryFoodNew': (c, s) => const FoodItemCreateScreen(),
  'pantryLocations': (c, s) => const FoodByLocationScreen(),
  'pantryFoodCategories': (c, s) => const FoodCategoriesScreen(),
  'pantryFoodAuditGlobal': (c, s) => const FoodAuditScreen(showAppBar: true),
  'pantryFoodDetail': (c, s) =>
      FoodItemDetailScreen(itemId: s.pathParameters['id']!, showAppBar: true),
  'pantryFoodBatches': (c, s) =>
      FoodBatchesScreen(itemId: s.pathParameters['id']!),
  'pantryFoodEdit': (c, s) =>
      FoodItemCreateScreen(itemId: s.pathParameters['id']!),
  'pantryFoodItemAudit': (c, s) =>
      FoodAuditScreen(itemId: s.pathParameters['id'], showAppBar: true),
  // Design: the Pantry screen with the Supplies segment selected.
  'pantrySupplies': (c, s) =>
      const FoodDashboardScreen(initialTab: PantryTab.supplies),
  'pantrySuppliesNew': (c, s) => const SupplyItemCreateScreen(),
  'pantrySuppliesCategories': (c, s) =>
      const SuppliesCategoriesScreen(showAppBar: true),
  'pantrySuppliesDetail': (c, s) =>
      SupplyItemDetailScreen(itemId: s.pathParameters['id']!),
  // Batches are managed on the detail screen; the old link keeps working.
  'pantrySuppliesBatches': (c, s) =>
      SupplyItemDetailScreen(itemId: s.pathParameters['id']!),
  // `extra` is lost on reload/deep link: the screen loads the item by id.
  'pantrySuppliesEdit': (c, s) => SupplyItemCreateScreen(
    itemId: s.pathParameters['id'],
    initial: s.extra as SupplyItemOut?,
  ),
  'shoppingRoot': (c, s) {
    final showCreate = s.uri.queryParameters['showCreate'] == 'true';
    return ShoppingListsScreen(showCreateSheet: showCreate, showAppBar: false);
  },
  'shoppingStores': (c, s) => const ShoppingStoresScreen(showAppBar: true),
  'shoppingStoreDetail': (c, s) => ShoppingStoreDetailScreen(
    storeId: s.pathParameters['id']!,
    showAppBar: true,
  ),
  'shoppingAnalytics': (c, s) =>
      const ShoppingAnalyticsScreen(showAppBar: true),
  'shoppingTemplates': (c, s) =>
      const ShoppingTemplatesScreen(showAppBar: true),
  'shoppingListDetail': (c, s) => ShoppingListDetailScreen(
    listId: s.pathParameters['id']!,
    showAppBar: true,
  ),
  'shoppingListTrip': (c, s) => ShoppingTripScreen(
    listId: s.pathParameters['id']!,
    storeId: s.uri.queryParameters['storeId'],
    showAppBar: true,
  ),
  'recipesRoot': (c, s) => const RecipesScreen(showAppBar: false),
  'recipesNew': (c, s) => const RecipeCreateScreen(showAppBar: true),
  'recipesTags': (c, s) => const RecipeTagsScreen(showAppBar: true),
  'recipesMealPlan': (c, s) => const MealPlanCalendarScreen(showAppBar: true),
  'recipesDetail': (c, s) =>
      RecipeDetailScreen(recipeId: s.pathParameters['id']!, showAppBar: true),
  'recipesDetailEdit': (c, s) =>
      RecipeCreateScreen(recipeId: s.pathParameters['id']!, showAppBar: true),
  'recipesCook': (c, s) => CookModeScreen(recipeId: s.pathParameters['id']!),
  'printingRoot': (c, s) => const PrintingDashboardScreen(),
  'printingCreate': (c, s) => const PrintingSpoolCreateScreen(),
  'printingSpoolEdit': (c, s) =>
      PrintingSpoolCreateScreen(spoolId: s.pathParameters['id']),
  'printingMaterials': (c, s) => const PrintingMaterialsScreen(),
  'printingCatalog': (c, s) => const PrintingCatalogScreen(),
  'printingLabelPresets': (c, s) => const PrintingLabelPresetsScreen(),
  'printingScanPrinting': (c, s) => const PrintingQRScanScreen(),
  'printingManufacturers': (c, s) => const PrintingManufacturersScreen(),
  'printingPrinters': (c, s) => const PrintingPrintersListScreen(),
  'printingPrintersCreate': (c, s) =>
      const PrintingPrintersListScreen(openCreate: true),
  'printingPrinterDetail': (c, s) =>
      PrintingPrinterDetailScreen(printerId: s.pathParameters['id']!),
  'printingPrinterEdit': (c, s) =>
      PrintingPrinterDetailScreen(printerId: s.pathParameters['id']!),
  'printingAttention': (c, s) => const PrintingAttentionScreen(),
  'printingSettings': (c, s) => const PrintingSettingsScreen(),
  // 'printingExtraFieldDefs': (c, s) => const PrintingExtraFieldDefsScreen(),
  // 'printingBackup': (c, s) => const PrintingBackupScreen(),
  // 'printingDashboardConfig': (c, s) => const PrintingDashboardConfigScreen(),
  'printingInventory': (c, s) => const PrintingInventoryScreen(),
  'printingLocations': (c, s) => const PrintingLocationsScreen(),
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
  'subscriptionTrackerRoot': (c, s) => const OfflineGuard(
    icon: Icons.subscriptions_outlined,
    child: SubscriptionTrackerDashboardScreen(),
  ),
  'subscriptionTrackerAll': (c, s) => const OfflineGuard(
    icon: Icons.subscriptions_outlined,
    child: SubscriptionTrackerListScreen(),
  ),
  'subscriptionTrackerCreate': (c, s) => const OfflineGuard(
    icon: Icons.subscriptions_outlined,
    child: SubscriptionTrackerCreateScreen(),
  ),
  'subscriptionTrackerExpenses': (c, s) => const OfflineGuard(
    icon: Icons.subscriptions_outlined,
    child: SubscriptionTrackerExpensesScreen(),
  ),
  // 'subscriptionTrackerCalendar': (c, s) =>
  //     const SubscriptionTrackerCalendarScreen(),
  'subscriptionTrackerBudgets': (c, s) =>
      const SubscriptionTrackerBudgetsScreen(),
  'subscriptionTrackerImport': (c, s) =>
      const SubscriptionTrackerImportScreen(),
  'subscriptionTrackerDetail': (c, s) =>
      SubscriptionTrackerDetailScreen(subscriptionId: s.pathParameters['id']!),
  'subscriptionTrackerEdit': (c, s) =>
      SubscriptionTrackerCreateScreen(subscriptionId: s.pathParameters['id']!),

  // Settings sub-routes (Task 9) — all hand-typed before, now from manifest.
  'settingsChangePassword': (c, s) => const ChangePasswordScreen(),
  'settingsModules': (c, s) => const ModulesScreen(),
  'settingsEditProfile': (c, s) => const EditProfileScreen(),
  'settingsAbout': (c, s) => const AboutScreen(),
  'settingsSupport': (c, s) => const SupportScreen(),
  'settingsCollection': (c, s) => const CollectionScreen(),
  'settingsMembers': (c, s) => const MembersScreen(),
  'settingsInvites': (c, s) => const InvitesScreen(),
  'settingsRoles': (c, s) => const RolesScreen(),
  'settingsNotifiers': (c, s) => const NotifiersScreen(),
  'settingsShares': (c, s) => const SharesScreen(),
  'settingsTools': (c, s) => const ToolsScreen(),
  'settingsSubscription': (c, s) => const SubscriptionScreen(),
  'settingsTrash': (c, s) => const TrashScreen(),
  'settingsImports': (c, s) => const ImportsScreen(),
  'settingsNotificationLog': (c, s) => const NotificationLogScreen(),
  'settingsNotificationChannels': (c, s) =>
      const NotificationChannelSettingsScreen(),

  // Expenses (Task 9).
  'expensesRoot': (c, s) => const MoneyHubScreen(),
  'expensesWallets': (c, s) => const ExpensesAccountListScreen(),
  'expensesWalletCreate': (c, s) => const ExpensesAccountFormScreen(),
  'expensesWalletDetail': (c, s) =>
      ExpensesAccountDetailScreen(accountId: s.pathParameters['id']!),
  'expensesWalletEdit': (c, s) =>
      ExpensesAccountFormScreen(accountId: s.pathParameters['id']!),
  'expensesWalletTransactions': (c, s) =>
      ExpensesTransactionsAllScreen(initialAccountId: s.pathParameters['id']!),

  'expensesCategories': (c, s) => const ExpensesCategoryListScreen(),
  'expensesCategoryCreate': (c, s) => const ExpensesCategoryFormScreen(),
  'expensesCategoryEdit': (c, s) =>
      ExpensesCategoryFormScreen(categoryId: s.pathParameters['id']!),

  'expensesTransactionsList': (c, s) => const ExpensesTransactionsAllScreen(),
  'expensesTransactionCreate': (c, s) => ExpensesTransactionFormScreen(
    accountId: s.uri.queryParameters['accountId'],
    initialAmount: double.tryParse(s.uri.queryParameters['amount'] ?? ''),
    initialComment: s.uri.queryParameters['comment'],
    initialDate: DateTime.tryParse(s.uri.queryParameters['date'] ?? ''),
    initialCategoryId: s.uri.queryParameters['categoryId'],
  ),
  'expensesTransactionDetail': (c, s) =>
      ExpensesTransactionDetailScreen(transactionId: s.pathParameters['txId']!),
  'expensesTransactionEdit': (c, s) => ExpensesTransactionFormScreen(
    transactionId: s.pathParameters['txId']!,
    accountId: s.uri.queryParameters['accountId'],
  ),

  'expensesBudgets': (c, s) => const ExpensesBudgetListScreen(),
  'expensesBudgetCreate': (c, s) => const ExpensesBudgetFormScreen(),
  'expensesBudgetCategoriesReorder': (c, s) =>
      const ExpensesCategoryReorderScreen(),
  'expensesBudgetDetail': (c, s) =>
      ExpensesBudgetDetailScreen(budgetId: s.pathParameters['budgetId']!),
  'expensesBudgetEdit': (c, s) =>
      ExpensesBudgetFormScreen(budgetId: s.pathParameters['budgetId']),

  'expensesTags': (c, s) => const ExpensesTagsScreen(),
  'expensesTagGroups': (c, s) => const ExpensesTagGroupsScreen(),
  'expensesTagGroupDetail': (c, s) =>
      ExpensesTagsScreen(groupId: s.pathParameters['groupId']),

  'expensesTemplates': (c, s) => const ExpensesTemplatesScreen(),
  'expensesTemplateCreate': (c, s) => const ExpensesTemplateFormScreen(),
  'expensesTemplateEdit': (c, s) =>
      ExpensesTemplateFormScreen(templateId: s.pathParameters['templateId']!),

  'expensesExchangeRates': (c, s) => const ExpensesExchangeRatesScreen(),
  'expensesImport': (c, s) => ExpensesImportScreen(
    key: ValueKey('expensesImport-${s.uri.queryParameters['format']}'),
    initialFormat: s.uri.queryParameters['format'],
  ),
  'expensesStatistics': (c, s) => const ExpensesStatisticsScreen(),
  'expensesClusters': (c, s) => const ExpensesClustersScreen(showAppBar: true),
  'expensesNormalizationRules': (c, s) =>
      const ExpensesNormalizationRulesScreen(showAppBar: true),
  'expensesEnvelopes': (c, s) =>
      const ExpensesEnvelopesScreen(showAppBar: true),
  'expensesFormat': (c, s) => const ExpensesFormatPreferencesScreen(),
  'expensesSettings': (c, s) {
    final tabKey = s.uri.queryParameters['tab'];
    final index = SettingsTab.values.indexWhere((t) => t.urlKey == tabKey);
    return ExpensesSettingsScreen(initialTabIndex: index >= 0 ? index : 0);
  },
  'expensesMcp': (c, s) => const ExpensesMcpInfoScreen(),
  'expensesMap': (c, s) =>
      ExpensesMapScreen(accountId: s.uri.queryParameters['accountId']),
  'expensesTransactionMapPicker': (c, s) {
    final lat = double.tryParse(s.uri.queryParameters['lat'] ?? '');
    final lng = double.tryParse(s.uri.queryParameters['lng'] ?? '');
    return ExpensesLocationMapPickerScreen(initialLat: lat, initialLng: lng);
  },

  'expensesExplorers': (c, s) => const ExpensesExplorersScreen(),
  'expensesExplorerCreate': (c, s) =>
      const ExpensesExplorerFormScreen(showAppBar: true),
  'expensesExplorerEdit': (c, s) =>
      ExpensesExplorerFormScreen(explorerId: s.pathParameters['explorerId']!),
  'expensesExplorerResults': (c, s) => ExpensesExplorerResultsScreen(
    explorerId: s.pathParameters['explorerId']!,
  ),

  // Notifications + maintenance + templates + calendar + reports +
  // api-keys + profile + appearance + billing (Task 9).
  'notifications': (c, s) => const NotificationsScreen(),
  'notificationsPreferences': (c, s) => const NotificationPreferencesScreen(),
  'maintenance': (c, s) =>
      MaintenanceScreen(openCreate: s.uri.queryParameters['create'] == '1'),
  'maintenanceDetail': (c, s) =>
      MaintenanceTaskDetailScreen(entryId: s.pathParameters['id']!),
  'templatesRoot': (c, s) => const TemplatesScreen(),
  'templateDetail': (c, s) =>
      TemplateDetailScreen(templateId: s.pathParameters['id']!),
  'calendar': (c, s) => const CalendarScreen(),
  'reports': (c, s) => const OfflineGuard(
    icon: Icons.summarize_outlined,
    child: ReportsScreen(),
  ),
  'apiKeys': (c, s) => const ApiKeysScreen(),
  'profileRoot': (c, s) => const ProfileScreen(),
  'profileSecurity': (c, s) => const SecurityScreen(),
  'appearance': (c, s) => const AppearanceScreen(),
  'syncDiagnostics': (c, s) => const SyncDiagnosticsScreen(),
  'importHub': (c, s) => const ImportHubScreen(),
  'importHomebox': (c, s) => const HomeboxImportScreen(),
  'importSpoolman': (c, s) => const SpoolmanImportScreen(),
  'importWallos': (c, s) => const LiveImportScreen(source: LiveSourceId.wallos),
  'importFirefly': (c, s) =>
      const LiveImportScreen(source: LiveSourceId.firefly),
  'importMealie': (c, s) => const LiveImportScreen(source: LiveSourceId.mealie),
  'importTandoor': (c, s) =>
      const LiveImportScreen(source: LiveSourceId.tandoor),
  'importGrocy': (c, s) => const LiveImportScreen(source: LiveSourceId.grocy),
  'billingRoot': (c, s) =>
      const OfflineGuard(icon: Icons.payments_outlined, child: PaywallScreen()),
  'billingSelfHostPurchase': (c, s) => const OfflineGuard(
    icon: Icons.payments_outlined,
    child: SelfHostPurchaseScreen(),
  ),

  // Wardrobe. wardrobeRoot (Phase 2 shell, now Phase 3 dashboard+item-list),
  // item new/detail/edit, and today are Phase 3; looks/look detail/look
  // edit/calendar/lending/reports are Phase 4. There is no Sets entry
  // anywhere — the backend Sets capability is a non-functional stub, see
  // docs/wardrobe/CONTRACT.md.
  'wardrobeRoot': (c, s) => const WardrobeHomeScreen(),
  'wardrobeItemNew': (c, s) => const WardrobeItemFormScreen(),
  'wardrobeItemDetail': (c, s) =>
      WardrobeItemDetailScreen(itemId: s.pathParameters['id']!),
  'wardrobeItemEdit': (c, s) =>
      WardrobeItemFormScreen(itemId: s.pathParameters['id']!),
  'wardrobeToday': (c, s) => const WardrobeTodayScreen(),
  'wardrobeCareSearch': (c, s) => const WardrobeCareSearchScreen(),
  'wardrobeImport': (c, s) => const WardrobeImportScreen(),
  'wardrobeShares': (c, s) => const WardrobeSharesScreen(),
  'wardrobeAi': (c, s) => const WardrobeAiScreen(),
  'wardrobeAiSettings': (c, s) => const WardrobeAiSettingsScreen(),
  'wardrobeAiAudit': (c, s) => const WardrobeAiAuditScreen(),
  'wardrobeLooks': (c, s) => const WardrobeLooksScreen(),
  'wardrobeLookDetail': (c, s) =>
      WardrobeLookDetailScreen(lookId: s.pathParameters['id']!),
  'wardrobeLookEdit': (c, s) =>
      WardrobeLookFormScreen(lookId: s.pathParameters['id']!),
  'wardrobeCalendar': (c, s) => const WardrobeCalendarScreen(),
  'wardrobeLending': (c, s) => const WardrobeLendingScreen(),
  'wardrobeReports': (c, s) => const WardrobeReportsScreen(),
  'wardrobeTrips': (c, s) => const WardrobeTripsScreen(),
  'wardrobeTripNew': (c, s) => const WardrobeTripFormScreen(),
  'wardrobeTripDetail': (c, s) =>
      WardrobeTripDetailScreen(tripId: s.pathParameters['id']!),
  'wardrobeWishlist': (c, s) => const WardrobeWishlistScreen(),
  'wardrobeWishlistNew': (c, s) => const WardrobeWishlistFormScreen(),
  'wardrobeWishlistDetail': (c, s) =>
      WardrobeWishlistDetailScreen(wishlistItemId: s.pathParameters['id']!),
};
