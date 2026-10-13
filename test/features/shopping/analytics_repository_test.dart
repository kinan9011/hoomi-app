import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_repository.dart';

/// Records the request and answers with a canned JSON body.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.body);

  final int status;
  final Object body;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

(ShoppingAnalyticsRepository, _FakeAdapter) _repo(int status, Object body) {
  final adapter = _FakeAdapter(status, body);
  final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
    ..httpClientAdapter = adapter;
  return (ShoppingAnalyticsRepository(dio), adapter);
}

void main() {
  test('spending hits /api/v1/shopping/analytics/spending with period and '
      'months and parses the backend shape', () async {
    final (repo, adapter) = _repo(200, {
      'totals': [
        {'period': '2026-10', 'total': 1250, 'itemCount': 3},
      ],
      'byStore': [
        {'storeName': 'Unknown', 'total': 0},
        {'storeId': 's1', 'storeName': 'Aldi', 'total': 900},
      ],
      'topItems': [
        {'name': 'Milk', 'total': 300, 'count': 4},
      ],
    });

    final result = await repo.fetchSpending(period: 'week', months: 3);

    expect(adapter.last!.uri.path, '/api/v1/shopping/analytics/spending');
    expect(adapter.last!.uri.queryParameters, {
      'period': 'week',
      'months': '3',
    });
    expect(result.totals.single.total, 1250);
    expect(result.totals.single.itemCount, 3);
    expect(result.byStore.first.storeId, isNull);
    expect(result.byStore.last.storeId, 's1');
    expect(result.topItems.single.count, 4);
  });

  test('frequency and seasonal send limit / month', () async {
    final (freqRepo, freqAdapter) = _repo(200, {
      'items': [
        {
          'name': 'Bread',
          'avgDaysBetween': 7,
          'purchaseCount': 5,
          'lastPurchased': '2026-10-01T10:00:00Z',
          'predictedNext': '2026-10-08T10:00:00Z',
        },
      ],
    });
    final freq = await freqRepo.fetchFrequency(limit: 20);
    expect(freqAdapter.last!.uri.path, '/api/v1/shopping/analytics/frequency');
    expect(freqAdapter.last!.uri.queryParameters, {'limit': '20'});
    expect(freq.items.single.avgDaysBetween, 7);
    expect(freq.items.single.predictedNext, DateTime.utc(2026, 10, 8, 10));

    final (seasonRepo, seasonAdapter) = _repo(200, {
      'suggestions': [
        {
          'name': 'Pumpkin',
          'lastBought': '2025-10-12T00:00:00Z',
          'yearsBought': 2,
        },
      ],
    });
    final seasonal = await seasonRepo.fetchSeasonal(month: 10);
    expect(seasonAdapter.last!.uri.path, '/api/v1/shopping/analytics/seasonal');
    expect(seasonAdapter.last!.uri.queryParameters, {'month': '10'});
    expect(seasonal.suggestions.single.yearsBought, 2);
  });

  test('server errors surface instead of being masked as "no data"', () async {
    final (repo, _) = _repo(500, {'error': 'boom'});
    await expectLater(repo.fetchSpending(), throwsA(isA<AppException>()));
  });
}
