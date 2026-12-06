// Contract tests for Phase 5 repositories:
// Trips, Wishlist, Resale, Dedup.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_dedup_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';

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

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      GroupHeaderInterceptor(readGroupId: () => 'group-123'),
    );
  });

  group('WardrobeTripsRepository', () {
    late WardrobeTripsRepository repo;

    setUp(() {
      repo = WardrobeTripsRepository(dio);
    });

    test('fetchTrips hits GET /trips and parses envelope', () async {
      adapter.responseData = {
        'trips': [
          {
            'id': 'trip-1',
            'group_id': 'group-123',
            'destination': 'Rome',
            'start_date': '2026-08-01T00:00:00Z',
            'end_date': '2026-08-07T00:00:00Z',
            'luggage_capacity': 'medium',
            'laundry_available': true,
            'created_at': '2026-08-01T00:00:00Z',
            'updated_at': '2026-08-01T00:00:00Z',
          },
        ],
      };

      final response = await repo.fetchTrips();
      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/trips');
      expect(adapter.lastRequest?.headers['X-Tenant'], 'group-123');
      expect(response.trips.length, 1);
      expect(response.trips.first.destination, 'Rome');
    });

    test('createTrip hits POST /trips', () async {
      adapter.statusCode = 201;
      adapter.responseData = {
        'id': 'trip-2',
        'group_id': 'group-123',
        'destination': 'Kyoto',
        'start_date': '2026-10-01T00:00:00Z',
        'end_date': '2026-10-10T00:00:00Z',
        'luggage_capacity': 'large',
        'laundry_available': false,
        'created_at': '2026-10-01T00:00:00Z',
        'updated_at': '2026-10-01T00:00:00Z',
      };

      final trip = await repo.createTrip(
        WardrobeTripWriteRequest(
          destination: 'Kyoto',
          startDate: DateTime.utc(2026, 10, 1),
          endDate: DateTime.utc(2026, 10, 10),
          luggageCapacity: 'large',
          laundryAvailable: false,
        ),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/trips');
      expect(trip.id, 'trip-2');
      expect(trip.destination, 'Kyoto');
    });

    test('addPackItem hits POST /trips/{id}/items', () async {
      adapter.statusCode = 201;
      adapter.responseData = {
        'id': 'pack-1',
        'trip_id': 'trip-1',
        'item_id': 'item-10',
        'state': 'planned',
        'source': 'manual',
      };

      final packItem = await repo.addPackItem(
        'trip-1',
        const WardrobeAddPackItemRequest(itemId: 'item-10'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/trips/trip-1/items');
      expect(packItem.itemId, 'item-10');
    });

    test('evaluateWarnings hits POST /trips/{id}/warnings', () async {
      adapter.responseData = {
        'findings': [
          {
            'severity': 'warning',
            'rule_id': 'weather_mismatch',
            'subject_summary': 'Raincoat recommended',
            'explanation': 'Rain expected in destination',
          },
        ],
      };

      final response = await repo.evaluateWarnings('trip-1');
      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/trips/trip-1/warnings',
      );
      expect(response.findings.length, 1);
      expect(response.findings.first.ruleId, 'weather_mismatch');
    });
  });

  group('WardrobeWishlistRepository', () {
    late WardrobeWishlistRepository repo;

    setUp(() {
      repo = WardrobeWishlistRepository(dio);
    });

    test(
      'fetchWishlist hits GET /wishlist with include_fulfilled filter',
      () async {
        adapter.responseData = {
          'items': [
            {
              'id': 'wish-1',
              'group_id': 'group-123',
              'product': 'Cashmere Scarf',
              'target_price_minor': 8000,
              'currency': 'GBP',
              'priority': 'medium',
              'created_at': '2026-05-01T00:00:00Z',
              'updated_at': '2026-05-01T00:00:00Z',
            },
          ],
        };

        final response = await repo.fetchWishlist(includeFulfilled: true);
        expect(adapter.lastRequest?.method, 'GET');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/wishlist');
        expect(
          adapter.lastRequest?.queryParameters['include_fulfilled'],
          'true',
        );
        expect(response.items.length, 1);
        expect(response.items.first.product, 'Cashmere Scarf');
      },
    );

    test('markFulfilled hits POST /wishlist/{id}/fulfill', () async {
      adapter.responseData = {
        'id': 'wish-1',
        'group_id': 'group-123',
        'product': 'Cashmere Scarf',
        'source_fulfillment_item_id': 'item-55',
        'fulfilled_at': '2026-05-02T00:00:00Z',
        'created_at': '2026-05-01T00:00:00Z',
        'updated_at': '2026-05-02T00:00:00Z',
      };

      final item = await repo.markFulfilled(
        'wish-1',
        const WardrobeWishlistFulfillRequest(sourceItemId: 'item-55'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/wishlist/wish-1/fulfill',
      );
      expect(item.sourceFulfillmentItemId, 'item-55');
    });
  });

  group('WardrobeResaleRepository', () {
    late WardrobeResaleRepository repo;

    setUp(() {
      repo = WardrobeResaleRepository(dio);
    });

    test('fetchListing hits GET /items/{id}/resale', () async {
      adapter.responseData = {
        'listing': {
          'id': 'resale-1',
          'item_id': 'item-1',
          'group_id': 'group-123',
          'title': 'Silk Scarf',
          'platform': 'poshmark',
          'status': 'listed',
          'initial_asking_price_minor': 4500,
          'current_asking_price_minor': 4500,
          'min_price_minor': 3000,
          'created_at': '2026-05-01T00:00:00Z',
          'updated_at': '2026-05-01T00:00:00Z',
        },
        'price_history': [],
      };

      final response = await repo.fetchListing('item-1');
      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/resale');
      expect(response.listing?.platform, 'poshmark');
    });

    test('markSold returns warning when below floor and not forced', () async {
      adapter.responseData = {
        'listing': {
          'id': 'resale-1',
          'item_id': 'item-1',
          'group_id': 'group-123',
          'status': 'listed',
          'created_at': '2026-05-01T00:00:00Z',
          'updated_at': '2026-05-01T00:00:00Z',
        },
        'warnings': [
          {
            'code': 'below_floor',
            'message': 'Net proceeds below floor',
            'net_minor': 2500,
            'min_minor': 3000,
          },
        ],
      };

      final res = await repo.markSold(
        'item-1',
        const WardrobeResaleMarkSoldRequest(
          salePriceMinor: 3000,
          feesMinor: 500,
          forceSell: false,
        ),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/resale/sold',
      );
      expect(res.warnings.length, 1);
      expect(res.warnings.first.code, 'below_floor');
    });

    test(
      'exportPackage GETs the export route with shape + comma-joined photo_ids',
      () async {
        adapter.responseData = 'zip-bytes';

        final bytes = await repo.exportPackage(
          'item-1',
          shape: 'vinted',
          photoIds: ['photo-1', 'photo-2'],
        );

        expect(adapter.lastRequest?.method, 'GET');
        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/items/item-1/resale/export',
        );
        expect(adapter.lastRequest?.queryParameters, {
          'shape': 'vinted',
          'photo_ids': 'photo-1,photo-2',
        });
        expect(bytes, isNotEmpty);
      },
    );

    test('addPhoto posts photo_meta_id to the resale photos route', () async {
      adapter.responseData = {'added': true};

      await repo.addPhoto(
        'item-1',
        const WardrobeResaleAddPhotoRequest(photoMetaId: 'photo-1'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/resale/photos',
      );
      expect((adapter.lastRequest?.body as Map)['photo_meta_id'], 'photo-1');
    });

    test('removePhoto calls DELETE on the specific photo', () async {
      adapter.responseData = {'removed': true};

      await repo.removePhoto('item-1', 'photo-1');

      expect(adapter.lastRequest?.method, 'DELETE');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/resale/photos/photo-1',
      );
    });
  });

  group('WardrobeDedupRepository', () {
    late WardrobeDedupRepository repo;

    setUp(() {
      repo = WardrobeDedupRepository(dio);
    });

    test('compare hits POST /items/{id}/dedup/compare', () async {
      adapter.responseData = {
        'matches': [
          {
            'candidate_id': 'item-2',
            'candidate_name': 'Identical Jacket',
            'signal_kind': 'exact',
            'is_dismissed': false,
            'detected_at': '2026-05-01T00:00:00Z',
          },
        ],
      };

      final matches = await repo.compare(
        const WardrobeDedupCompareRequest(itemId: 'item-1'),
      );
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/dedup/compare');
      expect(matches.length, 1);
      expect(matches.first.signalKind, 'exact');
    });

    test('compare parses the live backend shape: a bare array of '
        'snake_case dedupsvc.Match rows (WR10)', () async {
      adapter.responseData = [
        {
          'signal_kind': 'exact',
          'candidate_id': 'item-2',
          'candidate_name': 'Identical Jacket',
          'evidence': [
            {
              'key': 'barcode',
              'canonical': '4006381333931',
              'on_source': '4006381333931',
              'on_match': '4006381333931',
            },
          ],
          'is_dismissed': true,
          'dismissed_at': '2026-05-02T00:00:00Z',
          'detected_at': '2026-05-03T00:00:00Z',
        },
      ];

      final matches = await repo.compare(
        const WardrobeDedupCompareRequest(
          itemId: 'item-1',
          barcode: '4006381333931',
        ),
      );

      expect(adapter.lastRequest?.body, {
        'item_id': 'item-1',
        'url': '',
        'product_code': '',
        'barcode': '4006381333931',
      });
      expect(matches.single.candidateId, 'item-2');
      expect(matches.single.candidateName, 'Identical Jacket');
      expect(matches.single.isDismissed, isTrue);
      expect(matches.single.dismissedAt, DateTime.utc(2026, 5, 2));
      expect(matches.single.evidence.single.key, 'barcode');
      expect(matches.single.evidence.single.onMatch, '4006381333931');
    });

    test('fetchFlagStatus hits GET /dedup/flag', () async {
      adapter.responseData = {
        'enabled': true,
        'qualifies_to_enable': true,
        'last_precision': 0.95,
      };

      final flag = await repo.fetchFlagStatus();
      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/dedup/flag');
      expect(flag.enabled, isTrue);
    });
  });
}
