import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';

void main() {
  group('item models', () {
    test('ItemSummary.fromJson parses backend item fields', () {
      final item = ItemSummary.fromJson({
        'id': 'item-1',
        'assetId': 'A-101',
        'name': 'Workshop Lamp',
        'quantity': 2,
        'purchasePrice': 45.5,
        'insuranceValue': 80.0,
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T09:45:00.000Z',
        'location': {'id': 'location-1', 'name': 'Garage'},
        'tags': [
          {'id': 'tag-1', 'name': 'Lighting', 'color': '#FFAA00'},
        ],
        'thumbnailId': 'thumb-1',
        'imageId': 'image-1',
      });

      expect(item.assetId, 'A-101');
      expect(item.location?.name, 'Garage');
      expect(item.tags.first.name, 'Lighting');
      expect(item.thumbnailId, 'thumb-1');
      expect(item.imageId, 'image-1');
      expect(item.purchasePrice, 45.5);
      expect(item.insuranceValue, 80.0);
    });

    test('ItemsPage.fromJson parses page metadata and items', () {
      final page = ItemsPage.fromJson({
        'page': 1,
        'pageSize': 25,
        'total': 1,
        'items': [
          {
            'id': 'item-1',
            'assetId': 'A-101',
            'name': 'Workshop Lamp',
            'quantity': 2,
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-02T09:45:00.000Z',
          },
        ],
      });

      expect(page.page, 1);
      expect(page.pageSize, 25);
      expect(page.total, 1);
      expect(page.items, isNotEmpty);
    });

    test('ItemsQuery serializes defaults and backend parameter names', () {
      expect(const ItemsQuery().toQueryParameters(), {
        'page': 1,
        'pageSize': 25,
        'orderBy': 'createdAt',
      });

      expect(
        const ItemsQuery(
          search: 'lamp',
          locationIds: ['loc-1', 'loc-2'],
          tagIds: ['tag-1', 'tag-2'],
          includeArchived: true,
          photoFilter: PhotoFilter.withPhoto,
        ).toQueryParameters(),
        {
          'page': 1,
          'pageSize': 25,
          'q': 'lamp',
          'locations': ['loc-1', 'loc-2'],
          'tags': ['tag-1', 'tag-2'],
          'includeArchived': true,
          'onlyWithPhoto': true,
          'orderBy': 'createdAt',
        },
      );

      final parentParams = const ItemsQuery(
        parentId: 'parent-1',
      ).toQueryParameters();
      expect(parentParams, {
        'page': 1,
        'pageSize': 25,
        'orderBy': 'createdAt',
        'parentIds': ['parent-1'],
      });
      expect(parentParams.containsKey('parentId'), isFalse);
    });

    test('ItemsQuery serializes itemTypes and assignedModules as CSV', () {
      expect(
        const ItemsQuery(
          itemTypes: ['food', 'supplies'],
          assignedModules: ['3d-printing'],
        ).toQueryParameters(),
        {
          'page': 1,
          'pageSize': 25,
          'orderBy': 'createdAt',
          'itemTypes': 'food,supplies',
          'assignedModules': '3d-printing',
        },
      );
    });

    test('bulk edit request and result serialize expected values', () {
      final request = BulkEditRequest(
        itemIds: const ['item-1', 'item-2'],
        action: BulkEditAction.addTags,
        value: 'tag-1,tag-2',
      );

      expect(request.toJson()['action'], 'add_tags');
      expect(request.toJson()['value'], 'tag-1,tag-2');

      final result = BulkEditResult.fromJson({
        'updated': 2,
        'errors': ['one failed'],
      });

      expect(result.updated, 2);
      expect(result.errors, ['one failed']);
    });

    test('ItemDetail.fromJson parses detail, photos, and zero dates', () {
      final detail = ItemDetail.fromJson({
        'id': 'item-1',
        'assetId': 'A-101',
        'name': 'Workshop Lamp',
        'description': 'Bench light',
        'quantity': 2,
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T09:45:00.000Z',
        'purchasePrice': 45.5,
        'purchaseTime': '2026-04-21T00:00:00.000Z',
        'purchaseFrom': 'Hardware Store',
        'insuranceValue': 80.0,
        'insured': true,
        'insuranceProvider': 'Acme',
        'insurancePolicyNumber': 'P-1',
        'insuranceStartDate': '2026-05-01T00:00:00.000Z',
        'insuranceEndDate': '0001-01-01T00:00:00Z',
        'insuranceNotes': 'Covered',
        'lifetimeWarranty': false,
        'warrantyExpires': '2027-01-01T00:00:00.000Z',
        'warrantyDetails': '2 years',
        'serialNumber': 'SN-1',
        'modelNumber': 'MD-1',
        'manufacturer': 'Hoomi',
        'itemType': 'tool',
        'condition': 'good',
        'lowStockThreshold': 1,
        'notes': 'Near bench',
        'location': {'id': 'location-1', 'name': 'Garage'},
        'tags': [
          {'id': 'tag-1', 'name': 'Lighting', 'color': '#FFAA00'},
        ],
        'parent': {
          'id': 'item-parent',
          'assetId': 'A-001',
          'name': 'Workbench',
          'quantity': 1,
          'createdAt': '2026-01-01T00:00:00.000Z',
          'updatedAt': '2026-01-02T00:00:00.000Z',
        },
        'attachments': [
          {
            'id': 'att-photo',
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-01T08:30:00.000Z',
            'type': 'photo',
            'primary': true,
            'path': 'items/photo.jpg',
            'title': 'photo.jpg',
            'mimeType': 'image/jpeg',
            'thumbnail': {
              'id': 'thumb-1',
              'path': 'items/thumb.jpg',
              'mimeType': 'image/jpeg',
            },
          },
          {
            'id': 'att-doc',
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-01T08:30:00.000Z',
            'type': 'attachment',
            'primary': false,
            'path': 'items/manual.pdf',
            'title': 'manual.pdf',
            'mimeType': 'application/pdf',
          },
        ],
        'fields': [
          {
            'id': 'field-1',
            'type': 'text',
            'name': 'Voltage',
            'textValue': '220',
            'numberValue': 0,
            'booleanValue': false,
          },
        ],
        'archived': false,
        'syncChildItemsLocations': true,
      });

      expect(detail.purchaseFrom, 'Hardware Store');
      expect(detail.insuranceEndDate, isNull);
      expect(detail.photos, hasLength(1));
      expect(detail.nonPhotoAttachments, hasLength(1));
      expect(detail.primaryPhoto?.id, 'att-photo');
      expect(detail.attachments.first.thumbnail?.id, 'thumb-1');
      expect(detail.fields.single.name, 'Voltage');
      expect(detail.parent?.id, 'item-parent');
    });

    test('path, maintenance, and request models serialize expected values', () {
      final pathEntry = ItemPathEntry.fromJson({
        'type': 'location',
        'id': 'loc-1',
        'name': 'Garage',
      });
      expect(pathEntry.type, ItemPathEntryType.location);

      final maintenance = MaintenanceEntrySummary.fromJson({
        'id': 'maint-1',
        'itemId': 'item-1',
        'itemName': 'Workshop Lamp',
        'itemID': 'item-1',
        'name': 'Replace bulb',
        'description': 'LED bulb',
        'completedDate': '0001-01-01T00:00:00Z',
        'scheduledDate': '2026-06-01T00:00:00.000Z',
        'cost': '12.50',
        'recurringIntervalDays': 90,
      });
      expect(maintenance.completedDate, isNull);
      expect(maintenance.cost, 12.5);
      expect(maintenance.itemName, 'Workshop Lamp');

      final createRequest = ItemCreateRequest(
        parentId: 'parent-1',
        name: 'Lamp',
        quantity: 2,
        description: 'Bench light',
        locationId: 'loc-1',
        tagIds: const ['tag-1'],
        serialNumber: 'SER-1',
        itemType: 'tool',
        condition: 'good',
        skipDuplicateCheck: true,
      );
      expect(createRequest.toJson(), {
        'parentId': 'parent-1',
        'name': 'Lamp',
        'quantity': 2,
        'description': 'Bench light',
        'locationId': 'loc-1',
        'tagIds': ['tag-1'],
        'serialNumber': 'SER-1',
        'itemType': 'tool',
        'condition': 'good',
        'skipDuplicateCheck': true,
      });

      final updateRequest = ItemUpdateRequest(
        assetId: 'A-101',
        name: 'Lamp',
        description: 'Bench light',
        quantity: 3,
        insured: true,
        insuranceProvider: 'Acme',
        insurancePolicyNumber: 'P-1',
        insuranceStartDate: DateTime.utc(2026, 5, 1),
        insuranceEndDate: DateTime.utc(2026, 6, 1),
        insuranceValue: 100,
        insuranceNotes: 'Covered',
        archived: false,
        syncChildItemsLocations: true,
        locationId: 'loc-1',
        tagIds: const ['tag-1'],
        serialNumber: 'SER-1',
        modelNumber: 'MD-1',
        manufacturer: 'Hoomi',
        lifetimeWarranty: true,
        warrantyExpires: DateTime.utc(2027, 1, 1),
        warrantyDetails: 'Lifetime',
        purchaseTime: DateTime.utc(2026, 4, 1),
        purchaseFrom: 'Store',
        purchasePrice: 45.5,
        soldTime: DateTime.utc(2026, 7, 1),
        soldTo: 'Buyer',
        soldPrice: 50.0,
        soldNotes: 'Paid cash',
        notes: 'Ready',
        fields: const [
          ItemCustomField(type: 'text', name: 'Voltage', textValue: '220'),
        ],
        itemType: 'tool',
        condition: 'good',
        lowStockThreshold: 1,
        skipDuplicateCheck: true,
      );
      expect(updateRequest.toJson()['assetId'], 'A-101');
      expect(updateRequest.toJson()['purchasePrice'], 45.5);
      expect(updateRequest.toJson()['fields'], [
        {
          'id': null,
          'type': 'text',
          'name': 'Voltage',
          'textValue': '220',
          'numberValue': 0,
          'booleanValue': false,
        },
      ]);

      final blankUpdate = const ItemUpdateRequest(
        name: 'Lamp',
        locationId: 'loc-1',
      ).toJson();
      expect(blankUpdate, isNot(contains('insuranceValue')));
      expect(blankUpdate, isNot(contains('purchasePrice')));
      expect(blankUpdate, isNot(contains('soldPrice')));
      expect(blankUpdate, isNot(contains('barcode')));

      final patchRequest = ItemPatchRequest(
        quantity: 4,
        locationId: 'loc-2',
        tagIds: const ['tag-2'],
      );
      expect(patchRequest.toJson(), {
        'quantity': 4,
        'locationId': 'loc-2',
        'tagIds': ['tag-2'],
      });

      final attachmentRequest = ItemAttachmentUpdateRequest(
        type: 'photo',
        title: 'Updated',
        primary: true,
      );
      expect(attachmentRequest.toJson(), {
        'type': 'photo',
        'title': 'Updated',
        'primary': true,
      });

      final draft = ItemMediaUploadDraft(
        name: 'photo.jpg',
        filePath: '/tmp/photo.jpg',
        type: 'photo',
        primary: true,
        bytes: const [1, 2, 3],
      );
      expect(draft.type, 'photo');
      expect(draft.primary, isTrue);
      expect(draft.bytes, [1, 2, 3]);
    });
  });

  group('LendingRecord', () {
    test('isReturned is false when returnedDate is null', () {
      final record = LendingRecord.fromJson({
        'id': 'record-1',
        'itemId': 'item-1',
        'borrowerName': 'Alice',
        'createdAt': '2024-01-01T00:00:00Z',
      });
      expect(record.isReturned, isFalse);
    });

    test('isReturned is true when returnedDate is non-null', () {
      final record = LendingRecord.fromJson({
        'id': 'record-1',
        'itemId': 'item-1',
        'borrowerName': 'Alice',
        'returnedDate': '2024-01-15T10:00:00Z',
        'createdAt': '2024-01-01T00:00:00Z',
      });
      expect(record.isReturned, isTrue);
    });
  });

  group('ConditionEntry', () {
    test('fromJson reads backend camelCase itemId/createdAt/userName', () {
      // Shape of repo.ConditionEntryOut.
      final entry = ConditionEntry.fromJson({
        'id': 'x',
        'itemId': 'y',
        'condition': 'good',
        'notes': '',
        'createdAt': '2024-01-01T10:00:00Z',
        'userId': null,
        'userName': 'Kinan',
      });
      expect(entry.itemId, 'y');
      expect(entry.createdAt, DateTime.utc(2024, 1, 1, 10));
      expect(entry.userName, 'Kinan');
    });

    test('fromJson still reads snake_case keys of older cache rows', () {
      final entry = ConditionEntry.fromJson({
        'id': 'x',
        'item_id': 'y',
        'condition': 'good',
        'created_at': '2024-01-01T00:00:00Z',
      });
      expect(entry.itemId, 'y');
      expect(entry.createdAt, isNotNull);
    });

    test('toJson round-trips through fromJson (cache rows)', () {
      final entry = ConditionEntry(
        id: 'x',
        itemId: 'y',
        condition: 'fair',
        createdAt: DateTime.utc(2024, 3, 4, 5),
      );
      expect(ConditionEntry.fromJson(entry.toJson()), entry);
    });
  });

  group('contract robustness', () {
    test('zero, empty and malformed timestamps parse as null', () {
      for (final value in [
        '0001-01-01T00:00:00Z',
        '0001-01-01T00:00:00.000000Z',
        '0001-01-01T00:00:00+00:00',
        '0001-01-01',
        '',
        'not-a-date',
      ]) {
        final record = LendingRecord.fromJson({
          'id': 'r',
          'itemId': 'i',
          'borrowerName': 'A',
          'lentDate': value,
          'returnedDate': value,
        });
        expect(record.lentDate, isNull, reason: value);
        expect(record.returnedDate, isNull, reason: value);
      }
    });

    test('calendar dates parse to local midnight of the same day', () {
      final detail = ItemDetail.fromJson({
        'id': 'i',
        'assetId': '000-001',
        'name': 'Lamp',
        'quantity': 1,
        'createdAt': '2026-05-01T08:30:00Z',
        'updatedAt': '2026-05-01T08:30:00Z',
        // types.Date and time.Time-at-midnight-UTC shapes.
        'warrantyExpires': '2027-01-31',
        'purchaseTime': '2026-04-21T00:00:00Z',
      });
      expect(detail.warrantyExpires, DateTime(2027, 1, 31));
      expect(detail.purchaseTime, DateTime(2026, 4, 21));
      expect(detail.purchaseTime!.isUtc, isFalse);
    });

    test('page envelopes tolerate missing keys and null items', () {
      final page = ItemsPage.fromJson({'items': null});
      expect(page.items, isEmpty);
      expect(page.total, 0);
      expect(ActivityLogPage.fromJson(const {}).items, isEmpty);
    });

    test('attachment thumbnail reads the raw ent.Attachment shape', () {
      final attachment = ItemAttachment.fromJson({
        'id': 'att-1',
        'createdAt': '2026-05-01T08:30:00Z',
        'updatedAt': '2026-05-01T08:30:00Z',
        'type': 'photo',
        'primary': true,
        'path': 'items/photo.jpg',
        'title': 'photo.jpg',
        // ent.Attachment: snake_case keys, omitempty (no path here).
        'thumbnail': {
          'id': 'thumb-1',
          'mime_type': 'image/webp',
          'created_at': '2026-05-01T08:30:00Z',
        },
      });
      expect(attachment.thumbnail?.id, 'thumb-1');
      expect(attachment.thumbnail?.path, '');
      expect(attachment.thumbnail?.mimeType, 'image/webp');
    });

    test('OCR result reads the numeric `price` key as text', () {
      final result = OcrReceiptResult.fromJson({
        'price': 12.5,
        'vendor': 'Hardware Store',
        'purchaseDate': '2026-04-21T00:00:00Z',
        'rawText': '...',
      });
      expect(result.purchasePrice, '12.5');
      expect(result.vendor, 'Hardware Store');
      expect(result.purchaseDate, DateTime(2026, 4, 21));
      expect(OcrReceiptResult.fromJson(const {}).purchasePrice, isNull);
    });

    test('lending create sends YYYY-MM-DD dates (types.Date, IT10)', () {
      final json = LendingRecordCreate(
        borrowerName: 'Alice',
        lentDate: DateTime(2026, 5, 1, 15, 30),
        expectedReturnDate: DateTime(2026, 5, 10),
      ).toJson();
      expect(json['lentDate'], '2026-05-01');
      expect(json['expectedReturnDate'], '2026-05-10');

      final defaults = const LendingRecordCreate(borrowerName: 'Bob').toJson();
      final today = DateTime.now();
      expect(
        defaults['lentDate'],
        '${today.year.toString().padLeft(4, '0')}-'
        '${today.month.toString().padLeft(2, '0')}-'
        '${today.day.toString().padLeft(2, '0')}',
      );
      expect(defaults.containsKey('expectedReturnDate'), isFalse);
      expect(defaults.containsKey('notes'), isFalse);
    });

    test(
      'PUT keeps the duplicate check on (server runs it only on a rename)',
      () {
        final json = const ItemUpdateRequest(
          name: 'Box 1',
          locationId: 'loc-1',
        ).toJson();
        expect(json['skipDuplicateCheck'], isFalse);
        expect(
          const ItemCreateRequest(
            name: 'Box 1',
            locationId: 'loc-1',
          ).toJson()['skipDuplicateCheck'],
          isFalse,
        );
      },
    );

    test('prices are nullable: null = unknown, 0 = a real zero (IT15)', () {
      final unknown = ItemSummary.fromJson({
        'id': 'i',
        'assetId': '000-001',
        'name': 'n',
        'quantity': 1,
        'purchasePrice': null,
        'insuranceValue': null,
        'createdAt': '2026-05-01T08:30:00Z',
        'updatedAt': '2026-05-01T08:30:00Z',
      });
      expect(unknown.purchasePrice, isNull);
      expect(unknown.insuranceValue, isNull);

      final detail = ItemDetail.fromJson({
        'id': 'i',
        'assetId': '000-001',
        'name': 'n',
        'quantity': 1,
        'purchasePrice': 0,
        'soldPrice': null,
        'createdAt': '2026-05-01T08:30:00Z',
        'updatedAt': '2026-05-01T08:30:00Z',
      });
      expect(detail.purchasePrice, 0);
      expect(detail.soldPrice, isNull);

      final put = const ItemUpdateRequest(
        name: 'n',
        locationId: 'l',
        purchasePrice: 0,
      ).toJson();
      expect(put['purchasePrice'], 0);
      // Omitted on PUT clears the stored price.
      expect(put.containsKey('soldPrice'), isFalse);
      expect(put.containsKey('insuranceValue'), isFalse);
    });

    test('duplicate request sends copyPrefix', () {
      final json = const ItemDuplicateRequest(
        copyPrefix: 'Kopie von ',
      ).toJson();
      expect(json['copyPrefix'], 'Kopie von ');
      expect(
        const ItemDuplicateRequest().toJson().containsKey('copyPrefix'),
        isFalse,
      );
    });

    test('ItemDuplicateMatch.fromError reads 409 {matches}', () {
      const conflict = ConflictException(
        message: 'conflict',
        details: {
          'matches': [
            {'id': 'item-9', 'name': 'Box 2', 'quantity': 0},
            {
              'id': '00000000-0000-0000-0000-000000000000',
              'name': 'Item with serial number SN-1 already exists',
            },
          ],
        },
      );
      final matches = ItemDuplicateMatch.fromError(conflict);
      expect(matches, hasLength(2));
      expect(matches!.first.name, 'Box 2');
      expect(matches.first.isItem, isTrue);
      expect(matches.last.isItem, isFalse);
      expect(
        ItemDuplicateMatch.fromError(const ServerException(message: 'x')),
        isNull,
      );
      expect(
        ItemDuplicateMatch.fromError(
          const ConflictException(message: 'x', details: {'error': 'y'}),
        ),
        isNull,
      );
    });
  });

  group('ActivityLogPage', () {
    test('fromJson with empty items, page, pageSize, total succeeds', () {
      final page = ActivityLogPage.fromJson({
        'items': <dynamic>[],
        'page': 1,
        'pageSize': 25,
        'total': 0,
      });
      expect(page.page, 1);
      expect(page.pageSize, 25);
      expect(page.total, 0);
      expect(page.items, isEmpty);
    });
  });

  group('MaintenanceEntryCreate', () {
    test('toJson with name only produces no null-value keys', () {
      final request = const MaintenanceEntryCreate(name: 'Test');
      final json = request.toJson();
      expect(json['name'], 'Test');
      expect(json.containsKey('scheduledDate'), isFalse);
      expect(json.containsKey('completedDate'), isFalse);
      expect(json.containsKey('description'), isFalse);
    });
  });
}
