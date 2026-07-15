// Regression test: no static route may collide with a sibling `:id` dynamic
// route such that go_router resolves to the dynamic. Bug class: route X
// declared at `/pantry/food/foo` with `parent: pantryRoot` (or null) while
// `pantryFoodDetail` (`/pantry/food/:id`, `parent: pantryFood`) exists —
// go_router walks into `pantryFood` and matches `:id=foo`, sending the user
// to FoodItemDetailScreen(itemId='foo') → bad food detail fetch.
//
// Reproduces the live 2026-07-15 incident:
//   GET /api/v1/food/items/categories → 400 invalid route key: id
// caused by /pantry/food/categories resolving to pantryFoodDetail.

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';

void main() {
  test(
    'static food sub-routes do not collide with pantryFoodDetail',
    () {
      final router = GoRouter(
        initialLocation: '/dashboard',
        routes: [
          buildShell(() => false, routeManifest),
          ...standaloneTopLevelRoutes,
          scanRoute,
          foodBarcodeRoute,
          appearanceRoute,
          adminShellRoute,
          sharedViewRoute,
        ],
      );
      addTearDown(router.dispose);

      // Each entry: (url, expected matched route pattern).
      // Must NOT resolve to `/pantry/food/:id` for any of these.
      const cases = [
        ('/pantry/food/categories', '/pantry/food/categories'),
        ('/pantry/food/by-location', '/pantry/food/by-location'),
        ('/pantry/food/audit', '/pantry/food/audit'),
        ('/pantry/food/new', '/pantry/food/new'),
        ('/scan/food', '/scan/food'),
      ];

      for (final (loc, expected) in cases) {
        final m = router.configuration.findMatch(Uri.parse(loc));
        expect(
          m.fullPath,
          expected,
          reason:
              'go_router resolved $loc to ${m.fullPath} — static route '
              'shadowed by /pantry/food/:id dynamic. Symptom: '
              'FoodItemDetailScreen instantiated with itemId=<segment>, '
              'triggering GET /api/v1/food/items/<segment>.',
        );
      }

      // Sanity: the dynamic route still works for real ids.
      final dyn = router.configuration.findMatch(Uri.parse('/pantry/food/abc-123'));
      expect(dyn.fullPath, '/pantry/food/:id');
    },
  );
}