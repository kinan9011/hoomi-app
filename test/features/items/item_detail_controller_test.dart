import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late ItemDetailController controller;

  final detail = ItemDetail(
    id: 'item-1',
    assetId: 'A-101',
    name: 'Workshop Lamp',
    quantity: 2,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
  );

  setUpAll(() {
    registerFallbackValue(
      const ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
      ),
    );
    registerFallbackValue(
      const ItemAttachmentUpdateRequest(type: 'photo', title: 'Updated'),
    );
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = ItemDetailController(
      itemId: 'item-1',
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  test('load fetches item, path, and maintenance', () async {
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => detail);
    when(
      () => repository.fetchItemPath(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const [
        ItemPathEntry(
          type: ItemPathEntryType.location,
          id: 'loc-1',
          name: 'Garage',
        ),
      ],
    );
    when(
      () => repository.fetchItemMaintenance(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const [
        MaintenanceEntrySummary(
          id: 'maint-1',
          itemId: 'item-1',
          name: 'Replace bulb',
        ),
      ],
    );

    await controller.load();

    expect(controller.state.status, ItemDetailStatus.loaded);
    expect(controller.state.detail?.id, 'item-1');
    expect(controller.state.path.single.name, 'Garage');
  });

  test('typed not found becomes notFound state', () async {
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NotFoundException(message: 'missing'));

    await controller.load();

    expect(controller.state.status, ItemDetailStatus.notFound);
  });

  test('refresh preserve previous detail during failure', () async {
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => detail);
    when(
      () => repository.fetchItemPath(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const []);
    when(
      () => repository.fetchItemMaintenance(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const []);
    await controller.load();

    final completer = Completer<ItemDetail>();
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => completer.future);

    final refreshFuture = controller.refresh();
    await Future<void>.delayed(Duration.zero);
    expect(controller.state.isRefreshing, isTrue);
    expect(controller.state.detail?.id, 'item-1');

    completer.completeError(const NetworkException(message: 'offline'));
    await refreshFuture;

    expect(controller.state.detail?.id, 'item-1');
    expect(controller.state.status, ItemDetailStatus.loaded);
    expect(controller.state.error, isA<NetworkException>());
  });

  test('deleteItem updates success state', () async {
    when(
      () => repository.deleteItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await controller.deleteItem();

    expect(controller.state.deleteStatus, ItemDeleteStatus.success);
  });

  test('media mutation failure preserves saved item detail', () async {
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => detail);
    when(
      () => repository.fetchItemPath(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const []);
    when(
      () => repository.fetchItemMaintenance(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const []);
    when(
      () => repository.uploadAttachment(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));
    await controller.load();

    await controller.uploadPhoto(
      const ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
      ),
    );

    expect(controller.state.detail?.id, 'item-1');
    expect(
      controller.state.mediaMutationStatus,
      ItemMediaMutationStatus.failure,
    );
    expect(controller.state.mediaMutationError, isA<NetworkException>());
  });

  test('uploadAttachment delegates to repository and updates detail', () async {
    final updatedDetail = detail.copyWith(
      attachments: [
        ItemAttachment(
          id: 'att-1',
          createdAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
          updatedAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
          type: 'photo',
          path: '/api/v1/items/item-1/attachments/att-1',
          title: 'photo.jpg',
        ),
      ],
    );
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => detail);
    when(
      () => repository.fetchItemPath(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const <ItemPathEntry>[]);
    when(
      () => repository.uploadAttachment(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => updatedDetail);

    await controller.load();
    final draft = const ItemMediaUploadDraft(
      name: 'photo.jpg',
      filePath: '/tmp/photo.jpg',
      type: 'photo',
    );

    await controller.uploadAttachment(draft);

    verify(
      () => repository.uploadAttachment(
        'item-1',
        draft,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.detail?.attachments.single.id, 'att-1');
    expect(
      controller.state.mediaMutationStatus,
      ItemMediaMutationStatus.success,
    );
  });

  test('replaceAttachmentBytes uploads new and deletes old', () async {
    final newAttachment = ItemAttachment(
      id: 'att-2',
      createdAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
      type: 'photo',
      path: '/api/v1/items/item-1/attachments/att-2',
      title: 'photo.jpg',
    );
    final uploadedDetail = detail.copyWith(attachments: [newAttachment]);
    when(
      () => repository.fetchItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => uploadedDetail);
    when(
      () => repository.fetchItemPath(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const <ItemPathEntry>[]);
    when(
      () => repository.uploadAttachment(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => uploadedDetail);
    when(
      () => repository.deleteAttachment(
        'item-1',
        'att-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await controller.load();

    final ok = await controller.replaceAttachmentBytes(
      'att-1',
      type: 'photo',
      title: 'photo.jpg',
      bytes: const [0x01, 0x02, 0x03],
      filename: 'photo.jpg',
    );
    expect(ok, isTrue);
    verify(
      () => repository.uploadAttachment(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => repository.deleteAttachment(
        'item-1',
        'att-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.detail?.attachments.single.id, 'att-2');

    when(
      () => repository.uploadAttachment(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NetworkException(message: 'offline'));

    final failed = await controller.replaceAttachmentBytes(
      'att-1',
      type: 'photo',
      title: 'photo.jpg',
      bytes: const [0x09, 0x09],
      filename: 'photo.jpg',
    );
    expect(failed, isFalse);
    verifyNever(
      () => repository.deleteAttachment(
        'item-1',
        'att-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  test(
    'replaceAttachmentBytes forwards primary flag to upload draft',
    () async {
      final newAttachment = ItemAttachment(
        id: 'att-2',
        createdAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
        updatedAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
        type: 'photo',
        path: '/api/v1/items/item-1/attachments/att-2',
        title: 'photo.jpg',
      );
      final uploadedDetail = detail.copyWith(attachments: [newAttachment]);
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => uploadedDetail);
      when(
        () => repository.fetchItemPath(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <ItemPathEntry>[]);
      when(
        () => repository.uploadAttachment(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => uploadedDetail);
      when(
        () => repository.deleteAttachment(
          'item-1',
          'att-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await controller.load();

      final ok = await controller.replaceAttachmentBytes(
        'att-1',
        type: 'photo',
        title: 'photo.jpg',
        bytes: const [0x01, 0x02, 0x03],
        filename: 'photo.jpg',
        primary: true,
      );
      expect(ok, isTrue);

      final captured = verify(
        () => repository.uploadAttachment(
          'item-1',
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured.cast<ItemMediaUploadDraft>();
      expect(captured.last.primary, isTrue);
      expect(captured.last.bytes, equals(const [0x01, 0x02, 0x03]));
    },
  );
}
