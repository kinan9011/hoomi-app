// GENERATED — do not edit by hand.
// Regenerate: dart run build_runner build
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart'
    show screenFactories;

class RouteRef {
  const RouteRef(this.path, [this.params = const []]);
  final String path;
  final List<String> params;
}

class Routes {
  static const dashboard = RouteRef('/dashboard', []);
  static const String dashboard_ = '/dashboard';
  static const items = RouteRef('/items', []);
  static const String items_ = '/items';
  static const itemsNew = RouteRef('/items/new', []);
  static const String itemsNew_ = '/items/new';
  static const itemsDetail = RouteRef('/items/:id', <String>['id']);
  static String itemsDetail_({required String id}) => '/items/$id';
  static const itemsEdit = RouteRef('/items/:id/edit', <String>['id']);
  static String itemsEdit_({required String id}) => '/items/$id/edit';
  static const itemsActivity = RouteRef('/items/:id/activity', <String>['id']);
  static String itemsActivity_({required String id}) => '/items/$id/activity';
  static const itemsLending = RouteRef('/items/:id/lending', <String>['id']);
  static String itemsLending_({required String id}) => '/items/$id/lending';
  static const locations = RouteRef('/locations', []);
  static const String locations_ = '/locations';
  static const more = RouteRef('/more', []);
  static const String more_ = '/more';
  static const locationsTags = RouteRef('/locations/tags', []);
  static const String locationsTags_ = '/locations/tags';
  static const locationDetail = RouteRef('/locations/:id', <String>['id']);
  static String locationDetail_({required String id}) => '/locations/$id';
  static const locationFloorPlan = RouteRef(
    '/locations/:id/floor-plan',
    <String>['id'],
  );
  static String locationFloorPlan_({required String id}) =>
      '/locations/$id/floor-plan';
  static const trash = RouteRef('/trash', []);
  static const String trash_ = '/trash';
  static const tags = RouteRef('/tags', []);
  static const String tags_ = '/tags';
  static const tagDetail = RouteRef('/tags/:id', <String>['id']);
  static String tagDetail_({required String id}) => '/tags/$id';
  static const settings = RouteRef('/settings', []);
  static const String settings_ = '/settings';
  static const pantryRoot = RouteRef('/pantry', []);
  static const String pantryRoot_ = '/pantry';
  static const pantryFood = RouteRef('/pantry/food', []);
  static const String pantryFood_ = '/pantry/food';
  static const pantryFoodNew = RouteRef('/pantry/food/new', []);
  static const String pantryFoodNew_ = '/pantry/food/new';
  static const pantryFoodCategories = RouteRef('/pantry/food/categories', []);
  static const String pantryFoodCategories_ = '/pantry/food/categories';
  static const pantryFoodAuditGlobal = RouteRef('/pantry/food/audit', []);
  static const String pantryFoodAuditGlobal_ = '/pantry/food/audit';
  static const pantryLocations = RouteRef('/pantry/food/locations', []);
  static const String pantryLocations_ = '/pantry/food/locations';
  static const pantryFoodDetail = RouteRef('/pantry/food/:id', <String>['id']);
  static String pantryFoodDetail_({required String id}) => '/pantry/food/$id';
  static const pantryFoodBatches = RouteRef(
    '/pantry/food/:id/batches',
    <String>['id'],
  );
  static String pantryFoodBatches_({required String id}) =>
      '/pantry/food/$id/batches';
  static const pantryFoodEdit = RouteRef('/pantry/food/:id/edit', <String>[
    'id',
  ]);
  static String pantryFoodEdit_({required String id}) =>
      '/pantry/food/$id/edit';
  static const pantryFoodItemAudit = RouteRef(
    '/pantry/food/:id/audit',
    <String>['id'],
  );
  static String pantryFoodItemAudit_({required String id}) =>
      '/pantry/food/$id/audit';
  static const foodBarcodeScan = RouteRef('/scan/food', []);
  static const String foodBarcodeScan_ = '/scan/food';
  static const printingScanPrinting = RouteRef('/scan/printing', []);
  static const String printingScanPrinting_ = '/scan/printing';
  static const pantrySupplies = RouteRef('/pantry/supplies', []);
  static const String pantrySupplies_ = '/pantry/supplies';
  static const pantrySuppliesNew = RouteRef('/pantry/supplies/new', []);
  static const String pantrySuppliesNew_ = '/pantry/supplies/new';
  static const pantrySuppliesCategories = RouteRef(
    '/pantry/supplies/categories',
    [],
  );
  static const String pantrySuppliesCategories_ = '/pantry/supplies/categories';
  static const pantrySuppliesDetail = RouteRef('/pantry/supplies/:id', <String>[
    'id',
  ]);
  static String pantrySuppliesDetail_({required String id}) =>
      '/pantry/supplies/$id';
  static const pantrySuppliesBatches = RouteRef(
    '/pantry/supplies/:id/batches',
    <String>['id'],
  );
  static String pantrySuppliesBatches_({required String id}) =>
      '/pantry/supplies/$id/batches';
  static const pantrySuppliesEdit = RouteRef(
    '/pantry/supplies/:id/edit',
    <String>['id'],
  );
  static String pantrySuppliesEdit_({required String id}) =>
      '/pantry/supplies/$id/edit';
  static const shoppingRoot = RouteRef('/shopping', []);
  static const String shoppingRoot_ = '/shopping';
  static const shoppingNew = RouteRef('/shopping/new', []);
  static const String shoppingNew_ = '/shopping/new';
  static const shoppingStores = RouteRef('/shopping/stores', []);
  static const String shoppingStores_ = '/shopping/stores';
  static const shoppingStoreNew = RouteRef('/shopping/stores/new', []);
  static const String shoppingStoreNew_ = '/shopping/stores/new';
  static const shoppingStoreDetail = RouteRef('/shopping/stores/:id', <String>[
    'id',
  ]);
  static String shoppingStoreDetail_({required String id}) =>
      '/shopping/stores/$id';
  static const shoppingAnalytics = RouteRef('/shopping/analytics', []);
  static const String shoppingAnalytics_ = '/shopping/analytics';
  static const shoppingTemplates = RouteRef('/shopping/templates', []);
  static const String shoppingTemplates_ = '/shopping/templates';
  static const shoppingListDetail = RouteRef('/shopping/:id', <String>['id']);
  static String shoppingListDetail_({required String id}) => '/shopping/$id';
  static const shoppingListTrip = RouteRef('/shopping/:id/trip', <String>[
    'id',
  ]);
  static String shoppingListTrip_({required String id}) => '/shopping/$id/trip';
  static const recipesRoot = RouteRef('/recipes', []);
  static const String recipesRoot_ = '/recipes';
  static const recipesNew = RouteRef('/recipes/new', []);
  static const String recipesNew_ = '/recipes/new';
  static const recipesCategories = RouteRef('/recipes/categories', []);
  static const String recipesCategories_ = '/recipes/categories';
  static const recipesTags = RouteRef('/recipes/tags', []);
  static const String recipesTags_ = '/recipes/tags';
  static const recipesMealPlan = RouteRef('/recipes/meal-plan', []);
  static const String recipesMealPlan_ = '/recipes/meal-plan';
  static const recipesDetail = RouteRef('/recipes/:id', <String>['id']);
  static String recipesDetail_({required String id}) => '/recipes/$id';
  static const recipesDetailEdit = RouteRef('/recipes/:id/edit', <String>[
    'id',
  ]);
  static String recipesDetailEdit_({required String id}) => '/recipes/$id/edit';
  static const recipesCook = RouteRef('/recipes/:id/cook', <String>['id']);
  static String recipesCook_({required String id}) => '/recipes/$id/cook';
  static const printingRoot = RouteRef('/3d-printing', []);
  static const String printingRoot_ = '/3d-printing';
  static const printingCreate = RouteRef('/3d-printing/create', []);
  static const String printingCreate_ = '/3d-printing/create';
  static const printingMaterials = RouteRef('/3d-printing/materials', []);
  static const String printingMaterials_ = '/3d-printing/materials';
  static const printingManufacturers = RouteRef(
    '/3d-printing/manufacturers',
    [],
  );
  static const String printingManufacturers_ = '/3d-printing/manufacturers';
  static const printingPrinters = RouteRef('/3d-printing/printers', []);
  static const String printingPrinters_ = '/3d-printing/printers';
  static const printingPrintersCreate = RouteRef(
    '/3d-printing/printers/create',
    [],
  );
  static const String printingPrintersCreate_ = '/3d-printing/printers/create';
  static const printingPrinterDetail = RouteRef(
    '/3d-printing/printers/:id',
    <String>['id'],
  );
  static String printingPrinterDetail_({required String id}) =>
      '/3d-printing/printers/$id';
  static const printingPrinterEdit = RouteRef(
    '/3d-printing/printers/:id/edit',
    <String>['id'],
  );
  static String printingPrinterEdit_({required String id}) =>
      '/3d-printing/printers/$id/edit';
  static const printingSettings = RouteRef('/3d-printing/settings', []);
  static const String printingSettings_ = '/3d-printing/settings';
  static const printingAttention = RouteRef('/3d-printing/attention', []);
  static const String printingAttention_ = '/3d-printing/attention';
  static const printingInventory = RouteRef('/3d-printing/inventory', []);
  static const String printingInventory_ = '/3d-printing/inventory';
  static const printingLocations = RouteRef('/3d-printing/locations', []);
  static const String printingLocations_ = '/3d-printing/locations';
  static const printingCatalog = RouteRef('/3d-printing/catalog', []);
  static const String printingCatalog_ = '/3d-printing/catalog';
  static const printingLabelPresets = RouteRef(
    '/3d-printing/label-presets',
    [],
  );
  static const String printingLabelPresets_ = '/3d-printing/label-presets';
  static const printingSpoolDetail = RouteRef('/3d-printing/:id', <String>[
    'id',
  ]);
  static String printingSpoolDetail_({required String id}) =>
      '/3d-printing/$id';
  static const printingSpoolEdit = RouteRef('/3d-printing/:id/edit', <String>[
    'id',
  ]);
  static String printingSpoolEdit_({required String id}) =>
      '/3d-printing/$id/edit';
  static const printingSpoolWeightHistory = RouteRef(
    '/3d-printing/:id/weight-history',
    <String>['id'],
  );
  static String printingSpoolWeightHistory_({required String id}) =>
      '/3d-printing/$id/weight-history';
  static const utilitiesRoot = RouteRef('/utilities', []);
  static const String utilitiesRoot_ = '/utilities';
  static const metersCreate = RouteRef('/utilities/meters/create', []);
  static const String metersCreate_ = '/utilities/meters/create';
  static const meterDetail = RouteRef('/utilities/meters/:id', <String>['id']);
  static String meterDetail_({required String id}) => '/utilities/meters/$id';
  static const meterEdit = RouteRef('/utilities/meters/:id/edit', <String>[
    'id',
  ]);
  static String meterEdit_({required String id}) =>
      '/utilities/meters/$id/edit';
  static const meterContracts = RouteRef(
    '/utilities/meters/:id/contracts',
    <String>['id'],
  );
  static String meterContracts_({required String id}) =>
      '/utilities/meters/$id/contracts';
  static const meterContractCreate = RouteRef(
    '/utilities/meters/:id/contracts/create',
    <String>['id'],
  );
  static String meterContractCreate_({required String id}) =>
      '/utilities/meters/$id/contracts/create';
  static const meterContractEdit = RouteRef(
    '/utilities/meters/:id/contracts/:cid/edit',
    <String>['id', 'cid'],
  );
  static String meterContractEdit_({required String id, required String cid}) =>
      '/utilities/meters/$id/contracts/$cid/edit';
  static const meterReadings = RouteRef(
    '/utilities/meters/:id/readings',
    <String>['id'],
  );
  static String meterReadings_({required String id}) =>
      '/utilities/meters/$id/readings';
  static const meterDevices = RouteRef(
    '/utilities/meters/:id/devices',
    <String>['id'],
  );
  static String meterDevices_({required String id}) =>
      '/utilities/meters/$id/devices';
  static const meterStats = RouteRef('/utilities/meters/:id/stats', <String>[
    'id',
  ]);
  static String meterStats_({required String id}) =>
      '/utilities/meters/$id/stats';
  static const subscriptionTrackerRoot = RouteRef('/subscription-tracker', []);
  static const String subscriptionTrackerRoot_ = '/subscription-tracker';
  static const subscriptionTrackerAll = RouteRef(
    '/subscription-tracker/all',
    [],
  );
  static const String subscriptionTrackerAll_ = '/subscription-tracker/all';
  static const subscriptionTrackerCreate = RouteRef(
    '/subscription-tracker/create',
    [],
  );
  static const String subscriptionTrackerCreate_ =
      '/subscription-tracker/create';
  static const subscriptionTrackerExpenses = RouteRef(
    '/subscription-tracker/expenses',
    [],
  );
  static const String subscriptionTrackerExpenses_ =
      '/subscription-tracker/expenses';
  static const subscriptionTrackerCalendar = RouteRef(
    '/subscription-tracker/calendar',
    [],
  );
  static const String subscriptionTrackerCalendar_ =
      '/subscription-tracker/calendar';
  static const subscriptionTrackerBudgets = RouteRef(
    '/subscription-tracker/budgets',
    [],
  );
  static const String subscriptionTrackerBudgets_ =
      '/subscription-tracker/budgets';
  static const subscriptionTrackerImport = RouteRef(
    '/subscription-tracker/import',
    [],
  );
  static const String subscriptionTrackerImport_ =
      '/subscription-tracker/import';
  static const subscriptionTrackerDetail = RouteRef(
    '/subscription-tracker/:id',
    <String>['id'],
  );
  static String subscriptionTrackerDetail_({required String id}) =>
      '/subscription-tracker/$id';
  static const subscriptionTrackerEdit = RouteRef(
    '/subscription-tracker/:id/edit',
    <String>['id'],
  );
  static String subscriptionTrackerEdit_({required String id}) =>
      '/subscription-tracker/$id/edit';
  static const subscriptionsLegacy = RouteRef('/subscriptions', []);
  static const String subscriptionsLegacy_ = '/subscriptions';
  static const subscriptionsAllLegacy = RouteRef('/subscriptions/all', []);
  static const String subscriptionsAllLegacy_ = '/subscriptions/all';
  static const subscriptionsExpensesLegacy = RouteRef(
    '/subscriptions/expenses',
    [],
  );
  static const String subscriptionsExpensesLegacy_ = '/subscriptions/expenses';
  static const settingsModules = RouteRef('/settings/modules', []);
  static const String settingsModules_ = '/settings/modules';
  static const settingsChangePassword = RouteRef(
    '/settings/change-password',
    [],
  );
  static const String settingsChangePassword_ = '/settings/change-password';
  static const settingsEditProfile = RouteRef('/settings/edit-profile', []);
  static const String settingsEditProfile_ = '/settings/edit-profile';
  static const settingsAbout = RouteRef('/settings/about', []);
  static const String settingsAbout_ = '/settings/about';
  static const settingsSupport = RouteRef('/settings/support', []);
  static const String settingsSupport_ = '/settings/support';
  static const settingsCollection = RouteRef('/settings/collection', []);
  static const String settingsCollection_ = '/settings/collection';
  static const settingsMembers = RouteRef('/settings/members', []);
  static const String settingsMembers_ = '/settings/members';
  static const settingsInvites = RouteRef('/settings/invites', []);
  static const String settingsInvites_ = '/settings/invites';
  static const settingsRoles = RouteRef('/settings/roles', []);
  static const String settingsRoles_ = '/settings/roles';
  static const settingsNotifiers = RouteRef('/settings/notifiers', []);
  static const String settingsNotifiers_ = '/settings/notifiers';
  static const settingsShares = RouteRef('/settings/shares', []);
  static const String settingsShares_ = '/settings/shares';
  static const settingsTools = RouteRef('/settings/tools', []);
  static const String settingsTools_ = '/settings/tools';
  static const settingsSubscription = RouteRef('/settings/subscription', []);
  static const String settingsSubscription_ = '/settings/subscription';
  static const settingsTrash = RouteRef('/settings/trash', []);
  static const String settingsTrash_ = '/settings/trash';
  static const settingsImports = RouteRef('/settings/imports', []);
  static const String settingsImports_ = '/settings/imports';
  static const settingsNotificationLog = RouteRef(
    '/settings/notification-log',
    [],
  );
  static const String settingsNotificationLog_ = '/settings/notification-log';
  static const settingsNotificationChannels = RouteRef(
    '/settings/notification-channels',
    [],
  );
  static const String settingsNotificationChannels_ =
      '/settings/notification-channels';
  static const expensesRoot = RouteRef('/expenses', []);
  static const String expensesRoot_ = '/expenses';
  static const expensesWallets = RouteRef('/expenses/wallets', []);
  static const String expensesWallets_ = '/expenses/wallets';
  static const expensesWalletCreate = RouteRef('/expenses/wallets/create', []);
  static const String expensesWalletCreate_ = '/expenses/wallets/create';
  static const expensesWalletDetail = RouteRef(
    '/expenses/wallets/:id',
    <String>['id'],
  );
  static String expensesWalletDetail_({required String id}) =>
      '/expenses/wallets/$id';
  static const expensesWalletEdit = RouteRef(
    '/expenses/wallets/:id/edit',
    <String>['id'],
  );
  static String expensesWalletEdit_({required String id}) =>
      '/expenses/wallets/$id/edit';
  static const expensesWalletTransactions = RouteRef(
    '/expenses/wallets/:id/transactions',
    <String>['id'],
  );
  static String expensesWalletTransactions_({required String id}) =>
      '/expenses/wallets/$id/transactions';
  static const expensesCategories = RouteRef('/expenses/categories', []);
  static const String expensesCategories_ = '/expenses/categories';
  static const expensesCategoryCreate = RouteRef(
    '/expenses/categories/create',
    [],
  );
  static const String expensesCategoryCreate_ = '/expenses/categories/create';
  static const expensesCategoryEdit = RouteRef(
    '/expenses/categories/:id/edit',
    <String>['id'],
  );
  static String expensesCategoryEdit_({required String id}) =>
      '/expenses/categories/$id/edit';
  static const expensesTransactionsList = RouteRef(
    '/expenses/transactions',
    [],
  );
  static const String expensesTransactionsList_ = '/expenses/transactions';
  static const expensesTransactionCreate = RouteRef(
    '/expenses/transactions/create',
    [],
  );
  static const String expensesTransactionCreate_ =
      '/expenses/transactions/create';
  static const expensesTransactionDetail = RouteRef(
    '/expenses/transactions/:txId',
    <String>['txId'],
  );
  static String expensesTransactionDetail_({required String txId}) =>
      '/expenses/transactions/$txId';
  static const expensesTransactionEdit = RouteRef(
    '/expenses/transactions/:txId/edit',
    <String>['txId'],
  );
  static String expensesTransactionEdit_({required String txId}) =>
      '/expenses/transactions/$txId/edit';
  static const expensesTransactionMapPicker = RouteRef(
    '/expenses/transactions/map-picker',
    [],
  );
  static const String expensesTransactionMapPicker_ =
      '/expenses/transactions/map-picker';
  static const expensesBudgets = RouteRef('/expenses/budgets', []);
  static const String expensesBudgets_ = '/expenses/budgets';
  static const expensesBudgetCreate = RouteRef('/expenses/budgets/create', []);
  static const String expensesBudgetCreate_ = '/expenses/budgets/create';
  static const expensesBudgetCategoriesReorder = RouteRef(
    '/expenses/budgets/categories/reorder',
    [],
  );
  static const String expensesBudgetCategoriesReorder_ =
      '/expenses/budgets/categories/reorder';
  static const expensesBudgetDetail = RouteRef(
    '/expenses/budgets/:budgetId',
    <String>['budgetId'],
  );
  static String expensesBudgetDetail_({required String budgetId}) =>
      '/expenses/budgets/$budgetId';
  static const expensesBudgetEdit = RouteRef(
    '/expenses/budgets/:budgetId/edit',
    <String>['budgetId'],
  );
  static String expensesBudgetEdit_({required String budgetId}) =>
      '/expenses/budgets/$budgetId/edit';
  static const expensesTags = RouteRef('/expenses/tags', []);
  static const String expensesTags_ = '/expenses/tags';
  static const expensesTagGroups = RouteRef('/expenses/tags/groups', []);
  static const String expensesTagGroups_ = '/expenses/tags/groups';
  static const expensesTagGroupDetail = RouteRef(
    '/expenses/tags/groups/:groupId',
    <String>['groupId'],
  );
  static String expensesTagGroupDetail_({required String groupId}) =>
      '/expenses/tags/groups/$groupId';
  static const expensesTemplates = RouteRef('/expenses/templates', []);
  static const String expensesTemplates_ = '/expenses/templates';
  static const expensesTemplateCreate = RouteRef(
    '/expenses/templates/create',
    [],
  );
  static const String expensesTemplateCreate_ = '/expenses/templates/create';
  static const expensesTemplateEdit = RouteRef(
    '/expenses/templates/:templateId/edit',
    <String>['templateId'],
  );
  static String expensesTemplateEdit_({required String templateId}) =>
      '/expenses/templates/$templateId/edit';
  static const expensesExchangeRates = RouteRef('/expenses/exchange-rates', []);
  static const String expensesExchangeRates_ = '/expenses/exchange-rates';
  static const expensesImport = RouteRef('/expenses/import', []);
  static const String expensesImport_ = '/expenses/import';
  static const expensesStatistics = RouteRef('/expenses/statistics', []);
  static const String expensesStatistics_ = '/expenses/statistics';
  static const expensesFormat = RouteRef('/expenses/format', []);
  static const String expensesFormat_ = '/expenses/format';
  static const expensesSettings = RouteRef('/expenses/settings', []);
  static const String expensesSettings_ = '/expenses/settings';
  static const expensesClusters = RouteRef('/expenses/clusters', []);
  static const String expensesClusters_ = '/expenses/clusters';
  static const expensesNormalizationRules = RouteRef(
    '/expenses/clusters/rules',
    [],
  );
  static const String expensesNormalizationRules_ = '/expenses/clusters/rules';
  static const expensesEnvelopes = RouteRef('/expenses/envelopes', []);
  static const String expensesEnvelopes_ = '/expenses/envelopes';
  static const expensesMcp = RouteRef('/expenses/mcp', []);
  static const String expensesMcp_ = '/expenses/mcp';
  static const expensesMap = RouteRef('/expenses/map', []);
  static const String expensesMap_ = '/expenses/map';
  static const expensesExplorers = RouteRef('/expenses/explorers', []);
  static const String expensesExplorers_ = '/expenses/explorers';
  static const expensesExplorerCreate = RouteRef(
    '/expenses/explorers/create',
    [],
  );
  static const String expensesExplorerCreate_ = '/expenses/explorers/create';
  static const expensesExplorerEdit = RouteRef(
    '/expenses/explorers/:explorerId/edit',
    <String>['explorerId'],
  );
  static String expensesExplorerEdit_({required String explorerId}) =>
      '/expenses/explorers/$explorerId/edit';
  static const expensesExplorerResults = RouteRef(
    '/expenses/explorers/:explorerId/results',
    <String>['explorerId'],
  );
  static String expensesExplorerResults_({required String explorerId}) =>
      '/expenses/explorers/$explorerId/results';
  static const notifications = RouteRef('/notifications', []);
  static const String notifications_ = '/notifications';
  static const notificationsPreferences = RouteRef(
    '/notifications/preferences',
    [],
  );
  static const String notificationsPreferences_ = '/notifications/preferences';
  static const maintenance = RouteRef('/maintenance', []);
  static const String maintenance_ = '/maintenance';
  static const maintenanceDetail = RouteRef('/maintenance/:id', <String>['id']);
  static String maintenanceDetail_({required String id}) => '/maintenance/$id';
  static const templatesRoot = RouteRef('/templates', []);
  static const String templatesRoot_ = '/templates';
  static const templateDetail = RouteRef('/templates/:id', <String>['id']);
  static String templateDetail_({required String id}) => '/templates/$id';
  static const calendar = RouteRef('/calendar', []);
  static const String calendar_ = '/calendar';
  static const reports = RouteRef('/reports', []);
  static const String reports_ = '/reports';
  static const apiKeys = RouteRef('/api-keys', []);
  static const String apiKeys_ = '/api-keys';
  static const profileRoot = RouteRef('/profile', []);
  static const String profileRoot_ = '/profile';
  static const profileSecurity = RouteRef('/profile/security', []);
  static const String profileSecurity_ = '/profile/security';
  static const appearance = RouteRef('/appearance', []);
  static const String appearance_ = '/appearance';
  static const billingRoot = RouteRef('/billing', []);
  static const String billingRoot_ = '/billing';
  static const billingSelfHostPurchase = RouteRef(
    '/billing/self-host-purchase',
    [],
  );
  static const String billingSelfHostPurchase_ = '/billing/self-host-purchase';
  static const loading = RouteRef('/loading', []);
  static const String loading_ = '/loading';
  static const currenciesBootstrap = RouteRef('/currencies-bootstrap', []);
  static const String currenciesBootstrap_ = '/currencies-bootstrap';
  static const login = RouteRef('/login', []);
  static const String login_ = '/login';
  static const register = RouteRef('/register', []);
  static const String register_ = '/register';
  static const verifyTwoFactor = RouteRef('/verify-2fa', []);
  static const String verifyTwoFactor_ = '/verify-2fa';
  static const forgotPassword = RouteRef('/forgot-password', []);
  static const String forgotPassword_ = '/forgot-password';
  static const blocked = RouteRef('/blocked', []);
  static const String blocked_ = '/blocked';
  static const scan = RouteRef('/scan', []);
  static const String scan_ = '/scan';
  static const sharedView = RouteRef('/shared', []);
  static const String sharedView_ = '/shared';
  static const admin = RouteRef('/admin', []);
  static const String admin_ = '/admin';
  static const adminUsers = RouteRef('/admin/users', []);
  static const String adminUsers_ = '/admin/users';
  static const adminUnblockRequests = RouteRef('/admin/unblock-requests', []);
  static const String adminUnblockRequests_ = '/admin/unblock-requests';
  static const adminSubscriptions = RouteRef('/admin/subscriptions', []);
  static const String adminSubscriptions_ = '/admin/subscriptions';
  static const adminCollections = RouteRef('/admin/collections', []);
  static const String adminCollections_ = '/admin/collections';
  static const adminBranding = RouteRef('/admin/branding', []);
  static const String adminBranding_ = '/admin/branding';
  static const adminLandingPage = RouteRef('/admin/landing-page', []);
  static const String adminLandingPage_ = '/admin/landing-page';
  static const adminAuth = RouteRef('/admin/auth', []);
  static const String adminAuth_ = '/admin/auth';
  static const adminAi = RouteRef('/admin/ai', []);
  static const String adminAi_ = '/admin/ai';
  static const adminBackup = RouteRef('/admin/backup', []);
  static const String adminBackup_ = '/admin/backup';
  static const adminModules = RouteRef('/admin/modules', []);
  static const String adminModules_ = '/admin/modules';
  static const adminSupportLinks = RouteRef('/admin/support-links', []);
  static const String adminSupportLinks_ = '/admin/support-links';
  static const adminInstanceSettings = RouteRef('/admin/settings', []);
  static const String adminInstanceSettings_ = '/admin/settings';
  static const adminMcpConfig = RouteRef('/admin/mcp-config', []);
  static const String adminMcpConfig_ = '/admin/mcp-config';
  static const onboarding = RouteRef('/onboarding', []);
  static const String onboarding_ = '/onboarding';
  static const syncDiagnostics = RouteRef('/sync-diagnostics', []);
  static const String syncDiagnostics_ = '/sync-diagnostics';
  static const importHub = RouteRef('/import', []);
  static const String importHub_ = '/import';
  static const importHomebox = RouteRef('/import/homebox', []);
  static const String importHomebox_ = '/import/homebox';
  static const importSpoolman = RouteRef('/import/spoolman', []);
  static const String importSpoolman_ = '/import/spoolman';
  static const importWallos = RouteRef('/import/wallos', []);
  static const String importWallos_ = '/import/wallos';
  static const importFirefly = RouteRef('/import/firefly', []);
  static const String importFirefly_ = '/import/firefly';
  static const importMealie = RouteRef('/import/mealie', []);
  static const String importMealie_ = '/import/mealie';
  static const importTandoor = RouteRef('/import/tandoor', []);
  static const String importTandoor_ = '/import/tandoor';
  static const importGrocy = RouteRef('/import/grocy', []);
  static const String importGrocy_ = '/import/grocy';
  static const wardrobeRoot = RouteRef('/wardrobe', []);
  static const String wardrobeRoot_ = '/wardrobe';
  static const wardrobeItemNew = RouteRef('/wardrobe/items/new', []);
  static const String wardrobeItemNew_ = '/wardrobe/items/new';
  static const wardrobeItemDetail = RouteRef('/wardrobe/items/:id', <String>[
    'id',
  ]);
  static String wardrobeItemDetail_({required String id}) =>
      '/wardrobe/items/$id';
  static const wardrobeItemEdit = RouteRef('/wardrobe/items/:id/edit', <String>[
    'id',
  ]);
  static String wardrobeItemEdit_({required String id}) =>
      '/wardrobe/items/$id/edit';
  static const wardrobeToday = RouteRef('/wardrobe/today', []);
  static const String wardrobeToday_ = '/wardrobe/today';
  static const wardrobeCareSearch = RouteRef('/wardrobe/care/search', []);
  static const String wardrobeCareSearch_ = '/wardrobe/care/search';
  static const wardrobeImport = RouteRef('/wardrobe/import', []);
  static const String wardrobeImport_ = '/wardrobe/import';
  static const wardrobeShares = RouteRef('/wardrobe/shares', []);
  static const String wardrobeShares_ = '/wardrobe/shares';
  static const wardrobeAi = RouteRef('/wardrobe/ai', []);
  static const String wardrobeAi_ = '/wardrobe/ai';
  static const wardrobeAiSettings = RouteRef('/wardrobe/ai/settings', []);
  static const String wardrobeAiSettings_ = '/wardrobe/ai/settings';
  static const wardrobeAiAudit = RouteRef('/wardrobe/ai/audit', []);
  static const String wardrobeAiAudit_ = '/wardrobe/ai/audit';
  static const wardrobeLooks = RouteRef('/wardrobe/looks', []);
  static const String wardrobeLooks_ = '/wardrobe/looks';
  static const wardrobeLookDetail = RouteRef('/wardrobe/looks/:id', <String>[
    'id',
  ]);
  static String wardrobeLookDetail_({required String id}) =>
      '/wardrobe/looks/$id';
  static const wardrobeLookEdit = RouteRef('/wardrobe/looks/:id/edit', <String>[
    'id',
  ]);
  static String wardrobeLookEdit_({required String id}) =>
      '/wardrobe/looks/$id/edit';
  static const wardrobeCalendar = RouteRef('/wardrobe/calendar', []);
  static const String wardrobeCalendar_ = '/wardrobe/calendar';
  static const wardrobeLending = RouteRef('/wardrobe/lending', []);
  static const String wardrobeLending_ = '/wardrobe/lending';
  static const wardrobeReports = RouteRef('/wardrobe/reports', []);
  static const String wardrobeReports_ = '/wardrobe/reports';
  static const wardrobeTrips = RouteRef('/wardrobe/trips', []);
  static const String wardrobeTrips_ = '/wardrobe/trips';
  static const wardrobeTripNew = RouteRef('/wardrobe/trips/new', []);
  static const String wardrobeTripNew_ = '/wardrobe/trips/new';
  static const wardrobeTripDetail = RouteRef('/wardrobe/trips/:id', <String>[
    'id',
  ]);
  static String wardrobeTripDetail_({required String id}) =>
      '/wardrobe/trips/$id';
  static const wardrobeWishlist = RouteRef('/wardrobe/wishlist', []);
  static const String wardrobeWishlist_ = '/wardrobe/wishlist';
  static const wardrobeWishlistNew = RouteRef('/wardrobe/wishlist/new', []);
  static const String wardrobeWishlistNew_ = '/wardrobe/wishlist/new';
  static const wardrobeWishlistDetail = RouteRef(
    '/wardrobe/wishlist/:id',
    <String>['id'],
  );
  static String wardrobeWishlistDetail_({required String id}) =>
      '/wardrobe/wishlist/$id';
}

typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

class RouteSpec {
  const RouteSpec({
    required this.id,
    required this.path,
    required this.module,
    required this.screenFactory,
    required this.showInDrawer,
    required this.showDrawer,
    required this.showBackButton,
    required this.primary,
    this.parent,
    this.params = const [],
    this.redirectTo,
    this.premium = false,
  });
  final String id, path, module;
  final ScreenFactory screenFactory;
  final bool showInDrawer, showDrawer, showBackButton, primary, premium;
  final String? parent;
  final List<String> params;
  final String? redirectTo;
}

final routeManifest = <RouteSpec>[
  RouteSpec(
    id: 'dashboard',
    path: '/dashboard',
    module: 'dashboard',
    screenFactory: (c, s) => screenFactories['dashboard']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'items',
    path: '/items',
    module: 'items',
    screenFactory: (c, s) => screenFactories['items']!(c, s),
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'itemsNew',
    path: '/items/new',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['itemsNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'items',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'itemsDetail',
    path: '/items/:id',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['itemsDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'items',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'itemsEdit',
    path: '/items/:id/edit',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['itemsEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'itemsDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'itemsActivity',
    path: '/items/:id/activity',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['itemsActivity']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'itemsDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'itemsLending',
    path: '/items/:id/lending',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['itemsLending']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'itemsDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'locations',
    path: '/locations',
    module: 'locations',
    screenFactory: (c, s) => screenFactories['locations']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'more',
    path: '/more',
    module: 'more',
    screenFactory: (c, s) => screenFactories['more']!(c, s),
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'locationsTags',
    path: '/locations/tags',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['locationsTags']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'locations',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'locationDetail',
    path: '/locations/:id',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['locationDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'locations',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'locationFloorPlan',
    path: '/locations/:id/floor-plan',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['locationFloorPlan']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'locationDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'trash',
    path: '/trash',
    module: 'items',
    screenFactory: (c, s) => screenFactories['trash']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'tags',
    path: '/tags',
    module: 'tags',
    screenFactory: (c, s) => screenFactories['tags']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'tagDetail',
    path: '/tags/:id',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['tagDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'tags',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settings',
    path: '/settings',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settings']!(c, s),
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryRoot',
    path: '/pantry',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFood',
    path: '/pantry/food',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFood']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'pantryRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodNew',
    path: '/pantry/food/new',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFood',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodCategories',
    path: '/pantry/food/categories',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodCategories']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFood',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodAuditGlobal',
    path: '/pantry/food/audit',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodAuditGlobal']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFood',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryLocations',
    path: '/pantry/food/locations',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryLocations']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFood',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodDetail',
    path: '/pantry/food/:id',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFood',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodBatches',
    path: '/pantry/food/:id/batches',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodBatches']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFoodDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodEdit',
    path: '/pantry/food/:id/edit',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFoodDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantryFoodItemAudit',
    path: '/pantry/food/:id/audit',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantryFoodItemAudit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantryFoodDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'foodBarcodeScan',
    path: '/scan/food',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['foodBarcodeScan']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingScanPrinting',
    path: '/scan/printing',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingScanPrinting']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySupplies',
    path: '/pantry/supplies',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySupplies']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'pantryRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySuppliesNew',
    path: '/pantry/supplies/new',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySuppliesNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantrySupplies',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySuppliesCategories',
    path: '/pantry/supplies/categories',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySuppliesCategories']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantrySupplies',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySuppliesDetail',
    path: '/pantry/supplies/:id',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySuppliesDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantrySupplies',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySuppliesBatches',
    path: '/pantry/supplies/:id/batches',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySuppliesBatches']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantrySuppliesDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'pantrySuppliesEdit',
    path: '/pantry/supplies/:id/edit',
    module: 'pantry',
    screenFactory: (c, s) => screenFactories['pantrySuppliesEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'pantrySuppliesDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingRoot',
    path: '/shopping',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingNew',
    path: '/shopping/new',
    module: 'shopping',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route shoppingNew');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'shoppingRoot',
    params: [],
    redirectTo: '/shopping?showCreate=true',
  ),
  RouteSpec(
    id: 'shoppingStores',
    path: '/shopping/stores',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingStores']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingStoreNew',
    path: '/shopping/stores/new',
    module: 'shopping',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route shoppingStoreNew');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'shoppingStores',
    params: [],
    redirectTo: '/shopping/stores',
  ),
  RouteSpec(
    id: 'shoppingStoreDetail',
    path: '/shopping/stores/:id',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingStoreDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingStores',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingAnalytics',
    path: '/shopping/analytics',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingAnalytics']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingTemplates',
    path: '/shopping/templates',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingTemplates']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingListDetail',
    path: '/shopping/:id',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingListDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'shoppingListTrip',
    path: '/shopping/:id/trip',
    module: 'shopping',
    screenFactory: (c, s) => screenFactories['shoppingListTrip']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'shoppingListDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesRoot',
    path: '/recipes',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesNew',
    path: '/recipes/new',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesCategories',
    path: '/recipes/categories',
    module: 'recipes',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route recipesCategories');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: [],
    redirectTo: '/recipes',
  ),
  RouteSpec(
    id: 'recipesTags',
    path: '/recipes/tags',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesTags']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesMealPlan',
    path: '/recipes/meal-plan',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesMealPlan']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesDetail',
    path: '/recipes/:id',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesDetailEdit',
    path: '/recipes/:id/edit',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesDetailEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'recipesCook',
    path: '/recipes/:id/cook',
    module: 'recipes',
    screenFactory: (c, s) => screenFactories['recipesCook']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'recipesRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingRoot',
    path: '/3d-printing',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingRoot']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingCreate',
    path: '/3d-printing/create',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingMaterials',
    path: '/3d-printing/materials',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingMaterials']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingManufacturers',
    path: '/3d-printing/manufacturers',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingManufacturers']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingPrinters',
    path: '/3d-printing/printers',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingPrinters']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingPrintersCreate',
    path: '/3d-printing/printers/create',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingPrintersCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingPrinters',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingPrinterDetail',
    path: '/3d-printing/printers/:id',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingPrinterDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingPrinters',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingPrinterEdit',
    path: '/3d-printing/printers/:id/edit',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingPrinterEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingPrinterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingSettings',
    path: '/3d-printing/settings',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingSettings']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingAttention',
    path: '/3d-printing/attention',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingAttention']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingInventory',
    path: '/3d-printing/inventory',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingInventory']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingLocations',
    path: '/3d-printing/locations',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingLocations']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingCatalog',
    path: '/3d-printing/catalog',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingCatalog']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: true,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingLabelPresets',
    path: '/3d-printing/label-presets',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingLabelPresets']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingSpoolDetail',
    path: '/3d-printing/:id',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingSpoolDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingSpoolEdit',
    path: '/3d-printing/:id/edit',
    module: 'threeDPrinting',
    screenFactory: (c, s) => screenFactories['printingSpoolEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingSpoolDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'printingSpoolWeightHistory',
    path: '/3d-printing/:id/weight-history',
    module: 'threeDPrinting',
    screenFactory: (c, s) =>
        screenFactories['printingSpoolWeightHistory']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'printingSpoolDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'utilitiesRoot',
    path: '/utilities',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['utilitiesRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'metersCreate',
    path: '/utilities/meters/create',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['metersCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'utilitiesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterDetail',
    path: '/utilities/meters/:id',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'utilitiesRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterEdit',
    path: '/utilities/meters/:id/edit',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterContracts',
    path: '/utilities/meters/:id/contracts',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterContracts']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterContractCreate',
    path: '/utilities/meters/:id/contracts/create',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterContractCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterContracts',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterContractEdit',
    path: '/utilities/meters/:id/contracts/:cid/edit',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterContractEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterContracts',
    params: <String>['id', 'cid'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterReadings',
    path: '/utilities/meters/:id/readings',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterReadings']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterDevices',
    path: '/utilities/meters/:id/devices',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterDevices']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'meterStats',
    path: '/utilities/meters/:id/stats',
    module: 'utilities',
    screenFactory: (c, s) => screenFactories['meterStats']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'meterDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerRoot',
    path: '/subscription-tracker',
    module: 'subscriptionTracker',
    screenFactory: (c, s) => screenFactories['subscriptionTrackerRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerAll',
    path: '/subscription-tracker/all',
    module: 'subscriptionTracker',
    screenFactory: (c, s) => screenFactories['subscriptionTrackerAll']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerCreate',
    path: '/subscription-tracker/create',
    module: 'subscriptionTracker',
    screenFactory: (c, s) =>
        screenFactories['subscriptionTrackerCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerExpenses',
    path: '/subscription-tracker/expenses',
    module: 'subscriptionTracker',
    screenFactory: (c, s) =>
        screenFactories['subscriptionTrackerExpenses']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerCalendar',
    path: '/subscription-tracker/calendar',
    module: 'subscriptionTracker',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route subscriptionTrackerCalendar');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: '/subscription-tracker',
  ),
  RouteSpec(
    id: 'subscriptionTrackerBudgets',
    path: '/subscription-tracker/budgets',
    module: 'subscriptionTracker',
    screenFactory: (c, s) =>
        screenFactories['subscriptionTrackerBudgets']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerImport',
    path: '/subscription-tracker/import',
    module: 'subscriptionTracker',
    screenFactory: (c, s) =>
        screenFactories['subscriptionTrackerImport']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerDetail',
    path: '/subscription-tracker/:id',
    module: 'subscriptionTracker',
    screenFactory: (c, s) =>
        screenFactories['subscriptionTrackerDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionTrackerEdit',
    path: '/subscription-tracker/:id/edit',
    module: 'subscriptionTracker',
    screenFactory: (c, s) => screenFactories['subscriptionTrackerEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'subscriptionTrackerDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'subscriptionsLegacy',
    path: '/subscriptions',
    module: 'subscriptionTracker',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route subscriptionsLegacy');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: '/subscription-tracker',
  ),
  RouteSpec(
    id: 'subscriptionsAllLegacy',
    path: '/subscriptions/all',
    module: 'subscriptionTracker',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route subscriptionsAllLegacy');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: '/subscription-tracker/all',
  ),
  RouteSpec(
    id: 'subscriptionsExpensesLegacy',
    path: '/subscriptions/expenses',
    module: 'subscriptionTracker',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route subscriptionsExpensesLegacy');
    },
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: '/subscription-tracker/expenses',
  ),
  RouteSpec(
    id: 'settingsModules',
    path: '/settings/modules',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsModules']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsChangePassword',
    path: '/settings/change-password',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsChangePassword']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsEditProfile',
    path: '/settings/edit-profile',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsEditProfile']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsAbout',
    path: '/settings/about',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsAbout']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsSupport',
    path: '/settings/support',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsSupport']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsCollection',
    path: '/settings/collection',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsCollection']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsMembers',
    path: '/settings/members',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsMembers']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsInvites',
    path: '/settings/invites',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsInvites']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsRoles',
    path: '/settings/roles',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsRoles']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsNotifiers',
    path: '/settings/notifiers',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsNotifiers']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsShares',
    path: '/settings/shares',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsShares']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsTools',
    path: '/settings/tools',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsTools']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsSubscription',
    path: '/settings/subscription',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsSubscription']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsTrash',
    path: '/settings/trash',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsTrash']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsImports',
    path: '/settings/imports',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsImports']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsNotificationLog',
    path: '/settings/notification-log',
    module: 'settings',
    screenFactory: (c, s) => screenFactories['settingsNotificationLog']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'settingsNotificationChannels',
    path: '/settings/notification-channels',
    module: 'settings',
    screenFactory: (c, s) =>
        screenFactories['settingsNotificationChannels']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'settings',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesRoot',
    path: '/expenses',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesRoot']!(c, s),
    showInDrawer: true,
    showDrawer: true,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesWallets',
    path: '/expenses/wallets',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesWallets']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesWalletCreate',
    path: '/expenses/wallets/create',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesWalletCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesWallets',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesWalletDetail',
    path: '/expenses/wallets/:id',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesWalletDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesWallets',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesWalletEdit',
    path: '/expenses/wallets/:id/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesWalletEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesWalletDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesWalletTransactions',
    path: '/expenses/wallets/:id/transactions',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesWalletTransactions']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesWalletDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesCategories',
    path: '/expenses/categories',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesCategories']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesCategoryCreate',
    path: '/expenses/categories/create',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesCategoryCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesCategories',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesCategoryEdit',
    path: '/expenses/categories/:id/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesCategoryEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesCategories',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTransactionsList',
    path: '/expenses/transactions',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTransactionsList']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: true,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTransactionCreate',
    path: '/expenses/transactions/create',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesTransactionCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesTransactionsList',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTransactionDetail',
    path: '/expenses/transactions/:txId',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesTransactionDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesTransactionsList',
    params: <String>['txId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTransactionEdit',
    path: '/expenses/transactions/:txId/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTransactionEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesTransactionDetail',
    params: <String>['txId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTransactionMapPicker',
    path: '/expenses/transactions/map-picker',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesTransactionMapPicker']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesTransactionsList',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesBudgets',
    path: '/expenses/budgets',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesBudgets']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesBudgetCreate',
    path: '/expenses/budgets/create',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesBudgetCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesBudgets',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesBudgetCategoriesReorder',
    path: '/expenses/budgets/categories/reorder',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesBudgetCategoriesReorder']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesBudgets',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesBudgetDetail',
    path: '/expenses/budgets/:budgetId',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesBudgetDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesBudgets',
    params: <String>['budgetId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesBudgetEdit',
    path: '/expenses/budgets/:budgetId/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesBudgetEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesBudgetDetail',
    params: <String>['budgetId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTags',
    path: '/expenses/tags',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTags']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTagGroups',
    path: '/expenses/tags/groups',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTagGroups']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesTags',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTagGroupDetail',
    path: '/expenses/tags/groups/:groupId',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTagGroupDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesTagGroups',
    params: <String>['groupId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTemplates',
    path: '/expenses/templates',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTemplates']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTemplateCreate',
    path: '/expenses/templates/create',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTemplateCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesTemplates',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesTemplateEdit',
    path: '/expenses/templates/:templateId/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesTemplateEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesTemplates',
    params: <String>['templateId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesExchangeRates',
    path: '/expenses/exchange-rates',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesExchangeRates']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesImport',
    path: '/expenses/import',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesImport']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesStatistics',
    path: '/expenses/statistics',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesStatistics']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesFormat',
    path: '/expenses/format',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesFormat']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesSettings',
    path: '/expenses/settings',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesSettings']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesClusters',
    path: '/expenses/clusters',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesClusters']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesNormalizationRules',
    path: '/expenses/clusters/rules',
    module: 'expenses',
    screenFactory: (c, s) =>
        screenFactories['expensesNormalizationRules']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesClusters',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesEnvelopes',
    path: '/expenses/envelopes',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesEnvelopes']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesMcp',
    path: '/expenses/mcp',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesMcp']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesMap',
    path: '/expenses/map',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesMap']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesExplorers',
    path: '/expenses/explorers',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesExplorers']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: true,
    primary: false,
    premium: false,
    parent: 'expensesRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesExplorerCreate',
    path: '/expenses/explorers/create',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesExplorerCreate']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesExplorers',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesExplorerEdit',
    path: '/expenses/explorers/:explorerId/edit',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesExplorerEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesExplorers',
    params: <String>['explorerId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'expensesExplorerResults',
    path: '/expenses/explorers/:explorerId/results',
    module: 'expenses',
    screenFactory: (c, s) => screenFactories['expensesExplorerResults']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'expensesExplorers',
    params: <String>['explorerId'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'notifications',
    path: '/notifications',
    module: 'notifications',
    screenFactory: (c, s) => screenFactories['notifications']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'notificationsPreferences',
    path: '/notifications/preferences',
    module: 'notifications',
    screenFactory: (c, s) => screenFactories['notificationsPreferences']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'notifications',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'maintenance',
    path: '/maintenance',
    module: 'maintenance',
    screenFactory: (c, s) => screenFactories['maintenance']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'maintenanceDetail',
    path: '/maintenance/:id',
    module: 'maintenance',
    screenFactory: (c, s) => screenFactories['maintenanceDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'maintenance',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'templatesRoot',
    path: '/templates',
    module: 'templates',
    screenFactory: (c, s) => screenFactories['templatesRoot']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'templateDetail',
    path: '/templates/:id',
    module: 'templates',
    screenFactory: (c, s) => screenFactories['templateDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'templatesRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'calendar',
    path: '/calendar',
    module: 'calendar',
    screenFactory: (c, s) => screenFactories['calendar']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'reports',
    path: '/reports',
    module: 'reports',
    screenFactory: (c, s) => screenFactories['reports']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'apiKeys',
    path: '/api-keys',
    module: 'apiKeys',
    screenFactory: (c, s) => screenFactories['apiKeys']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'profileRoot',
    path: '/profile',
    module: 'profile',
    screenFactory: (c, s) => screenFactories['profileRoot']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'profileSecurity',
    path: '/profile/security',
    module: 'profile',
    screenFactory: (c, s) => screenFactories['profileSecurity']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'profileRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'appearance',
    path: '/appearance',
    module: 'appearance',
    screenFactory: (c, s) => screenFactories['appearance']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'billingRoot',
    path: '/billing',
    module: 'billing',
    screenFactory: (c, s) => screenFactories['billingRoot']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'billingSelfHostPurchase',
    path: '/billing/self-host-purchase',
    module: 'billing',
    screenFactory: (c, s) => screenFactories['billingSelfHostPurchase']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'billingRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'loading',
    path: '/loading',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route loading');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'currenciesBootstrap',
    path: '/currencies-bootstrap',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route currenciesBootstrap');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'login',
    path: '/login',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route login');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'register',
    path: '/register',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route register');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'verifyTwoFactor',
    path: '/verify-2fa',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route verifyTwoFactor');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'forgotPassword',
    path: '/forgot-password',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route forgotPassword');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'blocked',
    path: '/blocked',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route blocked');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'scan',
    path: '/scan',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route scan');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'sharedView',
    path: '/shared',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route sharedView');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'admin',
    path: '/admin',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route admin');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminUsers',
    path: '/admin/users',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminUsers');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminUnblockRequests',
    path: '/admin/unblock-requests',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminUnblockRequests');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminSubscriptions',
    path: '/admin/subscriptions',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminSubscriptions');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminCollections',
    path: '/admin/collections',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminCollections');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminBranding',
    path: '/admin/branding',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminBranding');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminLandingPage',
    path: '/admin/landing-page',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminLandingPage');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminAuth',
    path: '/admin/auth',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminAuth');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminAi',
    path: '/admin/ai',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminAi');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminBackup',
    path: '/admin/backup',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminBackup');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminModules',
    path: '/admin/modules',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminModules');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminSupportLinks',
    path: '/admin/support-links',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminSupportLinks');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminInstanceSettings',
    path: '/admin/settings',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminInstanceSettings');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'adminMcpConfig',
    path: '/admin/mcp-config',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route adminMcpConfig');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'onboarding',
    path: '/onboarding',
    module: 'standalone',
    screenFactory: // ignore: dead_code
    (c, s) {
      throw UnimplementedError('Route onboarding');
    },
    showInDrawer: false,
    showDrawer: true,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'syncDiagnostics',
    path: '/sync-diagnostics',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['syncDiagnostics']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importHub',
    path: '/import',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importHub']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importHomebox',
    path: '/import/homebox',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importHomebox']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importSpoolman',
    path: '/import/spoolman',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importSpoolman']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importWallos',
    path: '/import/wallos',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importWallos']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importFirefly',
    path: '/import/firefly',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importFirefly']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importMealie',
    path: '/import/mealie',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importMealie']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importTandoor',
    path: '/import/tandoor',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importTandoor']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'importGrocy',
    path: '/import/grocy',
    module: 'standalone',
    screenFactory: (c, s) => screenFactories['importGrocy']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'importHub',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeRoot',
    path: '/wardrobe',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeRoot']!(c, s),
    showInDrawer: true,
    showDrawer: false,
    showBackButton: false,
    primary: true,
    premium: true,
    parent: null,
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeItemNew',
    path: '/wardrobe/items/new',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeItemNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeItemDetail',
    path: '/wardrobe/items/:id',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeItemDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeItemEdit',
    path: '/wardrobe/items/:id/edit',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeItemEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeItemDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeToday',
    path: '/wardrobe/today',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeToday']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeCareSearch',
    path: '/wardrobe/care/search',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeCareSearch']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeImport',
    path: '/wardrobe/import',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeImport']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeShares',
    path: '/wardrobe/shares',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeShares']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeAi',
    path: '/wardrobe/ai',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeAi']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeAiSettings',
    path: '/wardrobe/ai/settings',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeAiSettings']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeAi',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeAiAudit',
    path: '/wardrobe/ai/audit',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeAiAudit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeAi',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeLooks',
    path: '/wardrobe/looks',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeLooks']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeLookDetail',
    path: '/wardrobe/looks/:id',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeLookDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeLooks',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeLookEdit',
    path: '/wardrobe/looks/:id/edit',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeLookEdit']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeLookDetail',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeCalendar',
    path: '/wardrobe/calendar',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeCalendar']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeLending',
    path: '/wardrobe/lending',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeLending']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeReports',
    path: '/wardrobe/reports',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeReports']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeTrips',
    path: '/wardrobe/trips',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeTrips']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeTripNew',
    path: '/wardrobe/trips/new',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeTripNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeTrips',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeTripDetail',
    path: '/wardrobe/trips/:id',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeTripDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeTrips',
    params: <String>['id'],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeWishlist',
    path: '/wardrobe/wishlist',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeWishlist']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeRoot',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeWishlistNew',
    path: '/wardrobe/wishlist/new',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeWishlistNew']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeWishlist',
    params: [],
    redirectTo: null,
  ),
  RouteSpec(
    id: 'wardrobeWishlistDetail',
    path: '/wardrobe/wishlist/:id',
    module: 'wardrobe',
    screenFactory: (c, s) => screenFactories['wardrobeWishlistDetail']!(c, s),
    showInDrawer: false,
    showDrawer: false,
    showBackButton: false,
    primary: false,
    premium: false,
    parent: 'wardrobeWishlist',
    params: <String>['id'],
    redirectTo: null,
  ),
];
