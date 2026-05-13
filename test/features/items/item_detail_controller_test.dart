import 'dart:async';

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
      const ItemAttachmentUpdateRequest(
        type: 'photo',
        title: 'Updated',
      ),
    );
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = ItemDetailController(itemId: 'item-1', repository: repository);
  });

  test('load fetches item, path, and maintenance', () async {
    when(() => repository.fetchItem('item-1')).thenAnswer((_) async => detail);
    when(() => repository.fetchItemPath('item-1')).thenAnswer(
      (_) async => const [
        ItemPathEntry(
          type: ItemPathEntryType.location,
          id: 'loc-1',
          name: 'Garage',
        ),
      ],
    );
    when(() => repository.fetchItemMaintenance('item-1')).thenAnswer(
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
    expect(controller.state.maintenance.single.name, 'Replace bulb');
  });

  test('typed not found becomes notFound state', () async {
    when(
      () => repository.fetchItem('item-1'),
    ).thenThrow(const NotFoundException(message: 'missing'));

    await controller.load();

    expect(controller.state.status, ItemDetailStatus.notFound);
  });

  test('refresh preserve previous detail during failure', () async {
    when(() => repository.fetchItem('item-1')).thenAnswer((_) async => detail);
    when(() => repository.fetchItemPath('item-1')).thenAnswer(
      (_) async => const [],
    );
    when(() => repository.fetchItemMaintenance('item-1')).thenAnswer(
      (_) async => const [],
    );
    await controller.load();

    final completer = Completer<ItemDetail>();
    when(() => repository.fetchItem('item-1')).thenAnswer((_) => completer.future);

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
    when(() => repository.deleteItem('item-1')).thenAnswer((_) async {});

    await controller.deleteItem();

    expect(controller.state.deleteStatus, ItemDeleteStatus.success);
  });

  test('media mutation failure preserves saved item detail', () async {
    when(() => repository.fetchItem('item-1')).thenAnswer((_) async => detail);
    when(() => repository.fetchItemPath('item-1')).thenAnswer(
      (_) async => const [],
    );
    when(() => repository.fetchItemMaintenance('item-1')).thenAnswer(
      (_) async => const [],
    );
    when(
      () => repository.uploadAttachment('item-1', any()),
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
    expect(controller.state.mediaMutationStatus, ItemMediaMutationStatus.failure);
    expect(controller.state.mediaMutationError, isA<NetworkException>());
  });
}
