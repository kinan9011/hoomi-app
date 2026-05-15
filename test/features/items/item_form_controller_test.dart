// ignore_for_file: avoid_dynamic_calls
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

  group('Phase 14 — attachment management', () {
    // These stubs use dynamic typing so the file compiles with skip annotations.
    // They will go green in Plan 02 when the methods are implemented.

    test(
      'ATT-01: addQueuedMedia appends draft to queuedMediaByCategory',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        final draft = const ItemMediaUploadDraft(
          name: 'photo.jpg',
          filePath: '/tmp/photo.jpg',
          type: 'photo',
        );
        c.addQueuedMedia('photo', draft);
        final byCategory =
            c.state;
        final photos = (byCategory.queuedMediaByCategory as Map)['photo']
            as List<dynamic>?;
        expect(
          photos,
          isNotNull,
        );
        expect(
          photos!.any((d) => (d as ItemMediaUploadDraft).name == 'photo.jpg'),
          isTrue,
        );
      },
      skip: 'ATT-01: not yet implemented',
    );

    test(
      'ATT-02: removeQueuedMedia removes by draftId, not index',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        c.addQueuedMedia('photo', const ItemMediaUploadDraft(
          name: 'photo_a.jpg', filePath: '/tmp/photo_a.jpg', type: 'photo',
        ));
        c.addQueuedMedia('photo', const ItemMediaUploadDraft(
          name: 'photo_b.jpg', filePath: '/tmp/photo_b.jpg', type: 'photo',
        ));
        final state = c.state;
        final photos =
            (state.queuedMediaByCategory as Map)['photo'] as List<dynamic>;
        final draftA = photos.firstWhere(
          (d) => (d as ItemMediaUploadDraft).name == 'photo_a.jpg',
        ) as ItemMediaUploadDraft;
        c.removeQueuedMedia('photo', draftA.draftId!);
        final remaining = (c.state
            .queuedMediaByCategory as Map)['photo'] as List<dynamic>? ?? [];
        expect(remaining, hasLength(1));
        expect((remaining.first as ItemMediaUploadDraft).name, 'photo_b.jpg');
      },
      skip: 'ATT-02: not yet implemented',
    );

    test(
      'ATT-03: reorderQueuedPhotos reorders only photo list; warranty list unchanged',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        for (final name in ['p1.jpg', 'p2.jpg', 'p3.jpg']) {
          c.addQueuedMedia('photo', ItemMediaUploadDraft(
            name: name, filePath: '/tmp/$name', type: 'photo',
          ));
        }
        c.addQueuedMedia('warranty', const ItemMediaUploadDraft(
          name: 'w1.pdf', filePath: '/tmp/w1.pdf', type: 'warranty',
        ));
        c.reorderQueuedPhotos(0, 2);
        final st = c.state;
        final photos =
            (st.queuedMediaByCategory as Map)['photo'] as List<dynamic>;
        expect((photos[0] as ItemMediaUploadDraft).name, 'p2.jpg');
        expect((photos[2] as ItemMediaUploadDraft).name, 'p1.jpg');
        final warranty =
            (st.queuedMediaByCategory as Map)['warranty'] as List<dynamic>;
        expect((warranty.single as ItemMediaUploadDraft).name, 'w1.pdf');
      },
      skip: 'ATT-03: not yet implemented',
    );

    test(
      'ATT-04: _uploadQueuedMedia uploads all categories; calls ocrReceipt after receipt upload',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        c.updateForm(
          name: 'Test Item',
          locationId: 'loc-1',
          quantityText: '1',
          valueText: '10',
        );
        c.addQueuedMedia(
          'receipt',
          const ItemMediaUploadDraft(
            name: 'receipt.pdf',
            filePath: '/tmp/receipt.pdf',
            type: 'receipt',
          ),
        );

        final receiptAtt = ItemAttachment(
          id: 'att-1',
          type: 'receipt',
          title: 'receipt.pdf',
          path: '/files/receipt.pdf',
          primary: false,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        );
        when(() => repository.createItem(any())).thenAnswer(
          (_) async => ItemSummary(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          ),
        );
        when(() => repository.updateItem('item-1', any())).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            attachments: [receiptAtt],
          ),
        );
        when(() => repository.uploadAttachment('item-1', any())).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            attachments: [receiptAtt],
          ),
        );
        when(() => repository.ocrReceipt('item-1', 'att-1')).thenAnswer(
          (_) async => const OcrReceiptResult(
            purchasePrice: '29.99',
            vendor: 'ACME',
          ),
        );

        await c.save();

        verify(() => repository.uploadAttachment('item-1', any())).called(1);
        verify(() => repository.ocrReceipt('item-1', 'att-1')).called(1);
      },
      skip: 'ATT-04: not yet implemented',
    );

    test(
      'ATT-05: ocrReceipt auto-fills empty fields only; non-empty fields not overwritten',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        c.updateForm(
          name: 'Test Item',
          locationId: 'loc-1',
          quantityText: '1',
          valueText: '99',
          purchaseFrom: 'Existing Vendor',
        );
        c.addQueuedMedia(
          'receipt',
          const ItemMediaUploadDraft(
            name: 'receipt.pdf',
            filePath: '/tmp/receipt.pdf',
            type: 'receipt',
          ),
        );

        final receiptAtt = ItemAttachment(
          id: 'att-1',
          type: 'receipt',
          title: 'receipt.pdf',
          path: '/files/receipt.pdf',
          primary: false,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        );
        when(() => repository.createItem(any())).thenAnswer(
          (_) async => ItemSummary(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          ),
        );
        when(() => repository.updateItem('item-1', any())).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          ),
        );
        when(() => repository.uploadAttachment('item-1', any())).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            attachments: [receiptAtt],
          ),
        );
        when(() => repository.ocrReceipt('item-1', any())).thenAnswer(
          (_) async => const OcrReceiptResult(
            purchasePrice: '29.99',
            vendor: 'OCR Vendor',
          ),
        );

        await c.save();

        // purchasePrice was empty → filled from OCR (maps to valueText)
        expect(c.state.valueText, '29.99');
        // vendor was pre-filled → must NOT be overwritten (maps to purchaseFrom)
        expect(
          (c.state).vendor as String?,
          'Existing Vendor',
        );
      },
      skip: 'ATT-05: not yet implemented',
    );

    test(
      'ATT-06: undoOcrFill restores pre-OCR snapshots and sets ocrFillApplied=false',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.create(),
          repository: repository,
        ) as dynamic;
        await c.load();
        c.undoOcrFill();
        final st = c.state;
        expect(st.ocrFillApplied as bool, isFalse);
        expect(c.state.valueText, isEmpty);
        expect(st.vendor as String?, isEmpty);
        expect(st.purchaseDate as DateTime?, isNull);
      },
      skip: 'ATT-06: not yet implemented',
    );

    test(
      'ATT-07: deleteSavedAttachment calls repository delete and removes attachment from state',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.edit('item-1'),
          repository: repository,
        ) as dynamic;
        when(() => repository.fetchItem('item-1')).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            attachments: [
              ItemAttachment(
                id: 'att-1',
                type: 'photo',
                title: 'photo.jpg',
                path: '/files/photo.jpg',
                primary: false,
                createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
                updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
              ),
            ],
          ),
        );
        when(() => repository.deleteAttachment('item-1', 'att-1'))
            .thenAnswer((_) async {});
        await c.load();
        await c.deleteSavedAttachment('att-1');
        verify(() => repository.deleteAttachment('item-1', 'att-1')).called(1);
        final st = c.state;
        final saved = st.savedAttachments as List<dynamic>;
        expect(saved.any((a) => (a as ItemAttachment).id == 'att-1'), isFalse);
      },
      skip: 'ATT-07: not yet implemented',
    );

    test(
      'ATT-08: _stateFromDetail populates savedAttachments from ItemDetail.attachments',
      () async {
        dynamic c = ItemFormController(
          args: const ItemFormArgs.edit('item-1'),
          repository: repository,
        ) as dynamic;
        when(() => repository.fetchItem('item-1')).thenAnswer(
          (_) async => ItemDetail(
            id: 'item-1',
            assetId: 'A-101',
            name: 'Test Item',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            attachments: [
              ItemAttachment(
                id: 'att-1',
                type: 'photo',
                title: 'photo.jpg',
                path: '/files/photo.jpg',
                primary: true,
                createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
                updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
              ),
              ItemAttachment(
                id: 'att-2',
                type: 'receipt',
                title: 'receipt.pdf',
                path: '/files/receipt.pdf',
                primary: false,
                createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
                updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
              ),
            ],
          ),
        );
        await c.load();
        final st = c.state;
        final saved = st.savedAttachments as List<dynamic>;
        expect(saved, hasLength(2));
        expect((saved.first as ItemAttachment).id, 'att-1');
        expect((saved.last as ItemAttachment).id, 'att-2');
      },
      skip: 'ATT-08: not yet implemented',
    );
  });
}
