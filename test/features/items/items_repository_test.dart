import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';

class _CapturedRequest {
  const _CapturedRequest({
    required this.path,
    required this.method,
    required this.headers,
    required this.queryParameters,
    this.body,
  });

  final String path;
  final String method;
  final Map<String, dynamic> headers;
  final Map<String, dynamic> queryParameters;
  final Object? body;
}

Map<String, dynamic> _itemDetailPayload() {
  return {
    'id': 'item-1',
    'assetId': 'A-101',
    'name': 'Workshop Lamp',
    'description': 'Bench light',
    'quantity': 2,
    'createdAt': '2026-05-01T08:30:00.000Z',
    'updatedAt': '2026-05-02T09:45:00.000Z',
    'location': {'id': 'location-1', 'name': 'Garage'},
    'tags': const [],
    'attachments': const [],
    'fields': const [],
  };
}

class _RecordingAdapter implements HttpClientAdapter {
  _CapturedRequest? lastRequest;
  int statusCode = 200;
  Object? responseData;
  DioException? throwError;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = _CapturedRequest(
      path: options.path,
      method: options.method,
      headers: Map<String, dynamic>.from(options.headers),
      queryParameters: Map<String, dynamic>.from(options.queryParameters),
      body: options.data,
    );

    if (throwError != null) {
      throw throwError!;
    }

    final payload = responseData == null ? '' : jsonEncode(responseData);

