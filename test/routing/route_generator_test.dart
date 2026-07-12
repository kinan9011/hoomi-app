import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

void main() {
  test('generator emits RouteRef + builder for declared route', () {
    expect(Routes.pantryFoodDetail.path, '/pantry/food/:id');
    expect(Routes.pantryFoodDetail_(id: 'abc'), '/pantry/food/abc');
  });

  test('routeManifest is non-empty after first scaffold', () {
    expect(routeManifest, isNotEmpty);
    expect(routeManifest.any((r) => r.id == 'pantryRoot'), isTrue);
  });

  // TODO(Task 12): re-enable after factories registered
  // test('every manifest entry has a registered screen factory', () {
  //   for (final spec in routeManifest) {
  //     expect(
  //       spec.screenFactory,
  //       isNotNull,
  //       reason: 'Route ${spec.id} has no factory',
  //     );
  //   }
  // });
}