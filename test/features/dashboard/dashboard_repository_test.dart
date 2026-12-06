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

  test('fetchMaintenanceAlerts sends status and limit to the server', () async {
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
    ];

    final alerts = await repository.fetchMaintenanceAlerts(limit: 2);

    expect(adapter.lastRequest?.path, '/api/v1/maintenance');
    expect(adapter.lastRequest?.queryParameters, {
      'status': 'scheduled',
      'limit': 2,
    });
    expect(alerts.map((a) => a.id), ['m-1', 'm-2']);
  });

  test(
    'fetchMaintenanceAlerts keeps server order and parses undated entries',
    () async {
      // The server sorts undated entries last (D1).
      adapter.responseData = [
        {
          'id': 'soon',
          'itemId': 'item-1',
          'itemName': 'Boiler',
          'name': 'Service',
          'scheduledDate': '2026-06-10',
          'completedDate': '',
          'cost': '149.5',
        },
        {
          'id': 'late',
          'itemId': 'item-2',
          'itemName': 'Fridge',
          'name': 'Filter change',
          'scheduledDate': '2026-06-11',
          'completedDate': '',
          'cost': '12.50',
        },
        {
          'id': 'undated',
          'itemId': 'item-0',
          'itemName': 'Shelf',
          'name': 'Tighten',
          'scheduledDate': '',
          'completedDate': '',
          'description': '',
          'cost': '0',
          'recurringIntervalDays': 0,
        },
      ];

      final all = await repository.fetchMaintenanceAlerts(
        limit: DashboardRepository.maxMaintenanceAlerts,
      );
      expect(all.map((a) => a.id), ['soon', 'late', 'undated']);
      expect(all[1].cost, 12.5);
      expect(all.first.completedDate, isNull);
      expect(all.last.scheduledDate, isNull);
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
