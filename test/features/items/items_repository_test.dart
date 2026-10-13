import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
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
  final List<_CapturedRequest> requests = [];
  int statusCode = 200;
  Object? responseData;
  DioException? throwError;

  /// Per-request override: return `(statusCode, body)`; null falls back to
  /// [statusCode] / [responseData].
  (int, Object?)? Function(RequestOptions options)? respond;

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
    requests.add(lastRequest!);

    if (throwError != null) {
      throw throwError!;
    }

    final override = respond?.call(options);
    final status = override?.$1 ?? statusCode;
    final data = override == null ? responseData : override.$2;
    final payload = data == null ? '' : jsonEncode(data);

    return ResponseBody.fromString(
      payload,
      status,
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

  test(
    'getItemByAssetId filters with q=#<id> (backend ignores assetId)',
    () async {
      adapter.responseData = {
        'page': 1,
        'pageSize': 1,
        'total': 0,
        'items': [],
      };

      final result = await repository.getItemByAssetId('000-001');

      expect(result, isNull);
      expect(adapter.lastRequest?.path, '/api/v1/items');
      expect(adapter.lastRequest?.queryParameters, {
        'q': '#000-001',
        'page': 1,
        'pageSize': 1,
      });
    },
  );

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
    // IT8: the server checks only a changed name/serial, so a plain PUT no
    // longer opts out of the duplicate check.
    expect(
      adapter.lastRequest?.body,
      containsPair('skipDuplicateCheck', false),
    );
    // IT15: an unknown price goes out as absent (= null, clears it).
    expect(
      (adapter.lastRequest?.body as Map).containsKey('purchasePrice'),
      isFalse,
    );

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
        LendingRecordCreate(
          borrowerName: 'Alice',
          lentDate: DateTime(2026, 5, 1),
          expectedReturnDate: DateTime(2026, 5, 15),
          notes: 'Careful',
        ),
      );

      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/lending');
      expect(adapter.lastRequest?.method, 'POST');
      // IT10: lending dates are `types.Date` → "YYYY-MM-DD".
      expect(adapter.lastRequest?.body, {
        'borrowerName': 'Alice',
        'lentDate': '2026-05-01',
        'expectedReturnDate': '2026-05-15',
        'notes': 'Careful',
      });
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
        // repo.ConditionEntryOut is camelCase.
        adapter.responseData = [
          {
            'id': 'ce-1',
            'itemId': 'item-1',
            'condition': 'good',
            'notes': '',
            'createdAt': '2026-05-01T08:30:00Z',
            'userId': null,
            'userName': 'Kinan',
          },
        ];

        final result = await repository.fetchConditionEntries('item-1');

        expect(
          adapter.lastRequest?.path,
          '/api/v1/items/item-1/condition-entries',
        );
        expect(adapter.lastRequest?.method, 'GET');
        expect(result, isA<List<ConditionEntry>>());
        expect(result.single.condition, 'good');
        expect(result.single.itemId, 'item-1');
        expect(result.single.createdAt, DateTime.utc(2026, 5, 1, 8, 30));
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

  group('backend contract fixes', () {
    test('fetchCustomFieldValues sends the required field param', () async {
      adapter.responseData = ['220', '110'];

      final values = await repository.fetchCustomFieldValues('Voltage');

      expect(adapter.lastRequest?.path, '/api/v1/items/fields/values');
      expect(adapter.lastRequest?.queryParameters, {'field': 'Voltage'});
      expect(values, ['220', '110']);
    });

    test('importItems posts the CSV as `csv` and returns {count}', () async {
      final dir = await Directory.systemTemp.createTemp('items_import');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/items.csv')
        ..writeAsStringSync('HB.name\nLamp\n');
      adapter.responseData = {'count': 3};

      final count = await repository.importItems(file);

      expect(adapter.lastRequest?.path, '/api/v1/items/import');
      expect(adapter.lastRequest?.method, 'POST');
      final form = adapter.lastRequest?.body as FormData;
      expect(form.files.single.key, 'csv');
      expect(form.files.single.value.filename, 'items.csv');
      expect(count, 3);
    });

    test(
      'exportItems sends the selection as comma-separated itemIds',
      () async {
        adapter.responseData = 'a,b';

        await repository.exportItems(itemIds: const ['item-1', 'item-2']);
        expect(adapter.lastRequest?.path, '/api/v1/items/export');
        expect(adapter.lastRequest?.queryParameters, {
          'itemIds': 'item-1,item-2',
        });

        await repository.exportItems();
        expect(adapter.lastRequest?.queryParameters, isEmpty);
      },
    );

    test('ocrReceipt posts {itemId, attachmentId} in one call', () async {
      adapter.responseData = {
        'price': 12.5,
        'vendor': 'Hardware Store',
        'purchaseDate': '2026-04-21T00:00:00Z',
      };

      final result = await repository.ocrReceipt('item-1', 'att-1');

      expect(adapter.requests.map((r) => '${r.method} ${r.path}'), [
        'POST /api/v1/ocr/receipt',
      ]);
      expect(adapter.lastRequest?.body, {
        'itemId': 'item-1',
        'attachmentId': 'att-1',
      });
      expect(result.purchasePrice, '12.5');
      expect(result.vendor, 'Hardware Store');
      expect(result.purchaseDate, DateTime(2026, 4, 21));
    });

    test('saveAsTemplate posts to /templates/from-item/{id}', () async {
      adapter
        ..statusCode = 201
        ..responseData = {'id': 'tpl-1'};

      await repository.saveAsTemplate('item-1');

      expect(adapter.requests.map((r) => '${r.method} ${r.path}'), [
        'POST /api/v1/templates/from-item/item-1',
      ]);
    });

    test('searchFromBarcode sends productEAN and maps 204 to []', () async {
      adapter
        ..statusCode = 204
        ..responseData = null;

      final products = await repository.searchFromBarcode('4006381333931');

      expect(adapter.lastRequest?.path, '/api/v1/products/search-from-barcode');
      expect(adapter.lastRequest?.queryParameters, {
        'productEAN': '4006381333931',
      });
      expect(products, isEmpty);
    });

    test(
      'fetchTrashItems parses the {items, page, pageSize, total} page',
      () async {
        adapter.responseData = {
          'page': 1,
          'pageSize': 1,
          'total': 1,
          'items': [
            {
              'id': 'item-1',
              'assetId': '000-001',
              'name': 'Lamp',
              'quantity': 1,
              'createdAt': '2026-05-01T08:30:00Z',
              'updatedAt': '2026-05-01T08:30:00Z',
              'soldTime': '0001-01-01T00:00:00Z',
              'deletedAt': '2026-05-02T08:30:00Z',
              'expiresAt': '2026-06-01T08:30:00Z',
              'purchasePrice': null,
              'tags': [],
            },
          ],
        };

        final result = await repository.fetchTrashItems();

        expect(adapter.lastRequest?.path, '/api/v1/trash/items');
        expect(result.items.single.name, 'Lamp');
        expect(result.items.single.soldTime, isNull);
        expect(result.items.single.purchasePrice, isNull);
        expect(result.items.single.expiresAt, DateTime.utc(2026, 6, 1, 8, 30));
      },
    );

    test('purgeTrash is one DELETE /trash/items returning {deleted}', () async {
      adapter.responseData = {'deleted': 4};

      final deleted = await repository.purgeTrash();

      expect(adapter.requests.map((r) => '${r.method} ${r.path}'), [
        'DELETE /api/v1/trash/items',
      ]);
      expect(deleted, 4);
    });

    test(
      'bulk delete / set_archived use the new actions; result has requested',
      () async {
        adapter.responseData = {'updated': 1, 'requested': 2, 'errors': []};

        final result = await repository.bulkEdit(
          const BulkEditRequest(
            itemIds: ['item-1', 'item-2'],
            action: BulkEditAction.delete,
            value: '',
          ),
        );
        expect(adapter.lastRequest?.body, containsPair('action', 'delete'));
        expect(result.updated, 1);
        expect(result.requested, 2);

        await repository.bulkEdit(
          const BulkEditRequest(
            itemIds: ['item-1'],
            action: BulkEditAction.setArchived,
            value: 'true',
          ),
        );
        expect(adapter.lastRequest?.body, {
          'itemIds': ['item-1'],
          'action': 'set_archived',
          'value': 'true',
        });
      },
    );

    test('trash restore / permanent delete hit the 204 endpoints', () async {
      adapter
        ..statusCode = 204
        ..responseData = null;

      await repository.restoreTrashItem('item-1');
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/trash/items/item-1/restore');

      await repository.permanentlyDeleteTrashItem('item-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      expect(adapter.lastRequest?.path, '/api/v1/trash/items/item-1/permanent');
    });

    test('duplicateItem forwards copyPrefix and the quantity reset', () async {
      adapter
        ..statusCode = 201
        ..responseData = _itemDetailPayload();

      await repository.duplicateItem(
        'item-1',
        const ItemDuplicateRequest(copyPrefix: 'Kopie von ', quantity: 1),
      );

      expect(adapter.lastRequest?.path, '/api/v1/items/item-1/duplicate');
      expect(adapter.lastRequest?.body, {
        'copyMaintenance': true,
        'copyAttachments': true,
        'copyCustomFields': true,
        'copyPrefix': 'Kopie von ',
        'quantity': 1,
      });
    });

    test('a 409 duplicate warning surfaces its matches', () async {
      adapter
        ..statusCode = 409
        ..responseData = {
          'matches': [
            {'id': 'item-9', 'name': 'Workshop Lamps'},
          ],
        };

      Object? error;
      try {
        await repository.createItem(
          const ItemCreateRequest(name: 'Workshop Lamp', locationId: 'loc-1'),
        );
      } catch (e) {
        error = e;
      }

      expect(error, isA<ConflictException>());
      final matches = ItemDuplicateMatch.fromError(error!);
      expect(matches?.single.name, 'Workshop Lamps');
    });
  });

  test('upload limit comes from /status maxUploadSizeMb (IT15)', () async {
    adapter.responseData = {'maxUploadSizeMb': 25};
    var container = ProviderContainer(
      overrides: [dioProvider.overrideWithValue(dio)],
    );
    addTearDown(container.dispose);
    expect(
      await container.read(itemAttachmentMaxBytesProvider.future),
      25 * 1024 * 1024,
    );
    expect(adapter.lastRequest?.path, '/api/v1/status');

    // Older servers omit it: fall back to the 10 MB default.
    adapter.responseData = {'build': {}};
    container = ProviderContainer(
      overrides: [dioProvider.overrideWithValue(dio)],
    );
    addTearDown(container.dispose);
    expect(
      await container.read(itemAttachmentMaxBytesProvider.future),
      kItemAttachmentDefaultMaxBytes,
    );
  });
}
