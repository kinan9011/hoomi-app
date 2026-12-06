import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/room_identity.dart';

void main() {
  const shelf = LocationTreeNode(id: 'shelf', name: 'Shelf');
  const wall = LocationTreeNode(
    id: 'wall',
    name: 'Tool wall',
    children: [shelf],
  );
  const garage = LocationTreeNode(
    id: 'garage',
    name: 'Garage',
    children: [wall],
  );
  const state = TaxonomyState.initial();
  final taxonomy = state.copyWith(
    locationTree: const [garage],
    parentOfId: const {'wall': 'garage', 'shelf': 'wall'},
  );

  test('roomHue is stable and from the design palette', () {
    expect(roomHue('garage'), roomHue('garage'));
    expect(kRoomHues, contains(roomHue('garage')));
    final hues = {for (var i = 0; i < 40; i++) roomHue('room-$i')};
    expect(hues.length, greaterThan(4));
  });

  test('roomFor resolves deep locations to their top-level room', () {
    final ref = roomFor(taxonomy, 'shelf')!;
    expect(ref.room.id, 'garage');
    expect(ref.label, 'Garage · Shelf');
    expect(roomFor(taxonomy, 'garage')!.label, 'Garage');
    expect(roomFor(taxonomy, 'unknown'), isNull);
    expect(roomFor(taxonomy, null), isNull);
  });

  test('roomFor survives a parent cycle', () {
    final cyclic = state.copyWith(
      locationTree: const [garage],
      parentOfId: const {'a': 'b', 'b': 'a'},
    );
    expect(roomFor(cyclic, 'a'), isNull);
  });
}
