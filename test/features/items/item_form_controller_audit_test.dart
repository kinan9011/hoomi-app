import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

final _t = DateTime.parse('2026-05-01T08:30:00.000Z');

ItemSummary _summary(String id, {String assetId = '000-101'}) => ItemSummary(
  id: id,
  assetId: assetId,
  name: 'Lamp',
  quantity: 1,
  createdAt: _t,
  updatedAt: _t,
);

ItemDetail _detail(
  String id, {
  List<ItemAttachment> attachments = const [],
  String? barcode,
}) => ItemDetail(
  id: id,
  assetId: '000-101',
  name: 'Lamp',
  quantity: 2,
  createdAt: _t,
  updatedAt: _t,
  location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
  attachments: attachments,
  barcode: barcode,
);

void main() {
  late _MockItemsRepository repository;
  late List<ItemUpdateRequest> puts;

  setUpAll(() {
    registerFallbackValue(const ItemCreateRequest(name: '', locationId: ''));
    registerFallbackValue(const ItemUpdateRequest(name: '', locationId: ''));
    registerFallbackValue(
      const ItemMediaUploadDraft(name: 'a.jpg', filePath: '/tmp/a.jpg'),
    );
  });

  setUp(() {
    repository = _MockItemsRepository();
    puts = [];
    when(
      () =>
          repository.createItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _summary('item-1'));
    when(
      () => repository.updateItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      puts.add(invocation.positionalArguments[1] as ItemUpdateRequest);
      return _detail('item-1');
    });
  });

  Future<ItemFormController> createForm() async {
    final controller = ItemFormController(
      args: const ItemFormArgs.create(),
      repository: repository,
      cancelToken: CancelToken(),
    );
    await controller.load();
    controller.updateForm(name: 'Lamp', locationId: 'loc-1');
    return controller;
  }

  ItemUpdateRequest lastPut() => puts.last;

  group('number parsing', () {
    test('create defaults quantity to 1', () async {
      final controller = await createForm();
      expect(controller.state.quantityText, '1');
    });

    test('German decimal comma is parsed as a decimal', () async {
      final controller = await createForm();
      controller.updateForm(valueText: '12,50', soldPriceText: '1.234,5');
      await controller.save(locale: 'de');

      expect(controller.state.status, ItemFormStatus.success);
      expect(lastPut().purchasePrice, 12.5);
      expect(lastPut().soldPrice, 1234.5);
    });

    test('Arabic-Indic digits and separator are parsed', () async {
      final controller = await createForm();
      controller.updateForm(quantityText: '٣', valueText: '١٢٫٥');
      await controller.save(locale: 'ar');

      expect(controller.state.status, ItemFormStatus.success);
      expect(lastPut().quantity, 3);
      expect(lastPut().purchasePrice, 12.5);
    });

    test('purchase price is optional; garbage is an inline error', () async {
      final controller = await createForm();
      controller.updateForm(valueText: '');
      await controller.save();
      expect(controller.state.status, ItemFormStatus.success);
      expect(lastPut().purchasePrice, isNull);

      final second = await createForm();
      second.updateForm(valueText: '12abc', quantityText: '1.5');
      await second.save();
      expect(
        second.state.validationErrors.value,
        ItemFormValidationError.invalidNumber,
      );
      expect(
        second.state.validationErrors.quantity,
        ItemFormValidationError.invalidWholeNumber,
      );
      expect(second.state.validationErrors.first, ItemFormField.quantity);
    });

    test('invalid insurance value / sold price no longer saved as 0', () async {
      final controller = await createForm();
      controller.updateForm(insuranceValueText: 'x', soldPriceText: '-3');
      await controller.save();

      expect(
        controller.state.validationErrors[ItemFormField.insuranceValue],
        ItemFormValidationError.invalidNumber,
      );
      expect(
        controller.state.validationErrors[ItemFormField.soldPrice],
        ItemFormValidationError.invalidNumber,
      );
      verifyNever(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('editing a field clears only its error', () async {
      final controller = await createForm();
      controller.updateForm(name: '', valueText: 'x');
      await controller.save();
      controller.updateForm(valueText: '3');
      expect(controller.state.validationErrors.value, isNull);
      expect(controller.state.validationErrors.name, isNotNull);
    });
  });

  group('dates', () {
    test('warranty expiry before purchase date is rejected', () async {
      final controller = await createForm();
      controller.updateForm(
        purchaseTime: DateTime(2026, 5, 10),
        setPurchaseTime: true,
        warrantyExpires: DateTime(2026, 5, 9),
        setWarrantyExpires: true,
      );
      await controller.save();
      expect(
        controller.state.validationErrors[ItemFormField.warrantyExpires],
        ItemFormValidationError.dateBeforePurchase,
      );

      // Lifetime warranty hides the expiry: no error, and it is not sent.
      controller.updateForm(lifetimeWarranty: true);
      await controller.save();
      expect(controller.state.status, ItemFormStatus.success);
      expect(lastPut().warrantyExpires, isNull);
      expect(lastPut().lifetimeWarranty, isTrue);
    });

    test('same-day warranty expiry is allowed', () async {
      final controller = await createForm();
      controller.updateForm(
        purchaseTime: DateTime(2026, 5, 10, 18),
        setPurchaseTime: true,
        warrantyExpires: DateTime(2026, 5, 10),
        setWarrantyExpires: true,
      );
      await controller.save();
      expect(controller.state.status, ItemFormStatus.success);
    });

    test('insurance end before start and sold before purchase', () async {
      final controller = await createForm();
      controller.updateForm(
        insuranceStartDate: DateTime(2026, 1, 2),
        setInsuranceStartDate: true,
        insuranceEndDate: DateTime(2026, 1, 1),
        setInsuranceEndDate: true,
        purchaseTime: DateTime(2026, 1, 2),
        setPurchaseTime: true,
        soldDate: DateTime(2025, 12, 31),
        setSoldDate: true,
      );
      await controller.save();
      final errors = controller.state.validationErrors;
      expect(
        errors[ItemFormField.insuranceEndDate],
        ItemFormValidationError.dateBeforeStart,
      );
      expect(
        errors[ItemFormField.soldDate],
        ItemFormValidationError.dateBeforePurchase,
      );
    });
  });

  group('save flow', () {
    test('double submit creates the item only once', () async {
      final gate = Completer<ItemSummary>();
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => gate.future);
      final controller = await createForm();

      final first = controller.save();
      final second = controller.save();
      gate.complete(_summary('item-1'));
      await Future.wait([first, second]);

      verify(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('retry after a failed PUT updates instead of re-creating', () async {
      var puts = 0;
      when(
        () => repository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        if (puts++ == 0) throw const ServerException(message: 'boom');
        return _detail('item-1');
      });
      final controller = await createForm();

      await controller.save();
      expect(controller.state.status, ItemFormStatus.failure);
      await controller.save();

      expect(controller.state.status, ItemFormStatus.success);
      expect(controller.state.savedItemId, 'item-1');
      verify(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('duplicate 409 on create exposes matches; save anyway skips the '
        'check', () async {
      var calls = 0;
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        if (calls++ == 0) {
          throw const ConflictException(
            message: 'dup',
            details: {
              'matches': [
                {'id': 'item-9', 'name': 'Lamp shade'},
                {
                  'id': '00000000-0000-0000-0000-000000000000',
                  'name': 'Item with serial number X already exists',
                },
              ],
            },
          );
        }
        return _summary('item-1');
      });
      final controller = await createForm();

      await controller.save();
      final matches = controller.state.duplicateMatches!;
      expect(matches.map((m) => m.name), contains('Lamp shade'));
      expect(matches.first.isItem, isTrue);
      expect(matches.last.isItem, isFalse);

      await controller.save(skipDuplicateCheck: true);
      final requests = verify(
        () => repository.createItem(
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured.cast<ItemCreateRequest>();
      expect(requests.last.skipDuplicateCheck, isTrue);
      expect(controller.state.status, ItemFormStatus.success);
      expect(controller.state.duplicateMatches, isNull);
      // The follow-up PUT keeps the POST's name, so the server skips its
      // check by itself (IT8); no opt-out is sent.
      expect(lastPut().skipDuplicateCheck, isFalse);
    });

    test('typed asset id wins; empty auto asset id is not sent', () async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _summary('item-1', assetId: ''));
      final controller = await createForm();
      await controller.save();
      expect(lastPut().assetId, isNull);

      final typed = await createForm();
      typed.updateForm(assetId: '٠٠٠-٠٤٢');
      await typed.save();
      expect(lastPut().assetId, '000-042');

      final bad = await createForm();
      bad.updateForm(assetId: 'SN-1');
      await bad.save();
      expect(
        bad.state.validationErrors[ItemFormField.assetId],
        ItemFormValidationError.invalidAssetId,
      );
    });

    test('create queued offline counts as saved, not an error', () async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const QueuedOfflineException());
      final controller = await createForm();

      await controller.save();

      expect(controller.state.status, ItemFormStatus.success);
      expect(controller.state.offlineCreateQueued, isTrue);
      expect(puts, isEmpty);
    });

    test('offline placeholder id skips uploads and the PUT', () async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _summary('client-abc123'));
      final controller = await createForm();
      controller.addQueuedMedia(
        'photo',
        const ItemMediaUploadDraft(name: 'a.jpg', filePath: '/tmp/a.jpg'),
      );

      await controller.save();

      expect(controller.state.status, ItemFormStatus.success);
      expect(controller.state.offlineCreateQueued, isTrue);
      expect(controller.state.error, isA<QueuedOfflineException>());
      verifyNever(
        () => repository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      verifyNever(
        () => repository.uploadAttachment(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test(
      'uploaded drafts leave the queue; retry re-sends only failures',
      () async {
        final uploaded = <String>[];
        when(
          () => repository.uploadAttachment(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          final draft =
              invocation.positionalArguments[1] as ItemMediaUploadDraft;
          uploaded.add(draft.name);
          if (draft.name == 'bad.jpg' && uploaded.length < 3) {
            throw const NetworkException(message: 'offline');
          }
          return _detail('item-1');
        });
        final controller = await createForm();
        controller
          ..addQueuedMedia(
            'photo',
            const ItemMediaUploadDraft(
              name: 'ok.jpg',
              filePath: '/tmp/ok.jpg',
              type: 'photo',
              draftId: 'd1',
            ),
          )
          ..addQueuedMedia(
            'photo',
            const ItemMediaUploadDraft(
              name: 'bad.jpg',
              filePath: '/tmp/bad.jpg',
              type: 'photo',
              draftId: 'd2',
            ),
          );

        await controller.save();
        expect(controller.state.hasPartialMediaFailure, isTrue);
        expect(controller.state.queuedMediaDerived.map((d) => d.name), [
          'bad.jpg',
        ]);

        await controller.save();
        expect(uploaded, ['ok.jpg', 'bad.jpg', 'bad.jpg']);
        expect(controller.state.queuedMediaDerived, isEmpty);
        verify(
          () => repository.createItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });

  group('edit', () {
    Future<ItemFormController> editForm({
      List<ItemAttachment> attachments = const [],
      String? barcode,
    }) async {
      when(
        () => repository.fetchItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            _detail('item-1', attachments: attachments, barcode: barcode),
      );
      final controller = ItemFormController(
        args: const ItemFormArgs.edit('item-1'),
        repository: repository,
        cancelToken: CancelToken(),
      );
      await controller.load();
      return controller;
    }

    test(
      'clearing the barcode is sent as "" so it is actually cleared',
      () async {
        final controller = await editForm(barcode: '4006381333931');
        controller.updateForm(barcode: '');
        await controller.save();
        expect(lastPut().barcode, '');
        // An edit only opts out after the user confirmed a 409 (IT8).
        expect(lastPut().skipDuplicateCheck, isFalse);
      },
    );

    test('hasUnsavedChanges tracks edits and resets after save', () async {
      final controller = await editForm();
      expect(controller.hasUnsavedChanges, isFalse);
      controller.updateForm(notes: 'scratched');
      expect(controller.hasUnsavedChanges, isTrue);
      await controller.save();
      expect(controller.hasUnsavedChanges, isFalse);
    });

    test('a new photo does not steal the existing cover photo', () async {
      final cover = ItemAttachment(
        id: 'att-1',
        createdAt: _t,
        updatedAt: _t,
        type: 'photo',
        primary: true,
        path: '/a',
        title: 'cover.jpg',
      );
      when(
        () => repository.uploadAttachment(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _detail('item-1', attachments: [cover]));
      final controller = await editForm(attachments: [cover]);
      controller.addQueuedMedia(
        'photo',
        const ItemMediaUploadDraft(
          name: 'new.jpg',
          filePath: '/tmp/new.jpg',
          type: 'photo',
        ),
      );

      await controller.save();

      final draft =
          verify(
                () => repository.uploadAttachment(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as ItemMediaUploadDraft;
      expect(draft.primary, isFalse);
    });
  });
}
