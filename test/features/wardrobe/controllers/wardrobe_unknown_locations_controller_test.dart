import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_unknown_locations_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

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

  test('shows the card-ready rows from one request, with no per-item '
      'location fan-out (WR5)', () async {
    when(() => repository.fetchUnknownLocations()).thenAnswer(
      (_) async => WardrobeUnknownLocationsResponse.fromJson(const {
        'items': [
          {
            'item_id': 'item-1',
            'profile_id': 'profile-1',
            'name': 'Navy blazer',
            'wardrobe_type': 'clothing',
          },
        ],
        'item_ids': ['item-1'],
        'profile_ids': ['profile-1'],
      }),
    );

    await controller.load();

    expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
    final row = controller.state.unplacedItems.single;
    expect(row.itemId, 'item-1');
    expect(row.name, 'Navy blazer');
    expect(row.wardrobeType, 'clothing');
    verifyNever(() => repository.fetchItemLocation(any()));
    verifyNever(() => repository.fetchItems());
  });

  test('an empty response is an empty, loaded queue', () async {
    when(
      () => repository.fetchUnknownLocations(),
    ).thenAnswer((_) async => const WardrobeUnknownLocationsResponse());

    await controller.load();

    expect(controller.state.status, WardrobeUnknownQueueStatus.loaded);
    expect(controller.state.unplacedItems, isEmpty);
  });

  test('fetchUnknownLocations failure sets failure state', () async {
    when(
      () => repository.fetchUnknownLocations(),
    ).thenThrow(Exception('network error'));

    await controller.load();

    expect(controller.state.status, WardrobeUnknownQueueStatus.failure);
    expect(controller.state.error, isNotNull);
  });
}
