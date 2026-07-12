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
  static const pantryFoodDetail = RouteRef('/pantry/food/:id', <String>['id']);
  static String pantryFoodDetail_({required String id}) => '/pantry/food/$id';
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
  RouteSpec(id: 'pantryFoodDetail', path: '/pantry/food/:id', module: 'pantry', screenFactory: (c, s) => screenFactories['pantryFoodDetail']!(c, s), fullscreen: false, showInDrawer: false, primary: false, parent: 'pantryRoot', params: <String>['id'], redirectTo: null),
];
