import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_unknown_locations_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

const _shoes = WardrobeItem(
  id: 'item-2',
  groupId: 'g',
  name: 'Running shoes',
  attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
);

void main() {
  late _MockWardrobeItemsRepository repository;
  late WardrobeUnknownLocationsController controller;

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    controller = WardrobeUnknownLocationsController(repository);
  });

  tearDown(() => controller.dispose());

  test('initial state is initial with an empty queue', () {
    expect(controller.state.status, WardrobeUnknownQueueStatus.initial);
    expect(controller.state.unplacedItems, isEmpty);
  });

  test('no unknown profile ids resolves to an empty, loaded queue without '
      'hydrating any item location', () async {
    when(
      () => repository.fetchUnknownLocations(),
    ).thenAnswer((_) async => const WardrobeUnknownLocationsResponse());

    await controller.load([_blazer, _shoes]);

    expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
    expect(controller.state.unplacedItems, isEmpty);
    verifyNever(() => repository.fetchItemLocation(any()));
  });

  test(
    'resolves unknown profile ids against already-fetched items via '
    'per-item location hydration (bounded by item count, not search hits)',
    () async {
      when(() => repository.fetchUnknownLocations()).thenAnswer(
        (_) async =>
            const WardrobeUnknownLocationsResponse(profileIds: ['profile-1']),
      );
      when(() => repository.fetchItemLocation('item-1')).thenAnswer(
        (_) async => const WardrobeLocationCurrent(
          wardrobeProfileId: 'profile-1',
          placed: false,
        ),
      );
      when(() => repository.fetchItemLocation('item-2')).thenAnswer(
        (_) async =>
            const WardrobeLocationCurrent(wardrobeProfileId: 'profile-2'),
      );

      await controller.load([_blazer, _shoes]);

      expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
      expect(controller.state.unplacedItems, [_blazer]);
      verify(() => repository.fetchItemLocation('item-1')).called(1);
      verify(() => repository.fetchItemLocation('item-2')).called(1);
    },
  );

  test('a single item failing location hydration is excluded from the queue '
      'rather than failing the whole load', () async {
    when(() => repository.fetchUnknownLocations()).thenAnswer(
      (_) async =>
          const WardrobeUnknownLocationsResponse(profileIds: ['profile-1']),
    );
    when(
      () => repository.fetchItemLocation('item-1'),
    ).thenThrow(Exception('boom'));
    when(() => repository.fetchItemLocation('item-2')).thenAnswer(
      (_) async =>
          const WardrobeLocationCurrent(wardrobeProfileId: 'profile-2'),
    );

    await controller.load([_blazer, _shoes]);

    expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
    expect(controller.state.unplacedItems, isEmpty);
  });

  test('an empty item list skips hydration and loads an empty queue', () async {
    when(() => repository.fetchUnknownLocations()).thenAnswer(
      (_) async =>
          const WardrobeUnknownLocationsResponse(profileIds: ['profile-1']),
    );

    await controller.load(const []);

    expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
    expect(controller.state.unplacedItems, isEmpty);
    verifyNever(() => repository.fetchItemLocation(any()));
  });

  test('fetchUnknownLocations failure sets failure state', () async {
    when(
      () => repository.fetchUnknownLocations(),
    ).thenThrow(Exception('network error'));

    await controller.load([_blazer]);

    expect(controller.state.status, WardrobeUnknownQueueStatus.failure);
    expect(controller.state.error, isNotNull);
  });
}
