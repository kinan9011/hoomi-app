// GENERATED — do not edit by hand.
// Regenerate: dart run build_runner build
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart' show screenFactories;
class RouteRef {
  const RouteRef(this.path, [this.params = const []]);
  final String path;
  final List<String> params;
}
class Routes {
  static const pantryRoot = RouteRef('/pantry', []);
  static String pantryRoot_() => '/pantry';
  static const pantryFood = RouteRef('/pantry/food', []);
  static String pantryFood_() => '/pantry/food';
  static const pantryFoodNew = RouteRef('/pantry/food/new', []);
  static String pantryFoodNew_() => '/pantry/food/new';
  static const pantryFoodCategories = RouteRef('/pantry/food/categories', []);
  static String pantryFoodCategories_() => '/pantry/food/categories';
  static const pantryFoodByLocation = RouteRef('/pantry/food/by-location', []);
  static String pantryFoodByLocation_() => '/pantry/food/by-location';
  static const pantryFoodAuditGlobal = RouteRef('/pantry/food/audit', []);
  static String pantryFoodAuditGlobal_() => '/pantry/food/audit';
  static const pantryFoodDetail = RouteRef('/pantry/food/:id', <String>['id']);
  static String pantryFoodDetail_({required String id}) => '/pantry/food/$id';
  static const pantryFoodBatches = RouteRef('/pantry/food/:id/batches', <String>['id']);
  static String pantryFoodBatches_({required String id}) => '/pantry/food/$id/batches';
  static const pantryFoodEdit = RouteRef('/pantry/food/:id/edit', <String>['id']);
  static String pantryFoodEdit_({required String id}) => '/pantry/food/$id/edit';
  static const pantryFoodItemAudit = RouteRef('/pantry/food/:id/audit', <String>['id']);
  static String pantryFoodItemAudit_({required String id}) => '/pantry/food/$id/audit';
  static const foodBarcodeScan = RouteRef('/pantry/food/barcode-scan', []);
  static String foodBarcodeScan_() => '/pantry/food/barcode-scan';
  static const pantrySupplies = RouteRef('/pantry/supplies', []);
  static String pantrySupplies_() => '/pantry/supplies';
  static const pantrySuppliesNew = RouteRef('/pantry/supplies/new', []);
  static String pantrySuppliesNew_() => '/pantry/supplies/new';
  static const pantrySuppliesCategories = RouteRef('/pantry/supplies/categories', []);
  static String pantrySuppliesCategories_() => '/pantry/supplies/categories';
  static const pantrySuppliesDetail = RouteRef('/pantry/supplies/:id', <String>['id']);
  static String pantrySuppliesDetail_({required String id}) => '/pantry/supplies/$id';
  static const pantrySuppliesBatches = RouteRef('/pantry/supplies/:id/batches', <String>['id']);
  static String pantrySuppliesBatches_({required String id}) => '/pantry/supplies/$id/batches';
  static const shoppingRoot = RouteRef('/shopping', []);
  static String shoppingRoot_() => '/shopping';
  static const shoppingNew = RouteRef('/shopping/new', []);
  static String shoppingNew_() => '/shopping/new';
  static const shoppingStores = RouteRef('/shopping/stores', []);
  static String shoppingStores_() => '/shopping/stores';
  static const shoppingStoreNew = RouteRef('/shopping/stores/new', []);
  static String shoppingStoreNew_() => '/shopping/stores/new';
  static const shoppingStoreDetail = RouteRef('/shopping/stores/:id', <String>['id']);
  static String shoppingStoreDetail_({required String id}) => '/shopping/stores/$id';
  static const shoppingTemplates = RouteRef('/shopping/templates', []);
  static String shoppingTemplates_() => '/shopping/templates';
  static const shoppingAnalytics = RouteRef('/shopping/analytics', []);
  static String shoppingAnalytics_() => '/shopping/analytics';
  static const shoppingListDetail = RouteRef('/shopping/:id', <String>['id']);
  static String shoppingListDetail_({required String id}) => '/shopping/$id';
  static const shoppingListTrip = RouteRef('/shopping/:id/trip', <String>['id']);
  static String shoppingListTrip_({required String id}) => '/shopping/$id/trip';
  static const recipesRoot = RouteRef('/recipes', []);
  static String recipesRoot_() => '/recipes';
  static const recipesNew = RouteRef('/recipes/new', []);
  static String recipesNew_() => '/recipes/new';
  static const recipesCategories = RouteRef('/recipes/categories', []);
  static String recipesCategories_() => '/recipes/categories';
  static const recipesTags = RouteRef('/recipes/tags', []);
  static String recipesTags_() => '/recipes/tags';
  static const recipesMealPlan = RouteRef('/recipes/meal-plan', []);
  static String recipesMealPlan_() => '/recipes/meal-plan';
  static const recipesDetail = RouteRef('/recipes/:id', <String>['id']);
  static String recipesDetail_({required String id}) => '/recipes/$id';
  static const recipesDetailEdit = RouteRef('/recipes/:id/edit', <String>['id']);
  static String recipesDetailEdit_({required String id}) => '/recipes/$id/edit';
  static const printingRoot = RouteRef('/3d-printing', []);
  static String printingRoot_() => '/3d-printing';
  static const printingCreate = RouteRef('/3d-printing/create', []);
  static String printingCreate_() => '/3d-printing/create';
  static const printingMaterials = RouteRef('/3d-printing/materials', []);
  static String printingMaterials_() => '/3d-printing/materials';
  static const printingManufacturers = RouteRef('/3d-printing/manufacturers', []);
  static String printingManufacturers_() => '/3d-printing/manufacturers';
  static const printingPrinters = RouteRef('/3d-printing/printers', []);
  static String printingPrinters_() => '/3d-printing/printers';
  static const printingPrintersCreate = RouteRef('/3d-printing/printers/create', []);
  static String printingPrintersCreate_() => '/3d-printing/printers/create';
  static const printingPrinterDetail = RouteRef('/3d-printing/printers/:id', <String>['id']);
  static String printingPrinterDetail_({required String id}) => '/3d-printing/printers/$id';
  static const printingPrinterEdit = RouteRef('/3d-printing/printers/:id/edit', <String>['id']);
  static String printingPrinterEdit_({required String id}) => '/3d-printing/printers/$id/edit';
  static const printingSettings = RouteRef('/3d-printing/settings', []);
  static String printingSettings_() => '/3d-printing/settings';
  static const printingExtraFieldDefs = RouteRef('/3d-printing/extra-field-defs', []);
  static String printingExtraFieldDefs_() => '/3d-printing/extra-field-defs';
  static const printingBackup = RouteRef('/3d-printing/backup', []);
  static String printingBackup_() => '/3d-printing/backup';
  static const printingDashboardConfig = RouteRef('/3d-printing/dashboard-config', []);
  static String printingDashboardConfig_() => '/3d-printing/dashboard-config';
  static const printingInventory = RouteRef('/3d-printing/inventory', []);
  static String printingInventory_() => '/3d-printing/inventory';
  static const printingLocations = RouteRef('/3d-printing/locations', []);
  static String printingLocations_() => '/3d-printing/locations';
  static const printingSpoolDetail = RouteRef('/3d-printing/:id', <String>['id']);
  static String printingSpoolDetail_({required String id}) => '/3d-printing/$id';
  static const printingSpoolWeightHistory = RouteRef('/3d-printing/:id/weight-history', <String>['id']);
  static String printingSpoolWeightHistory_({required String id}) => '/3d-printing/$id/weight-history';
  static const utilitiesRoot = RouteRef('/utilities', []);
  static String utilitiesRoot_() => '/utilities';
  static const metersCreate = RouteRef('/utilities/meters/create', []);
  static String metersCreate_() => '/utilities/meters/create';
  static const meterDetail = RouteRef('/utilities/meters/:id', <String>['id']);
  static String meterDetail_({required String id}) => '/utilities/meters/$id';
  static const meterEdit = RouteRef('/utilities/meters/:id/edit', <String>['id']);
  static String meterEdit_({required String id}) => '/utilities/meters/$id/edit';
  static const meterContracts = RouteRef('/utilities/meters/:id/contracts', <String>['id']);
  static String meterContracts_({required String id}) => '/utilities/meters/$id/contracts';
  static const meterContractCreate = RouteRef('/utilities/meters/:id/contracts/create', <String>['id']);
  static String meterContractCreate_({required String id}) => '/utilities/meters/$id/contracts/create';
  static const meterContractEdit = RouteRef('/utilities/meters/:id/contracts/:cid/edit', <String>['id', 'cid']);
  static String meterContractEdit_({required String id, required String cid}) => '/utilities/meters/$id/contracts/$cid/edit';
  static const meterReadings = RouteRef('/utilities/meters/:id/readings', <String>['id']);
  static String meterReadings_({required String id}) => '/utilities/meters/$id/readings';
  static const meterDevices = RouteRef('/utilities/meters/:id/devices', <String>['id']);
  static String meterDevices_({required String id}) => '/utilities/meters/$id/devices';
  static const meterStats = RouteRef('/utilities/meters/:id/stats', <String>['id']);
  static String meterStats_({required String id}) => '/utilities/meters/$id/stats';
  static const subscriptionTrackerRoot = RouteRef('/subscription-tracker', []);
  static String subscriptionTrackerRoot_() => '/subscription-tracker';
  static const subscriptionTrackerAll = RouteRef('/subscription-tracker/all', []);
  static String subscriptionTrackerAll_() => '/subscription-tracker/all';
  static const subscriptionTrackerCreate = RouteRef('/subscription-tracker/create', []);
  static String subscriptionTrackerCreate_() => '/subscription-tracker/create';
  static const subscriptionTrackerExpenses = RouteRef('/subscription-tracker/expenses', []);
  static String subscriptionTrackerExpenses_() => '/subscription-tracker/expenses';
  static const subscriptionTrackerCalendar = RouteRef('/subscription-tracker/calendar', []);
  static String subscriptionTrackerCalendar_() => '/subscription-tracker/calendar';
  static const subscriptionTrackerBudgets = RouteRef('/subscription-tracker/budgets', []);
  static String subscriptionTrackerBudgets_() => '/subscription-tracker/budgets';
  static const subscriptionTrackerImport = RouteRef('/subscription-tracker/import', []);
  static String subscriptionTrackerImport_() => '/subscription-tracker/import';
  static const subscriptionTrackerDetail = RouteRef('/subscription-tracker/:id', <String>['id']);
  static String subscriptionTrackerDetail_({required String id}) => '/subscription-tracker/$id';
  static const subscriptionTrackerEdit = RouteRef('/subscription-tracker/:id/edit', <String>['id']);
  static String subscriptionTrackerEdit_({required String id}) => '/subscription-tracker/$id/edit';
  static const subscriptionsLegacy = RouteRef('/subscriptions', []);
  static String subscriptionsLegacy_() => '/subscriptions';
  static const subscriptionsAllLegacy = RouteRef('/subscriptions/all', []);
  static String subscriptionsAllLegacy_() => '/subscriptions/all';
  static const subscriptionsExpensesLegacy = RouteRef('/subscriptions/expenses', []);
  static String subscriptionsExpensesLegacy_() => '/subscriptions/expenses';
}
typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);
class RouteSpec {
  const RouteSpec({required this.id, required this.path, required this.module, required this.screenFactory, required this.fullscreen, required this.showInDrawer, required this.primary, this.parent, this.params = const [], this.redirectTo});
  final String id, path, module;
  final ScreenFactory screenFactory;
  final bool fullscreen, showInDrawer, primary;
  final String? parent;
  final List<String> params;
  final String? redirectTo;
}
final routeManifest = <RouteSpec>[
  RouteSpec(id: 'pantryRoot', path: '/pantry', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'pantryFood', path: '/pantry/food', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFood']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryRoot', params: [], redirectTo: null),
  RouteSpec(id: 'pantryFoodNew', path: '/pantry/food/new', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodNew']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFood', params: [], redirectTo: null),
  RouteSpec(id: 'pantryFoodCategories', path: '/pantry/food/categories', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodCategories']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFood', params: [], redirectTo: null),
  RouteSpec(id: 'pantryFoodByLocation', path: '/pantry/food/by-location', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodByLocation']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFood', params: [], redirectTo: null),
  RouteSpec(id: 'pantryFoodAuditGlobal', path: '/pantry/food/audit', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodAuditGlobal']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFood', params: [], redirectTo: null),
  RouteSpec(id: 'pantryFoodDetail', path: '/pantry/food/:id', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFood', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'pantryFoodBatches', path: '/pantry/food/:id/batches', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodBatches']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFoodDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'pantryFoodEdit', path: '/pantry/food/:id/edit', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFoodDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'pantryFoodItemAudit', path: '/pantry/food/:id/audit', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodItemAudit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryFoodDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'foodBarcodeScan', path: '/pantry/food/barcode-scan', module: 'pantry', screenFactory: (c, s) => screenFactories['foodBarcodeScan']!(c, s), fullscreen: true, showInDrawer: false, primary: false, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'pantrySupplies', path: '/pantry/supplies', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySupplies']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryRoot', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesNew', path: '/pantry/supplies/new', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesNew']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesCategories', path: '/pantry/supplies/categories', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesCategories']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesDetail', path: '/pantry/supplies/:id', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesBatches', path: '/pantry/supplies/:id/batches', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesBatches']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySuppliesDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'shoppingRoot', path: '/shopping', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'shoppingNew', path: '/shopping/new', module: 'shopping', screenFactory: // ignore: dead_code
          (c, s) { throw UnimplementedError('Route shoppingNew'); }, fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingRoot', params: [], redirectTo: '/shopping?showCreate=true'),
  RouteSpec(id: 'shoppingStores', path: '/shopping/stores', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingStores']!(c, s), fullscreen: false, showInDrawer: true, primary: false, parent: 'shoppingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'shoppingStoreNew', path: '/shopping/stores/new', module: 'shopping', screenFactory: // ignore: dead_code
          (c, s) { throw UnimplementedError('Route shoppingStoreNew'); }, fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingStores', params: [], redirectTo: '/shopping/stores'),
  RouteSpec(id: 'shoppingStoreDetail', path: '/shopping/stores/:id', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingStoreDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingStores', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'shoppingTemplates', path: '/shopping/templates', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingTemplates']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'shoppingAnalytics', path: '/shopping/analytics', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingAnalytics']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'shoppingListDetail', path: '/shopping/:id', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingListDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingRoot', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'shoppingListTrip', path: '/shopping/:id/trip', module: 'shopping', screenFactory: (c, s) => screenFactories['shoppingListTrip']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'shoppingListDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'recipesRoot', path: '/recipes', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'recipesNew', path: '/recipes/new', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesNew']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesRoot', params: [], redirectTo: null),
  RouteSpec(id: 'recipesCategories', path: '/recipes/categories', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesCategories']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesRoot', params: [], redirectTo: null),
  RouteSpec(id: 'recipesTags', path: '/recipes/tags', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesTags']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesRoot', params: [], redirectTo: null),
  RouteSpec(id: 'recipesMealPlan', path: '/recipes/meal-plan', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesMealPlan']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesRoot', params: [], redirectTo: null),
  RouteSpec(id: 'recipesDetail', path: '/recipes/:id', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesRoot', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'recipesDetailEdit', path: '/recipes/:id/edit', module: 'recipes', screenFactory: (c, s) => screenFactories['recipesDetailEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'recipesDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'printingRoot', path: '/3d-printing', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'printingCreate', path: '/3d-printing/create', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingCreate']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingMaterials', path: '/3d-printing/materials', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingMaterials']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingManufacturers', path: '/3d-printing/manufacturers', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingManufacturers']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingPrinters', path: '/3d-printing/printers', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingPrinters']!(c, s), fullscreen: false, showInDrawer: true, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingPrintersCreate', path: '/3d-printing/printers/create', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingPrintersCreate']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingPrinters', params: [], redirectTo: null),
  RouteSpec(id: 'printingPrinterDetail', path: '/3d-printing/printers/:id', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingPrinterDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingPrinters', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'printingPrinterEdit', path: '/3d-printing/printers/:id/edit', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingPrinterEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingPrinterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'printingSettings', path: '/3d-printing/settings', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingSettings']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingExtraFieldDefs', path: '/3d-printing/extra-field-defs', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingExtraFieldDefs']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingBackup', path: '/3d-printing/backup', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingBackup']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingDashboardConfig', path: '/3d-printing/dashboard-config', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingDashboardConfig']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingInventory', path: '/3d-printing/inventory', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingInventory']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingLocations', path: '/3d-printing/locations', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingLocations']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: [], redirectTo: null),
  RouteSpec(id: 'printingSpoolDetail', path: '/3d-printing/:id', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingSpoolDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingRoot', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'printingSpoolWeightHistory', path: '/3d-printing/:id/weight-history', module: 'threeDPrinting', screenFactory: (c, s) => screenFactories['printingSpoolWeightHistory']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'printingSpoolDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'utilitiesRoot', path: '/utilities', module: 'utilities', screenFactory: (c, s) => screenFactories['utilitiesRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'metersCreate', path: '/utilities/meters/create', module: 'utilities', screenFactory: (c, s) => screenFactories['metersCreate']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'utilitiesRoot', params: [], redirectTo: null),
  RouteSpec(id: 'meterDetail', path: '/utilities/meters/:id', module: 'utilities', screenFactory: (c, s) => screenFactories['meterDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'utilitiesRoot', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterEdit', path: '/utilities/meters/:id/edit', module: 'utilities', screenFactory: (c, s) => screenFactories['meterEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterContracts', path: '/utilities/meters/:id/contracts', module: 'utilities', screenFactory: (c, s) => screenFactories['meterContracts']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterContractCreate', path: '/utilities/meters/:id/contracts/create', module: 'utilities', screenFactory: (c, s) => screenFactories['meterContractCreate']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterContracts', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterContractEdit', path: '/utilities/meters/:id/contracts/:cid/edit', module: 'utilities', screenFactory: (c, s) => screenFactories['meterContractEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterContracts', params: <String>['id', 'cid'], redirectTo: null),
  RouteSpec(id: 'meterReadings', path: '/utilities/meters/:id/readings', module: 'utilities', screenFactory: (c, s) => screenFactories['meterReadings']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterDevices', path: '/utilities/meters/:id/devices', module: 'utilities', screenFactory: (c, s) => screenFactories['meterDevices']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'meterStats', path: '/utilities/meters/:id/stats', module: 'utilities', screenFactory: (c, s) => screenFactories['meterStats']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'meterDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerRoot', path: '/subscription-tracker', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerRoot']!(c, s), fullscreen: false, showInDrawer: true, primary: true, parent: null, params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerAll', path: '/subscription-tracker/all', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerAll']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerCreate', path: '/subscription-tracker/create', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerCreate']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerExpenses', path: '/subscription-tracker/expenses', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerExpenses']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerCalendar', path: '/subscription-tracker/calendar', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerCalendar']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerBudgets', path: '/subscription-tracker/budgets', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerBudgets']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerImport', path: '/subscription-tracker/import', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerImport']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerDetail', path: '/subscription-tracker/:id', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'subscriptionTrackerEdit', path: '/subscription-tracker/:id/edit', module: 'subscriptionTracker', screenFactory: (c, s) => screenFactories['subscriptionTrackerEdit']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerDetail', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'subscriptionsLegacy', path: '/subscriptions', module: 'subscriptionTracker', screenFactory: // ignore: dead_code
          (c, s) { throw UnimplementedError('Route subscriptionsLegacy'); }, fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: '/subscription-tracker'),
  RouteSpec(id: 'subscriptionsAllLegacy', path: '/subscriptions/all', module: 'subscriptionTracker', screenFactory: // ignore: dead_code
          (c, s) { throw UnimplementedError('Route subscriptionsAllLegacy'); }, fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: '/subscription-tracker/all'),
  RouteSpec(id: 'subscriptionsExpensesLegacy', path: '/subscriptions/expenses', module: 'subscriptionTracker', screenFactory: // ignore: dead_code
          (c, s) { throw UnimplementedError('Route subscriptionsExpensesLegacy'); }, fullscreen: false, showInDrawer: false, primary: false, parent: 'subscriptionTrackerRoot', params: [], redirectTo: '/subscription-tracker/expenses'),
];
