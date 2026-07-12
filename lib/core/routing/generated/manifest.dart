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
  RouteSpec(id: 'foodBarcodeScan', path: '/pantry/food/barcode-scan', module: 'pantry', screenFactory: (c, s) => screenFactories['foodBarcodeScan']!(c, s), fullscreen: true, showInDrawer: false, primary: false, parent: 'pantryFood', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySupplies', path: '/pantry/supplies', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySupplies']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryRoot', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesNew', path: '/pantry/supplies/new', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesNew']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesCategories', path: '/pantry/supplies/categories', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesCategories']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: [], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesDetail', path: '/pantry/supplies/:id', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySupplies', params: <String>['id'], redirectTo: null),
  RouteSpec(id: 'pantrySuppliesBatches', path: '/pantry/supplies/:id/batches', module: 'pantry', screenFactory: (c, s) => screenFactories['pantrySuppliesBatches']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantrySuppliesDetail', params: <String>['id'], redirectTo: null),
];
