import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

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
  late LocationsRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = LocationsRepository(dio);
  });

  test(
    'fetchLocationTree uses tree endpoint with withItems and normalizes counts',
    () async {
      adapter.responseData = [
        {
          'id': 'root',
          'name': 'Home',
          'type': 'location',
          'children': [
            {'id': 'item-1', 'name': 'Lamp', 'type': 'item'},
            {
              'id': 'child',
              'name': 'Garage',
              'type': 'location',
              'children': [
                {'id': 'item-2', 'name': 'Drill', 'type': 'item'},
              ],
            },
          ],
        },
      ];

      final tree = await repository.fetchLocationTree();

      expect(adapter.lastRequest?.path, '/api/v1/locations/tree');
      expect(adapter.lastRequest?.queryParameters, {'withItems': true});
      expect(tree.single.directItemCount, 1);
      expect(tree.single.recursiveItemCount, 2);
      expect(tree.single.children.single.id, 'child');
    },
  );

  test(
    'fetchLocations only sends filterChildren query parameter when requested',
    () async {
      adapter.responseData = [
        {
          'id': 'loc-1',
          'name': 'Kitchen',
          'description': 'Main floor',
          'createdAt': '2026-05-01T08:30:00.000Z',
          'updatedAt': '2026-05-02T08:30:00.000Z',
          'itemCount': 3,
        },
      ];

      final defaultLocations = await repository.fetchLocations();
      expect(adapter.lastRequest?.path, '/api/v1/locations');
      expect(adapter.lastRequest?.queryParameters, isEmpty);
      expect(defaultLocations.single.itemCount, 3);

      await repository.fetchLocations(filterChildren: true);
      expect(adapter.lastRequest?.queryParameters, {'filterChildren': true});
    },
  );

  test(
    'createLocation posts backend field names to /api/v1/locations',
    () async {
      adapter.responseData = {
        'id': 'loc-1',
        'name': 'Kitchen',
        'description': 'Main floor',
        'parent': {'id': 'loc-0', 'name': 'Home'},
        'children': [],
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T08:30:00.000Z',
      };

      final created = await repository.createLocation(
        const LocationCreateInput(
          name: 'Kitchen',
          description: 'Main floor',
          parentId: 'loc-0',
        ),
      );

      expect(adapter.lastRequest?.path, '/api/v1/locations');
      expect(adapter.lastRequest?.body, {
        'name': 'Kitchen',
        'description': 'Main floor',
        'parentId': 'loc-0',
        'itemTypes': <String>[],
        'assignedModules': <String>[],
      });
      expect(created.parent?.id, 'loc-0');
    },
  );

  test(
    'updateLocation puts backend field names to /api/v1/locations/{id}',
    () async {
      adapter.responseData = {
        'id': 'loc-1',
        'name': 'Kitchen Updated',
        'description': 'Renamed',
        'children': [],
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-03T08:30:00.000Z',
      };

      await repository.updateLocation(
        'loc-1',
        const LocationUpdateInput(
          name: 'Kitchen Updated',
          description: 'Renamed',
        ),
      );

      expect(adapter.lastRequest?.path, '/api/v1/locations/loc-1');
      expect(adapter.lastRequest?.body, {
        'name': 'Kitchen Updated',
        'description': 'Renamed',
        'parentId': null,
        'itemTypes': <String>[],
        'assignedModules': <String>[],
      });
    },
  );

  test('deleteLocation calls /api/v1/locations/{id}', () async {
    adapter.responseData = null;

    await repository.deleteLocation('loc-9');

    expect(adapter.lastRequest?.path, '/api/v1/locations/loc-9');
    expect(adapter.lastRequest?.method, 'DELETE');
    expect(adapter.lastRequest?.queryParameters, isEmpty);
  });

  test('deleteLocation sends where the items go', () async {
    await repository.deleteLocation(
      'loc-9',
      items: LocationItemsOnDelete.moveToParent,
    );
    expect(adapter.lastRequest?.queryParameters, {'moveItemsTo': 'parent'});

    await repository.deleteLocation(
      'loc-9',
      items: LocationItemsOnDelete.trash,
    );
    expect(adapter.lastRequest?.queryParameters, {'force': true});
  });

  test('deleteLocation maps 409 location_has_items to its code', () async {
    adapter.statusCode = 409;
    adapter.responseData = {
      'error': 'location has items',
      'code': 'location_has_items',
    };

    await expectLater(
      repository.deleteLocation('loc-9'),
      throwsA(
        isA<AppException>().having((e) => e.code, 'code', 'location_has_items'),
      ),
    );
  });

  test(
    'updateLocation omits a null description (keeps the stored one)',
    () async {
      adapter.responseData = {
        'id': 'loc-1',
        'name': 'Kitchen',
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-03T08:30:00.000Z',
      };

      await repository.updateLocation(
        'loc-1',
        const LocationUpdateInput(name: 'Kitchen'),
      );

      expect(
        (adapter.lastRequest?.body as Map).containsKey('description'),
        isFalse,
      );
    },
  );

  test('getLocation reads live item counts (L7/L31)', () async {
    adapter.responseData = {
      'id': 'loc-1',
      'name': 'Garage',
      'createdAt': '2026-05-01T08:30:00.000Z',
      'updatedAt': '2026-05-03T08:30:00.000Z',
      'itemCount': 2,
      'itemCountRecursive': 5,
      'totalQuantity': 52,
    };

    final loc = await repository.getLocation('loc-1');

    expect(loc.itemCount, 2);
    expect(loc.itemCountRecursive, 5);
    expect(loc.totalQuantity, 52);
  });

  test('Dio failures map to AppException through repository guard', () async {
    final requestOptions = RequestOptions(path: '/api/v1/locations');
    adapter.throwError = DioException.connectionError(
      requestOptions: requestOptions,
      reason: 'offline',
    );

    expect(repository.fetchLocations(), throwsA(isA<AppException>()));
  });

  test(
    'fetchCatalog hits /api/v1/locations/catalog and parses both groups',
    () async {
      adapter.responseData = {
        'core': [
          {'key': 'food', 'label': 'Food'},
          {'key': 'supplies', 'label': 'Supplies'},
        ],
        'modules': [
          {
            'moduleId': '3d-printing',
            'name': '3D Printing',
            'types': [
              {'key': 'filament', 'label': 'Filament'},
            ],
          },
        ],
      };

      final catalog = await repository.fetchCatalog();

      expect(adapter.lastRequest?.path, '/api/v1/locations/catalog');
      expect(adapter.lastRequest?.method, 'GET');
      expect(catalog.core, hasLength(2));
      expect(catalog.core.first.key, 'food');
      expect(catalog.modules.single.moduleId, '3d-printing');
      expect(catalog.modules.single.types.single.key, 'filament');
    },
  );

  test(
    'createLocation posts itemTypes and assignedModules in the body',
    () async {
      adapter.responseData = {
        'id': 'loc-1',
        'name': 'Pantry',
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-01T08:30:00.000Z',
        'itemTypes': ['food'],
        'assignedModules': ['food'],
      };

      await repository.createLocation(
        const LocationCreateInput(
          name: 'Pantry',
          itemTypes: ['food'],
          assignedModules: ['food'],
        ),
      );

      expect(adapter.lastRequest?.path, '/api/v1/locations');
      expect(adapter.lastRequest?.body, {
        'name': 'Pantry',
        'description': '',
        'parentId': null,
        'itemTypes': ['food'],
        'assignedModules': ['food'],
      });
    },
  );

  test(
    'updateLocation puts itemTypes and assignedModules in the body',
    () async {
      adapter.responseData = {
        'id': 'loc-1',
        'name': 'Pantry',
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T08:30:00.000Z',
      };

      await repository.updateLocation(
        'loc-1',
        const LocationUpdateInput(
          name: 'Pantry',
          itemTypes: ['supplies'],
          assignedModules: ['inventory'],
        ),
      );

      expect(adapter.lastRequest?.path, '/api/v1/locations/loc-1');
      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.body, {
        'name': 'Pantry',
        'parentId': null,
        'itemTypes': ['supplies'],
        'assignedModules': ['inventory'],
      });
    },
  );

  test(
    'fetchLocations sends CSV itemTypes and assignedModules when set',
    () async {
      adapter.responseData = <Map<String, dynamic>>[];

      await repository.fetchLocations(
        itemTypes: ['food', 'supplies'],
        assignedModules: ['3d-printing'],
      );

      expect(adapter.lastRequest?.path, '/api/v1/locations');
      expect(adapter.lastRequest?.queryParameters, {
        'itemTypes': 'food,supplies',
        'assignedModules': '3d-printing',
      });
    },
  );

  test('fetchLocationTree sends CSV catalog filters when set', () async {
    adapter.responseData = <Map<String, dynamic>>[];

    await repository.fetchLocationTree(
      itemTypes: ['filament'],
      assignedModules: ['3d-printing'],
    );

    expect(adapter.lastRequest?.path, '/api/v1/locations/tree');
    expect(adapter.lastRequest?.queryParameters, {
      'withItems': true,
      'itemTypes': 'filament',
      'assignedModules': '3d-printing',
    });
  });

  test(
    'fetchLocationTree trusts the server-side catalog filter (L1)',
    () async {
      adapter.responseData = [
        {
          'id': 'pantry',
          'name': 'Pantry',
          'type': 'location',
          'itemTypes': ['food'],
        },
        {
          'id': 'closet',
          'name': 'Closet',
          'type': 'location',
          'itemTypes': ['clothing'],
        },
      ];

      final tree = await repository.fetchLocationTree(itemTypes: ['food']);

      // No second pass on the device: the server already filtered (and kept
      // ancestors of matches), so whatever it returns is shown.
      expect(tree.map((n) => n.id), ['pantry', 'closet']);
      expect(adapter.lastRequest?.queryParameters['itemTypes'], 'food');
    },
  );

  test(
    'updateFloorPlanMarkers PUTs fractions and returns the saved plan',
    () async {
      adapter.responseData = {
        'id': 'fp-1',
        'imagePath': 'p.png',
        'markers': '[]',
        'markerList': [
          {
            'id': 'm-1',
            'itemId': 'item-1',
            'x': 0.5,
            'y': 0.5,
            'label': 'Drill',
          },
        ],
        'markersVersion': 1,
      };
      final saved = await repository.updateFloorPlanMarkers('loc-1', const [
        FloorPlanMarker(
          id: 'm-1',
          x: 0.5,
          y: 0.5,
          itemId: 'item-1',
          itemName: 'Drill',
        ),
      ]);

      expect(adapter.lastRequest?.method, 'PUT');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/locations/loc-1/floor-plan/markers',
      );
      final body = adapter.lastRequest?.body as Map<String, dynamic>;
      expect(body['units'], 'fraction');
      final marker = (body['markers'] as List).single as Map<String, dynamic>;
      expect(marker, {
        'id': 'm-1',
        'itemId': 'item-1',
        'x': 0.5,
        'y': 0.5,
        'label': 'Drill',
      });
      expect(saved?.id, 'fp-1');
      expect(saved?.markers.single.itemName, 'Drill');
    },
  );

  test(
    'updateFloorPlanMarkers surfaces a 422 as ValidationException',
    () async {
      adapter.statusCode = 422;
      adapter.responseData = {'error': 'marker 0 has x above 1'};
      await expectLater(
        repository.updateFloorPlanMarkers('loc-1', const [
          FloorPlanMarker(id: 'm-1', x: 0.5, y: 0.5, itemId: 'item-1'),
        ]),
        throwsA(isA<ValidationException>()),
      );
    },
  );

  test('uploadFloorPlan maps failures to AppException', () async {
    final file = File(
      '${Directory.systemTemp.createTempSync('fp').path}/plan.png',
    )..writeAsBytesSync([0x89, 0x50, 0x4E, 0x47]);
    adapter.statusCode = 422;
    adapter.responseData = {'error': 'unsupported file type'};

    await expectLater(
      repository.uploadFloorPlan('loc-1', file.path, filename: 'plan.png'),
      throwsA(isA<ValidationException>()),
    );
    expect(adapter.lastRequest?.path, '/api/v1/locations/loc-1/floor-plan');
    final form = adapter.lastRequest?.body as FormData;
    expect(form.files.single.key, 'file');
    expect(form.files.single.value.filename, 'plan.png');
  });
}
