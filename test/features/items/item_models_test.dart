import 'package:flutter_test/flutter_test.dart';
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
    test('fromJson with snake_case keys sets itemId and createdAt', () {
      final entry = ConditionEntry.fromJson({
        'id': 'x',
        'item_id': 'y',
        'condition': 'good',
        'created_at': '2024-01-01T00:00:00Z',
      });
      expect(entry.itemId, 'y');
      expect(entry.createdAt, isNotNull);
    });

    test('fromJson with camelCase itemId (wrong key) returns itemId null', () {
      final entry = ConditionEntry.fromJson({
        'id': 'x',
        'itemId': 'y',
        'condition': 'good',
      });
      expect(entry.itemId, isNull);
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
