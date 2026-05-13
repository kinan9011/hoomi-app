import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;

  setUpAll(() {
    registerFallbackValue(
      const ItemCreateRequest(
        name: '',
        locationId: '',
      ),
    );
    registerFallbackValue(
      const ItemUpdateRequest(
        name: '',
        locationId: '',
      ),
    );
    registerFallbackValue(
      const ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
      ),
    );
  });

  setUp(() {
    repository = _MockItemsRepository();
  });

  test('validation exposes field-level errors before save', () async {
    final controller = ItemFormController(
      args: const ItemFormArgs.create(),
      repository: repository,
    );
    await controller.load();

    await controller.save();

    expect(controller.state.validationErrors.name, isNotNull);
    expect(controller.state.validationErrors.locationId, isNotNull);
    expect(controller.state.validationErrors.quantity, isNotNull);
    expect(controller.state.validationErrors.value, isNotNull);
    verifyNever(() => repository.createItem(any()));
  });

  test('create calls createItem first and promotes first photo primary', () async {
    final controller = ItemFormController(
      args: const ItemFormArgs.create(),
      repository: repository,
    );
    await controller.load();
    controller.updateForm(
      name: 'Workshop Lamp',
      locationId: 'loc-1',
      quantityText: '2',
      valueText: '45.5',
      description: 'Bench light',
    );
    controller.setQueuedMedia(const [
      ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
      ),
      ItemMediaUploadDraft(
        name: 'manual.pdf',
        filePath: '/tmp/manual.pdf',
        type: 'attachment',
      ),
    ]);

    when(() => repository.createItem(any())).thenAnswer(
      (_) async => ItemSummary(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      ),
    );
    when(() => repository.updateItem('item-1', any())).thenAnswer(
      (_) async => ItemDetail(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      ),
    );
    when(
      () => repository.uploadAttachment('item-1', any()),
    ).thenAnswer(
      (_) async => ItemDetail(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      ),
    );

    await controller.save();

    verifyInOrder([
      () => repository.createItem(any()),
      () => repository.updateItem('item-1', any()),
    ]);
    final uploadCaptures = verify(
      () => repository.uploadAttachment('item-1', captureAny()),
    ).captured.cast<ItemMediaUploadDraft>();
    expect(uploadCaptures, hasLength(2));
    final photoDraft = uploadCaptures.first;
    final documentDraft = uploadCaptures.last;

    expect(photoDraft.primary, isTrue);
    expect(documentDraft.primary, isFalse);
    expect(controller.state.savedItemId, 'item-1');
    expect(controller.state.status, ItemFormStatus.success);
  });

  test('partial media failures keep saved item id available', () async {
    final controller = ItemFormController(
      args: const ItemFormArgs.create(),
      repository: repository,
    );
    await controller.load();
    controller.updateForm(
      name: 'Workshop Lamp',
      locationId: 'loc-1',
      quantityText: '2',
      valueText: '45.5',
    );
    controller.setQueuedMedia(const [
      ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
      ),
    ]);

    when(() => repository.createItem(any())).thenAnswer(
      (_) async => ItemSummary(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      ),
    );
    when(() => repository.updateItem('item-1', any())).thenAnswer(
      (_) async => ItemDetail(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      ),
    );
    when(
      () => repository.uploadAttachment('item-1', any()),
    ).thenThrow(const NetworkException(message: 'offline'));

    await controller.save();

    expect(controller.state.savedItemId, 'item-1');
    expect(controller.state.hasPartialMediaFailure, isTrue);
    expect(controller.state.failedMedia.single.name, 'photo.jpg');
    expect(controller.state.status, ItemFormStatus.success);
  });

  test('edit load populates fields and save failure preserves entered values', () async {
    final controller = ItemFormController(
      args: const ItemFormArgs.edit('item-1'),
      repository: repository,
    );
    when(() => repository.fetchItem('item-1')).thenAnswer(
      (_) async => ItemDetail(
        id: 'item-1',
        assetId: 'A-101',
        name: 'Workshop Lamp',
        quantity: 2,
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
        purchasePrice: 45.5,
      ),
    );
    when(
      () => repository.updateItem('item-1', any()),
    ).thenThrow(const NetworkException(message: 'offline'));

    await controller.load();
    controller.updateForm(name: 'Updated Lamp', valueText: '99');

    await controller.save();

    expect(controller.state.name, 'Updated Lamp');
    expect(controller.state.valueText, '99');
    expect(controller.state.status, ItemFormStatus.failure);
    expect(controller.state.error, isA<NetworkException>());
  });
}