    return ResponseBody.fromString(
      payload,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late ItemsRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = ItemsRepository(dio);
  });

  test('fetchItems sends exact list endpoint query parameters', () async {
    adapter.responseData = {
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
    };

    await repository.fetchItems(
      const ItemsQuery(
        search: 'lamp',
        locationIds: ['loc-1', 'loc-2'],
        tagIds: ['tag-1', 'tag-2'],
        includeArchived: true,
        photoFilter: PhotoFilter.withPhoto,
      ),
    );

    expect(adapter.lastRequest?.path, '/api/v1/items');
    expect(adapter.lastRequest?.queryParameters, {
      'page': 1,
      'pageSize': 25,
      'q': 'lamp',
      'locations': ['loc-1', 'loc-2'],
      'tags': ['tag-1', 'tag-2'],
      'includeArchived': true,
      'onlyWithPhoto': true,
      'orderBy': 'createdAt',
    });
  });

  test('bulkEdit posts supported action bodies to the backend', () async {
    adapter.responseData = {'updated': 2, 'errors': []};

    await repository.bulkEdit(
      BulkEditRequest(
        itemIds: const ['item-1', 'item-2'],
        action: BulkEditAction.setLocation,
        value: 'loc-1',
      ),
    );
    expect(adapter.lastRequest?.path, '/api/v1/items/bulk-edit');
    expect(adapter.lastRequest?.body, {
      'itemIds': ['item-1', 'item-2'],
      'action': 'set_location',
      'value': 'loc-1',
    });

    await repository.bulkEdit(
      BulkEditRequest(
        itemIds: const ['item-1'],
        action: BulkEditAction.addTags,
        value: 'tag-1,tag-2',
      ),
    );
    expect(adapter.lastRequest?.body, {
      'itemIds': ['item-1'],
      'action': 'add_tags',
      'value': 'tag-1,tag-2',
    });

    await repository.bulkEdit(
      BulkEditRequest(
        itemIds: const ['item-1'],
        action: BulkEditAction.removeTags,
        value: 'tag-1',
      ),
    );
    expect(adapter.lastRequest?.body, {
      'itemIds': ['item-1'],
      'action': 'remove_tags',
      'value': 'tag-1',
    });

    await repository.bulkEdit(
      BulkEditRequest(
        itemIds: const ['item-1'],
        action: BulkEditAction.setField,
        value: 'quantity:3',
      ),
    );
    expect(adapter.lastRequest?.body, {
      'itemIds': ['item-1'],
      'action': 'set_field',
      'value': 'quantity:3',
    });
  });

  test('Dio failures map to AppException through repository guard', () async {
    final requestOptions = RequestOptions(path: '/api/v1/items');
    adapter.throwError = DioException.connectionError(
      requestOptions: requestOptions,
      reason: 'offline',
    );

    expect(
      repository.fetchItems(const ItemsQuery()),
      throwsA(isA<AppException>()),
    );
  });

  test('fetchItem hits detail endpoint and parses response', () async {
    adapter.responseData = _itemDetailPayload();

    final result = await repository.fetchItem('item-1');

    expect(adapter.lastRequest?.path, '/api/v1/items/item-1');
    expect(adapter.lastRequest?.method, 'GET');
    expect(result.id, 'item-1');
    expect(result.location?.name, 'Garage');
  });

  test('create, update, patch, and delete use exact CRUD endpoints', () async {
    adapter.responseData = _itemDetailPayload();

    final created = await repository.createItem(
      const ItemCreateRequest(
        name: 'Workshop Lamp',
        quantity: 2,
        description: 'Bench light',
        locationId: 'loc-1',
        tagIds: ['tag-1'],
        serialNumber: 'SER-1',
        itemType: 'tool',
        condition: 'good',
        skipDuplicateCheck: true,
      ),
    );
    expect(adapter.lastRequest?.path, '/api/v1/items');
    expect(adapter.lastRequest?.method, 'POST');
    expect(adapter.lastRequest?.body, {
      'name': 'Workshop Lamp',
      'quantity': 2,
      'description': 'Bench light',
      'locationId': 'loc-1',
      'tagIds': ['tag-1'],
      'serialNumber': 'SER-1',
      'itemType': 'tool',
      'condition': 'good',
      'skipDuplicateCheck': true,
    });
    expect(created.id, 'item-1');

    await repository.updateItem(
      'item-1',
      const ItemUpdateRequest(
        assetId: 'A-101',
        name: 'Workshop Lamp',
        description: 'Bench light',
        quantity: 2,
        locationId: 'loc-1',
      ),
    );
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1');
    expect(adapter.lastRequest?.method, 'PUT');
    expect(adapter.lastRequest?.body, containsPair('assetId', 'A-101'));

    await repository.patchItem(
      'item-1',
      const ItemPatchRequest(
        quantity: 3,
        locationId: 'loc-2',
        tagIds: ['tag-2'],
      ),
    );
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1');
    expect(adapter.lastRequest?.method, 'PATCH');
    expect(adapter.lastRequest?.body, {
      'quantity': 3,
      'locationId': 'loc-2',
      'tagIds': ['tag-2'],
    });

    adapter.responseData = null;
    await repository.deleteItem('item-1');
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1');
    expect(adapter.lastRequest?.method, 'DELETE');
  });

  test('fetchItemPath and fetchItemMaintenance use exact endpoints', () async {
    adapter.responseData = [
      {'type': 'location', 'id': 'loc-1', 'name': 'Garage'},
      {'type': 'item', 'id': 'item-1', 'name': 'Workshop Lamp'},
    ];

    final path = await repository.fetchItemPath('item-1');

    expect(adapter.lastRequest?.path, '/api/v1/items/item-1/path');
    expect(path.map((entry) => entry.type), [
      ItemPathEntryType.location,
      ItemPathEntryType.item,
    ]);

    adapter.responseData = [
      {
        'id': 'maint-1',
        'itemId': 'item-1',
        'itemName': 'Workshop Lamp',
        'itemID': 'item-1',
        'name': 'Replace bulb',
        'description': 'LED bulb',
        'completedDate': '',
        'scheduledDate': '2026-06-01T00:00:00.000Z',
        'cost': '12.50',
        'recurringIntervalDays': 90,
      },
    ];

    final maintenance = await repository.fetchItemMaintenance('item-1');

    expect(adapter.lastRequest?.path, '/api/v1/items/item-1/maintenance');
    expect(maintenance.single.itemName, 'Workshop Lamp');
    expect(maintenance.single.cost, 12.5);
  });

  group('lending endpoints', () {
    final lendingRecordPayload = {
      'id': 'record-1',
      'itemId': 'item-1',
      'borrowerName': 'Alice',
      'createdAt': '2024-01-01T00:00:00Z',
    };

    test('fetchLendingRecords sends GET to items/{id}/lending', () async {
      adapter.responseData = [lendingRecordPayload];

      final result = await repository.fetchLendingRecords('item-1');

      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/lending');
      expect(adapter.lastRequest?.method, 'GET');
      expect(result, isA<List<LendingRecord>>());
      expect(result.single.id, 'record-1');
    });

    test('createLendingRecord sends POST with request body', () async {
      adapter.responseData = lendingRecordPayload;

      final result = await repository.createLendingRecord(
        'item-1',
        const LendingRecordCreate(borrowerName: 'Alice'),
      );

      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/lending');
      expect(adapter.lastRequest?.method, 'POST');
      expect((adapter.lastRequest?.body as Map)['borrowerName'], 'Alice');
      expect(result.id, 'record-1');
    });

    test('markLendingReturned sends PATCH to lending/{id}/return', () async {
      adapter.responseData = {
        ...lendingRecordPayload,
        'returnedDate': '2024-01-15T10:00:00Z',
      };

      final result = await repository.markLendingReturned(
        'record-1',
        const LendingReturnBody(notes: 'All good'),
      );

      expect(adapter.lastRequest?.path, '/api/v1/lending/record-1/return');
      expect(adapter.lastRequest?.method, 'PATCH');
      expect(result.isReturned, isTrue);
    });

    test('deleteLendingRecord sends DELETE to lending/{id}', () async {
      adapter.responseData = null;
      adapter.statusCode = 204;

      await repository.deleteLendingRecord('record-1');

      expect(adapter.lastRequest?.path, '/api/v1/lending/record-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      adapter.statusCode = 200;
    });
  });

  group('activity endpoint', () {
    final activityPagePayload = {
      'items': <dynamic>[],
      'page': 1,
      'pageSize': 25,
      'total': 0,
    };

    test('fetchActivity sends GET with page/pageSize params', () async {
      adapter.responseData = activityPagePayload;

      final result = await repository.fetchActivity('item-1');

      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/activity');
      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.queryParameters['page'], 1);
      expect(adapter.lastRequest?.queryParameters['pageSize'], 25);
      expect(
        adapter.lastRequest?.queryParameters.containsKey('eventType'),
        isFalse,
      );
      expect(result, isA<ActivityLogPage>());
    });

    test('fetchActivity includes eventType when provided', () async {
      adapter.responseData = activityPagePayload;

      await repository.fetchActivity('item-1', eventType: 'EventTypeMove');

      expect(
        adapter.lastRequest?.queryParameters['eventType'],
        'EventTypeMove',
      );
    });
  });

  group('condition-entries endpoint', () {
    test(
      'fetchConditionEntries sends GET to items/{id}/condition-entries',
      () async {
        adapter.responseData = [
          {'id': 'ce-1', 'item_id': 'item-1', 'condition': 'good'},
        ];

        final result = await repository.fetchConditionEntries('item-1');

        expect(
          adapter.lastRequest?.path,
          '/api/v1/items/item-1/condition-entries',
        );
        expect(adapter.lastRequest?.method, 'GET');
        expect(result, isA<List<ConditionEntry>>());
        expect(result.single.condition, 'good');
      },
    );
  });

  group('maintenance CRUD endpoints', () {
    final maintenancePayload = {
      'id': 'maint-1',
      'itemId': 'item-1',
      'name': 'Replace bulb',
      'cost': '0',
      'recurringIntervalDays': 0,
    };

    test(
      'createMaintenanceEntry sends POST to items/{id}/maintenance',
      () async {
        adapter.responseData = maintenancePayload;

        final result = await repository.createMaintenanceEntry(
          'item-1',
          const MaintenanceEntryCreate(name: 'Replace bulb'),
        );

        expect(adapter.lastRequest?.path, '/api/v1/items/item-1/maintenance');
        expect(adapter.lastRequest?.method, 'POST');
        expect((adapter.lastRequest?.body as Map)['name'], 'Replace bulb');
        expect(result, isA<MaintenanceEntrySummary>());
      },
    );

    test('updateMaintenanceEntry sends PUT to maintenance/{id}', () async {
      adapter.responseData = maintenancePayload;

      final result = await repository.updateMaintenanceEntry(
        'maint-1',
        const MaintenanceEntryUpdate(name: 'Replace bulb updated'),
      );

      expect(adapter.lastRequest?.path, '/api/v1/maintenance/maint-1');
      expect(adapter.lastRequest?.method, 'PUT');
      expect(result, isA<MaintenanceEntrySummary>());
    });

    test('deleteMaintenanceEntry sends DELETE to maintenance/{id}', () async {
      adapter.responseData = null;
      adapter.statusCode = 204;

      await repository.deleteMaintenanceEntry('maint-1');

      expect(adapter.lastRequest?.path, '/api/v1/maintenance/maint-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      adapter.statusCode = 200;
    });
  });

  test(
    'attachment endpoints use multipart, update, delete, and bytes download',
    () async {
      adapter.responseData = _itemDetailPayload();

      await repository.uploadAttachment(
        'item-1',
        const ItemMediaUploadDraft(
          name: 'photo.jpg',
          filePath: '/tmp/photo.jpg',
          type: 'photo',
          primary: true,
          bytes: [1, 2, 3],
        ),
      );
      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/attachments');
      expect(adapter.lastRequest?.method, 'POST');
      final formData = adapter.lastRequest?.body as FormData;
      final formFields = {
        for (final entry in formData.fields) entry.key: entry.value,
      };
      expect(formFields, {
        'name': 'photo.jpg',
        'type': 'photo',
        'primary': 'true',
      });
      expect(formData.files.single.key, 'file');
      expect(formData.files.single.value.filename, 'photo.jpg');

      await repository.updateAttachment(
        'item-1',
        'att-1',
        const ItemAttachmentUpdateRequest(
          type: 'photo',
          title: 'Updated title',
          primary: true,
        ),
      );
      expect(
        adapter.lastRequest?.path,
        '/api/v1/items/item-1/attachments/att-1',
      );
      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.body, {
        'type': 'photo',
        'title': 'Updated title',
        'primary': true,
      });

      adapter.responseData = null;
      await repository.deleteAttachment('item-1', 'att-1');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/items/item-1/attachments/att-1',
      );
      expect(adapter.lastRequest?.method, 'DELETE');

      adapter.responseData = [1, 2, 3];
      final downloaded = await repository.downloadAttachment('item-1', 'att-1');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/items/item-1/attachments/att-1',
      );
      expect(adapter.lastRequest?.method, 'GET');
      expect(downloaded.requestOptions.responseType, ResponseType.bytes);
    },
  );
}
