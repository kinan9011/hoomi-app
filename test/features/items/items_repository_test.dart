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
      const ItemPatchRequest(quantity: 3, locationId: 'loc-2', tagIds: ['tag-2']),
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

  test('attachment endpoints use multipart, update, delete, and bytes download', () async {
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
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1/attachments/att-1');
    expect(adapter.lastRequest?.method, 'PUT');
    expect(adapter.lastRequest?.body, {
      'type': 'photo',
      'title': 'Updated title',
      'primary': true,
    });

    adapter.responseData = null;
    await repository.deleteAttachment('item-1', 'att-1');
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1/attachments/att-1');
    expect(adapter.lastRequest?.method, 'DELETE');

    adapter.responseData = [1, 2, 3];
    final downloaded = await repository.downloadAttachment('item-1', 'att-1');
    expect(adapter.lastRequest?.path, '/api/v1/items/item-1/attachments/att-1');
    expect(adapter.lastRequest?.method, 'GET');
    expect(downloaded.requestOptions.responseType, ResponseType.bytes);
  });
}
