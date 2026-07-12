import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

import 'helpers.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(<String, String>{});
  });

  test('generator emits RouteRef + builder for declared route', () {
    expect(Routes.pantryFoodDetail.path, '/pantry/food/:id');
    expect(Routes.pantryFoodDetail_(id: 'abc'), '/pantry/food/abc');
  });

  test('routeManifest is non-empty after first scaffold', () {
    expect(routeManifest, isNotEmpty);
    expect(routeManifest.any((r) => r.id == 'pantryRoot'), isTrue);
  });

  test('manifest is consumable by shell factory', () {
    expect(routeManifest.where((r) => r.id == 'pantryRoot').first.path,
        equals('/pantry'));
  });

  testWidgets('screenFactories pantryRoot builds FoodDashboardScreen',
      (tester) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['pantryRoot'];
    expect(factory, isNotNull);
    final widget = factory!(ctx, MockGoRouterState());
    expect(widget, isA<FoodDashboardScreen>());
  });

  testWidgets('screenFactories pantryFoodDetail passes parsed id',
      (tester) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['pantryFoodDetail'];
    expect(factory, isNotNull);
    final state = MockGoRouterState();
    when(() => state.pathParameters).thenReturn({'id': 'abc-123'});
    final widget = factory!(ctx, state);
    expect(widget, isA<FoodItemDetailScreen>());
    expect((widget as FoodItemDetailScreen).itemId, 'abc-123');
  });

  // TODO(Task 12): re-enable after all factories registered
  // test('every manifest entry has a registered screen factory', () {
  //   for (final spec in routeManifest) {
  //     expect(
  //       screenFactories[spec.id],
  //       isNotNull,
  //       reason: 'Route ${spec.id} has no factory',
  //     );
  //   }
  // });

  test('shell factory builds one branch per primary route', () {
    final primaries = routeManifest.where((r) => r.primary).toList();
    expect(primaries.length, greaterThanOrEqualTo(4));
    // The dashboard, items, locations, more MUST remain primary.
    expect(
      primaries.map((r) => r.id),
      containsAll(['dashboard', 'items', 'locations', 'more']),
    );
    // Bottom-nav indices 0..3 must map to [dashboard, items, locations, more].
    final primaryIds = primaries.map((r) => r.id).toList();
    expect(
      primaryIds.take(4).toList(),
      ['dashboard', 'items', 'locations', 'more'],
    );
  });
}

Future<BuildContext> _pumpContext(WidgetTester tester) async {
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(builder: (c) {
          ctx = c;
          return const SizedBox.shrink();
        }),
      ),
    ),
  );
  return ctx;
}