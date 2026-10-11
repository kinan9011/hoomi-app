// Deep-link resolution for the Wardrobe route tree added in Phase 2.
// Mirrors pantry_subroute_collision_test.dart's approach: build the real
// go_router configuration and assert each URL resolves to the expected
// static route rather than being swallowed by a sibling `:id` dynamic route
// (e.g. `/wardrobe/items/new` must not resolve to `/wardrobe/items/:id`).

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';

void main() {
  test('wardrobe static sub-routes do not collide with dynamic :id routes', () {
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

    // Each entry: (url, expected matched route pattern). Static routes must
    // resolve to themselves, never to a sibling dynamic `:id` route.
    const cases = [
      ('/wardrobe', '/wardrobe'),
      ('/wardrobe/items/new', '/wardrobe/items/new'),
      ('/wardrobe/today', '/wardrobe/today'),
      ('/wardrobe/looks', '/wardrobe/looks'),
      ('/wardrobe/calendar', '/wardrobe/calendar'),
      ('/wardrobe/lending', '/wardrobe/lending'),
      ('/wardrobe/reports', '/wardrobe/reports'),
    ];

    for (final (loc, expected) in cases) {
      final m = router.configuration.findMatch(Uri.parse(loc));
      expect(
        m.fullPath,
        expected,
        reason: 'go_router resolved $loc to ${m.fullPath}',
      );
    }

    // Dynamic item/look routes still resolve with the id captured.
    final itemDetail = router.configuration.findMatch(
      Uri.parse('/wardrobe/items/abc-123'),
    );
    expect(itemDetail.fullPath, '/wardrobe/items/:id');

    final itemEdit = router.configuration.findMatch(
      Uri.parse('/wardrobe/items/abc-123/edit'),
    );
    expect(itemEdit.fullPath, '/wardrobe/items/:id/edit');

    final lookDetail = router.configuration.findMatch(
      Uri.parse('/wardrobe/looks/def-456'),
    );
    expect(lookDetail.fullPath, '/wardrobe/looks/:id');

    final lookEdit = router.configuration.findMatch(
      Uri.parse('/wardrobe/looks/def-456/edit'),
    );
    expect(lookEdit.fullPath, '/wardrobe/looks/:id/edit');
  });
}
