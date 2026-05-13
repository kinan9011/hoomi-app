import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';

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
  late DashboardRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = DashboardRepository(dio);
  });

  test('fetchStatistics calls the group statistics endpoint', () async {
    adapter.responseData = {
      'totalUsers': 1,
      'totalItems': 8,
      'totalLocations': 3,
      'totalTags': 4,
      'totalItemPrice': 2500,
      'totalWithWarranty': 2,
    };

    final response = await repository.fetchStatistics();

    expect(adapter.lastRequest?.path, '/api/v1/groups/statistics');
    expect(response.totalItems, 8);
  });

  test('fetchRecentItems sends fixed page and createdAt ordering', () async {
    adapter.responseData = {
      'page': 1,
      'pageSize': 7,
      'total': 1,
      'items': [
        {
          'id': 'item-1',
          'assetId': 'A-100',
          'name': 'Lamp',
          'quantity': 1,
          'purchasePrice': 40,
          'insuranceValue': 45,
          'createdAt': '2026-05-01T08:30:00.000Z',
          'updatedAt': '2026-05-02T08:30:00.000Z',
        },
      ],
    };

    await repository.fetchRecentItems(pageSize: 7);

    expect(adapter.lastRequest?.path, '/api/v1/items');
    expect(adapter.lastRequest?.queryParameters, {
      'page': 1,
      'pageSize': 7,
      'orderBy': 'createdAt',
    });
  });

  test(
    'fetchMaintenanceAlerts uses scheduled filter and truncates longer results',
    () async {
      adapter.responseData = [
        {
          'id': 'm-1',
          'itemId': 'item-1',
          'itemName': 'Boiler',
          'name': 'Service',
          'scheduledDate': '2026-06-10T00:00:00.000Z',
        },
        {
          'id': 'm-2',
          'itemId': 'item-2',
          'itemName': 'Fridge',
          'name': 'Filter change',
          'scheduledDate': '2026-06-11T00:00:00.000Z',
        },
        {
          'id': 'm-3',
          'itemId': 'item-3',
          'itemName': 'HVAC',
          'name': 'Inspection',
          'scheduledDate': '2026-06-12T00:00:00.000Z',
        },
      ];

      final alerts = await repository.fetchMaintenanceAlerts(limit: 2);

      expect(adapter.lastRequest?.path, '/api/v1/maintenance');
      expect(adapter.lastRequest?.queryParameters, {'status': 'scheduled'});
      expect(alerts, hasLength(2));
    },
  );

  test(
    'Dio failures map to AppException through the repository guard',
    () async {
      final requestOptions = RequestOptions(path: '/api/v1/items');
      adapter.throwError = DioException.connectionError(
        requestOptions: requestOptions,
        reason: 'offline',
      );

      expect(repository.fetchRecentItems(), throwsA(isA<AppException>()));
    },
  );
}
