import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/location_catalog_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';

class _RecordingAdapter implements HttpClientAdapter {
  Object? responseData;
  DioException? throwError;
  int callCount = 0;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    callCount += 1;
    if (throwError != null) {
      throw throwError!;
    }
    final payload = responseData == null ? '' : jsonEncode(responseData);
    return ResponseBody.fromString(
      payload,
      200,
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
  late LocationCatalogController controller;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = LocationsRepository(dio);
    controller = LocationCatalogController(repository: repository);
  });

  test('load() fetches the catalog and exposes core + modules', () async {
    adapter.responseData = {
      'core': [
        {'key': 'food', 'label': 'Food'},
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

    await controller.load();

    expect(controller.state.loaded, isTrue);
    expect(controller.state.catalog.core.single.key, 'food');
    expect(controller.state.catalog.modules.single.moduleId, '3d-printing');
    expect(controller.state.error, isNull);
  });

  test('load() degrades to empty catalog on failure (no throw)', () async {
    adapter.throwError = DioException.connectionError(
      requestOptions: RequestOptions(path: '/api/v1/locations/catalog'),
      reason: 'offline',
    );

    await controller.load();

    expect(controller.state.loaded, isTrue);
    expect(controller.state.catalog.core, isEmpty);
    expect(controller.state.catalog.modules, isEmpty);
    expect(controller.state.error, isNotNull);
  });

  test('loadIfNeeded() only loads once on repeated calls', () async {
    adapter.responseData = {
      'core': const <Map<String, dynamic>>[],
      'modules': const <Map<String, dynamic>>[],
    };
    adapter.callCount = 0;

    await controller.loadIfNeeded();
    await controller.loadIfNeeded();
    await controller.loadIfNeeded();

    expect(adapter.callCount, 1);
  });

  test('refresh() re-fetches even after a successful load', () async {
    adapter.responseData = {
      'core': const <Map<String, dynamic>>[],
      'modules': const <Map<String, dynamic>>[],
    };
    adapter.callCount = 0;

    await controller.loadIfNeeded();
    await controller.refresh();

    expect(adapter.callCount, 2);
  });
}
