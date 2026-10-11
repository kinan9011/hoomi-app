import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

const _item = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
    registerFallbackValue(const WardrobeMoveRequest(pseudoLocation: 'none'));
    registerFallbackValue(const WardrobePhotoPatchRequest());
    registerFallbackValue(
      const WardrobeStatusChangeRequest(newStatus: 'in_use'),
    );
    registerFallbackValue(const WardrobeWearRequest());
    registerFallbackValue(FormData());
  });

  late _MockWardrobeItemsRepository repository;
  late CancelToken cancelToken;
  late WardrobeItemDetailController controller;

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    cancelToken = CancelToken();
    controller = WardrobeItemDetailController(
      itemId: 'item-1',
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  group('load', () {
    test('loads the item; secondary sections tolerate missing stubs', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item);

      await controller.load();

      expect(controller.state.status, WardrobeItemDetailStatus.loaded);
      expect(controller.state.item, _item);
    });

    test('a NotFoundException maps to status=notFound', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NotFoundException(message: 'not found'));

      await controller.load();

      expect(controller.state.status, WardrobeItemDetailStatus.notFound);
    });

    test('a ForbiddenException maps to status=forbidden', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ForbiddenException(message: 'forbidden'));

      await controller.load();

      expect(controller.state.status, WardrobeItemDetailStatus.forbidden);
    });

    test('a soft-deleted item\'s 500 (items.md blocker) is a plain failure, '
        'never special-cased as deleted/not-found', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'Unknown Error'));

      await controller.load();

      expect(controller.state.status, WardrobeItemDetailStatus.failure);
      expect(controller.state.status, isNot(WardrobeItemDetailStatus.notFound));
    });
  });

  group('update', () {
    test('updateItem replaces the loaded item and reports success', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item);
      await controller.load();

      const renamed = WardrobeItem(
        id: 'item-1',
        groupId: 'g',
        name: 'Renamed blazer',
        attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
      );
      when(
        () => repository.updateItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => renamed);

      final ok = await controller.updateItem(
        const WardrobeItemWriteRequest(
          name: 'Renamed blazer',
          wardrobeType: 'clothing',
        ),
      );

      expect(ok, isTrue);
      expect(controller.state.item, renamed);
      expect(controller.state.updateStatus, WardrobeMutationStatus.success);
    });

    test('updateItem surfaces parsed field errors from the repository '
        'without re-parsing them itself', () async {
      when(
        () => repository.updateItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ValidationException(
          message: '[...]',
          fieldErrors: {
            'name': ['item name is required'],
          },
        ),
      );

      final ok = await controller.updateItem(
        const WardrobeItemWriteRequest(name: '', wardrobeType: 'clothing'),
      );

      expect(ok, isFalse);
      expect(controller.state.updateFieldErrors['name'], [
        'item name is required',
      ]);
    });
  });

  group('delete', () {
    test('deleteItem clears the loaded item on success', () async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _item);
      await controller.load();

      when(
        () => repository.deleteItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final ok = await controller.deleteItem();

      expect(ok, isTrue);
      expect(controller.state.item, isNull);
      expect(controller.state.deleteStatus, WardrobeMutationStatus.success);
    });
  });

  group('move', () {
    test('move updates the location on success', () async {
      const location = WardrobeLocationCurrent(
        wardrobeProfileId: 'p1',
        pseudoLocation: 'laundry_basket',
      );
      when(
        () => repository.moveItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => location);

      final ok = await controller.move(
        const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
      );

      expect(ok, isTrue);
      expect(controller.state.location, location);
      expect(controller.state.moveStatus, WardrobeMutationStatus.success);
    });
  });

  group('photos', () {
    test('uploadPhoto appends the returned photo', () async {
      const photo = WardrobePhoto(
        id: 'photo-1',
        attachmentId: 'attach-1',
        photoType: 'front',
      );
      when(
        () => repository.uploadPhoto(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => photo);

      final ok = await controller.uploadPhoto(FormData());

      expect(ok, isTrue);
      expect(controller.state.photos, [photo]);
      expect(controller.state.photoStatus, WardrobeMutationStatus.success);
    });

    test('deletePhoto removes it from state', () async {
      const photo = WardrobePhoto(
        id: 'photo-1',
        attachmentId: 'attach-1',
        photoType: 'front',
      );
      when(
        () => repository.uploadPhoto(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => photo);
      await controller.uploadPhoto(FormData());

      when(
        () => repository.deletePhoto(
          'item-1',
          'photo-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final ok = await controller.deletePhoto('photo-1');

      expect(ok, isTrue);
      expect(controller.state.photos, isEmpty);
    });
  });

  group('status', () {
    test('changeStatus stores the refreshed timeline', () async {
      const timeline = WardrobeTimeline(currentStatus: 'in_use');
      when(
        () => repository.changeStatus(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeStatusChangeResponse(
          event: WardrobeStatusEvent(
            id: 'e1',
            groupId: 'g',
            itemId: 'item-1',
            wardrobeProfileId: 'p1',
            status: 'in_use',
            source: 'manual',
            transitionedAt: DateTime(2026, 1, 1),
          ),
          timeline: timeline,
        ),
      );

      final ok = await controller.changeStatus('in_use');

      expect(ok, isTrue);
      expect(controller.state.timeline, timeline);
      expect(
        controller.state.statusChangeStatus,
        WardrobeMutationStatus.success,
      );
    });
  });

  group('wear', () {
    test('logWear stores the result and refreshes today count', () async {
      when(
        () => repository.logWear(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeLogWearResult.fromJson({'idempotent': true}),
      );
      when(
        () => repository.fetchTodayCount(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeTodayCountResponse(count: 3));

      final ok = await controller.logWear(const WardrobeWearRequest());

      expect(ok, isTrue);
      expect(controller.state.lastWearResult?.idempotent, isTrue);
      expect(controller.state.todayWornCount, 3);
      expect(controller.state.wearStatus, WardrobeMutationStatus.success);
    });
  });
}
