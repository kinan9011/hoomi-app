// Repository contract tests for WardrobeItemsRepository (items, location,
// media, search/saved-views, status/timeline, wear). Mirrors the pattern in
// test/features/locations/locations_repository_test.dart: a recording Dio
// HttpClientAdapter captures the outgoing request so we can assert method,
// full path, query/body shape, decoding, and error mapping without a real
// network call.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/core/time/device_time_zone.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_time_zone.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';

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

DioException _errorResponse(String path, int statusCode, Object? data) {
  final options = RequestOptions(path: path);
  return DioException(
    requestOptions: options,
    response: Response(
      requestOptions: options,
      statusCode: statusCode,
      data: data,
    ),
    type: DioExceptionType.badResponse,
  );
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late WardrobeItemsRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    // Group-header inheritance must flow through the real interceptor, not
    // a value the repository sets itself — see the anti-pattern guard.
    dio.interceptors.add(
      GroupHeaderInterceptor(readGroupId: () => 'group-123'),
    );
    repository = WardrobeItemsRepository(dio);
  });

  group('Items', () {
    test(
      'fetchItems hits GET /api/v1/wardrobe/items and decodes a bare array',
      () async {
        adapter.responseData = [
          {
            'id': 'item-1',
            'group_id': 'group-123',
            'name': 'Navy wool blazer',
            'attributes': {
              'wardrobe_type': 'clothing',
              'category': 'outerwear',
            },
          },
        ];

        final items = await repository.fetchItems();

        expect(adapter.lastRequest?.method, 'GET');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items');
        expect(adapter.lastRequest?.headers['X-Tenant'], 'group-123');
        expect(items, hasLength(1));
        expect(items.single.name, 'Navy wool blazer');
        expect(items.single.attributes.wardrobeType, 'clothing');
        expect(items.single.purchase, isNull);
      },
    );

    test(
      'fetchItem hits GET /api/v1/wardrobe/items/{id} and decodes purchase',
      () async {
        adapter.responseData = {
          'id': 'item-1',
          'group_id': 'group-123',
          'name': 'Navy wool blazer',
          'attributes': {'wardrobe_type': 'clothing'},
          'purchase': {
            'currency': 'USD',
            'return_status': 'none',
            'purchase_date': '2025-11-02',
            'price_minor': 42000,
          },
        };

        final item = await repository.fetchItem('item-1');

        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1');
        expect(item.purchase, isNotNull);
        expect(item.purchase!.priceMinor, 42000);
        expect(item.purchase!.purchaseDate, DateTime(2025, 11, 2));
      },
    );

    test(
      'createItem posts top-level wardrobe_type and full attributes',
      () async {
        adapter.responseData = {
          'id': 'item-1',
          'group_id': 'group-123',
          'name': 'Navy wool blazer',
          'attributes': {'wardrobe_type': 'clothing'},
        };

        await repository.createItem(
          const WardrobeItemWriteRequest(
            name: 'Navy wool blazer',
            wardrobeType: 'clothing',
            attributes: WardrobeItemAttributesInput(category: 'outerwear'),
          ),
        );

        expect(adapter.lastRequest?.method, 'POST');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items');
        final body = adapter.lastRequest?.body as Map<String, dynamic>;
        expect(body['wardrobe_type'], 'clothing');
        expect(body['name'], 'Navy wool blazer');
        expect((body['attributes'] as Map)['category'], 'outerwear');
        // wardrobe_type must NOT be nested under attributes on write.
        expect(
          (body['attributes'] as Map).containsKey('wardrobe_type'),
          isFalse,
        );
      },
    );

    test('updateItem puts to /items/{id}', () async {
      adapter.responseData = {
        'id': 'item-1',
        'group_id': 'group-123',
        'name': 'Renamed blazer',
        'attributes': {'wardrobe_type': 'clothing'},
      };

      await repository.updateItem(
        'item-1',
        const WardrobeItemWriteRequest(
          name: 'Renamed blazer',
          wardrobeType: 'clothing',
        ),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1');
    });

    test('deleteItem calls DELETE /items/{id}', () async {
      adapter.responseData = null;

      await repository.deleteItem('item-1');

      expect(adapter.lastRequest?.method, 'DELETE');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1');
    });

    test(
      'createItem 422 {error, fields} surfaces fieldErrors (WR17)',
      () async {
        adapter.throwError = _errorResponse('/api/v1/wardrobe/items', 422, {
          'error': 'Validation Error',
          'fields': {'name': 'item name is required'},
        });

        try {
          await repository.createItem(
            const WardrobeItemWriteRequest(name: '', wardrobeType: 'clothing'),
          );
          fail('expected a ValidationException');
        } on ValidationException catch (e) {
          expect(e.fieldErrors['name'], ['item name is required']);
        }
      },
    );

    test('updateItem with clearPurchase sends clear_purchase: true and no '
        'key otherwise (WR15)', () async {
      adapter.responseData = {
        'id': 'item-1',
        'group_id': 'g',
        'name': 'x',
        'attributes': {'wardrobe_type': 'clothing'},
      };
      await repository.updateItem(
        'item-1',
        const WardrobeItemWriteRequest(
          name: 'x',
          wardrobeType: 'clothing',
          clearPurchase: true,
        ),
      );
      expect((adapter.lastRequest?.body as Map)['clear_purchase'], true);

      await repository.updateItem(
        'item-1',
        const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
      );
      expect(
        (adapter.lastRequest?.body as Map).containsKey('clear_purchase'),
        isFalse,
      );
    });

    test('a purchase with cleared amounts sends explicit nulls (WR14)', () {
      final json = const WardrobeItemWriteRequest(
        name: 'x',
        wardrobeType: 'clothing',
        purchase: WardrobeItemPurchaseInput(currency: 'EUR'),
      ).toJson();
      final purchase = json['purchase'] as Map<String, dynamic>;
      expect(purchase.containsKey('price_minor'), isTrue);
      expect(purchase['price_minor'], isNull);
      expect(purchase['purchase_date'], isNull);
    });

    test(
      'fetchItem on a soft-deleted item is a NotFoundException (WR16)',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/items/deleted-item',
          404,
          {'error': 'not found'},
        );

        await expectLater(
          repository.fetchItem('deleted-item'),
          throwsA(isA<NotFoundException>()),
        );
      },
    );

    test(
      'a plain {"error": "..."} body without a field array stays a plain ValidationException',
      () async {
        adapter.throwError = _errorResponse('/api/v1/wardrobe/items', 422, {
          'error': 'invalid long-tail key for wardrobe_type',
        });

        try {
          await repository.createItem(
            const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
          );
          fail('expected a ValidationException');
        } on ValidationException catch (e) {
          expect(e.fieldErrors, isEmpty);
          expect(e.message, 'invalid long-tail key for wardrobe_type');
        }
      },
    );
  });

  group('Location', () {
    test(
      'fetchItemLocation decodes the not-yet-placed shape (placed:false)',
      () async {
        adapter.responseData = {
          'wardrobe_profile_id': 'profile-1',
          'placed': false,
        };

        final location = await repository.fetchItemLocation('item-1');

        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/items/item-1/location',
        );
        expect(location.placed, isFalse);
        expect(location.wardrobeProfileId, 'profile-1');
        expect(location.pseudoLocation, isNull);
      },
    );

    test(
      'fetchItemLocation defaults placed to true when the key is absent',
      () async {
        adapter.responseData = {
          'wardrobe_profile_id': 'profile-1',
          'pseudo_location': 'none',
          'moved_at': '2026-02-20T14:00:00Z',
        };

        final location = await repository.fetchItemLocation('item-1');

        expect(location.placed, isTrue);
        expect(location.movedAt, DateTime.parse('2026-02-20T14:00:00Z'));
      },
    );

    test('moveItem posts to /items/{id}/move', () async {
      adapter.responseData = {
        'wardrobe_profile_id': 'profile-1',
        'pseudo_location': 'laundry_basket',
        'moved_at': '2026-02-20T14:00:00Z',
      };

      await repository.moveItem(
        'item-1',
        const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/move');
      expect(
        (adapter.lastRequest?.body as Map)['pseudo_location'],
        'laundry_basket',
      );
    });

    test('fetchUnknownLocations hits GET /locations/unknown', () async {
      adapter.responseData = {
        'profile_ids': ['profile-1', 'profile-2'],
      };

      final result = await repository.fetchUnknownLocations();

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/locations/unknown');
      expect(result.profileIds, ['profile-1', 'profile-2']);
    });
  });

  group('Media', () {
    test('fetchPhotos decodes the {"photos": [...]} envelope', () async {
      adapter.responseData = {
        'photos': [
          {
            'id': 'photo-1',
            'attachment_id': 'attach-1',
            'photo_type': 'front',
            'is_cover': true,
          },
        ],
      };

      final result = await repository.fetchPhotos('item-1');

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/photos');
      expect(result.photos.single.isCover, isTrue);
      expect(result.photos.single.exportable, isTrue);
    });

    test(
      'uploadPhoto posts multipart FormData to /items/{id}/photos',
      () async {
        adapter.responseData = {
          'id': 'photo-1',
          'attachment_id': 'attach-1',
          'photo_type': 'front',
        };

        final formData = FormData.fromMap({
          'file': MultipartFile.fromBytes([1, 2, 3], filename: 'front.jpg'),
        });

        final photo = await repository.uploadPhoto('item-1', formData);

        expect(adapter.lastRequest?.method, 'POST');
        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/items/item-1/photos',
        );
        expect(adapter.lastRequest?.body, isA<FormData>());
        expect(photo.id, 'photo-1');
      },
    );

    test('patchPhoto patches /items/{id}/photos/{photoID}', () async {
      adapter.responseData = {
        'id': 'photo-1',
        'attachment_id': 'attach-1',
        'photo_type': 'back',
      };

      await repository.patchPhoto(
        'item-1',
        'photo-1',
        const WardrobePhotoPatchRequest(photoType: 'back'),
      );

      expect(adapter.lastRequest?.method, 'PATCH');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/photos/photo-1',
      );
    });

    test('deletePhoto calls DELETE /items/{id}/photos/{photoID}', () async {
      adapter.responseData = null;
      await repository.deletePhoto('item-1', 'photo-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/photos/photo-1',
      );
    });

    test('deletePhoto referenced-by-purchase 409 maps to ConflictException '
        '(media.md status quirk)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/photos/photo-1',
        409,
        {'error': 'this photo is referenced by a purchase record'},
      );

      await expectLater(
        repository.deletePhoto('item-1', 'photo-1'),
        throwsA(isA<ConflictException>()),
      );
    });

    test(
      'saveCutout posts multipart to the cutout sub-route (204 empty body)',
      () async {
        adapter.responseData = null;
        final formData = FormData.fromMap({
          'file': MultipartFile.fromBytes([1, 2, 3], filename: 'cutout.png'),
        });

        await repository.saveCutout('item-1', 'photo-1', formData);

        expect(adapter.lastRequest?.method, 'POST');
        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/items/item-1/photos/photo-1/cutout',
        );
      },
    );

    test('discardCutout calls DELETE on the cutout sub-route', () async {
      adapter.responseData = null;
      await repository.discardCutout('item-1', 'photo-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/photos/photo-1/cutout',
      );
    });
  });

  group('Search + saved views', () {
    test(
      'search posts the request body and decodes hits + next_cursor',
      () async {
        adapter.responseData = {
          'hits': [
            {'item_id': 'item-1', 'name': 'Blazer', 'score': 0.92},
          ],
          'next_cursor': 'eyJpIjoiaXRlbS0xIn0',
        };

        final result = await repository.search(
          const WardrobeSearchRequest(query: 'blazer', limit: 25),
        );

        expect(adapter.lastRequest?.method, 'POST');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/search');
        expect((adapter.lastRequest?.body as Map)['query'], 'blazer');
        expect(result.hits.single.itemId, 'item-1');
        expect(result.nextCursor, 'eyJpIjoiaXRlbS0xIn0');
      },
    );

    test(
      'fetchCoverUrls maps item ids to cover_url from an unfiltered search',
      () async {
        adapter.responseData = {
          'hits': [
            {
              'item_id': 'item-1',
              'name': 'Blazer',
              'cover_url': '/api/v1/items/item-1/attachments/att-1',
            },
            {'item_id': 'item-2', 'name': 'No photo'},
          ],
        };

        final covers = await repository.fetchCoverUrls();

        expect(adapter.lastRequest?.method, 'POST');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/search');
        expect(adapter.lastRequest?.body, {'limit': 200});
        expect(covers, {'item-1': '/api/v1/items/item-1/attachments/att-1'});
      },
    );

    test('fetchCoverUrls follows next_cursor up to maxPages', () async {
      adapter.responseData = {
        'hits': [
          {'item_id': 'item-1', 'name': 'Blazer', 'cover_url': '/c/1'},
        ],
        'next_cursor': 'page-2',
      };

      final covers = await repository.fetchCoverUrls(maxPages: 2);

      expect(adapter.lastRequest?.body, {'limit': 200, 'cursor': 'page-2'});
      expect(covers, {'item-1': '/c/1'});
    });

    test('fetchSavedViews decodes a bare array', () async {
      adapter.responseData = [
        {
          'id': 'view-1',
          'user_id': 'user-1',
          'group_id': 'group-1',
          'name': 'Machine washable',
          'filter_spec': {'wash_temp': 'wash_30'},
        },
      ];

      final views = await repository.fetchSavedViews();

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/saved-views');
      expect(views.single.filterSpec['wash_temp'], 'wash_30');
    });

    test('createSavedView posts to /saved-views', () async {
      adapter.responseData = {
        'id': 'view-1',
        'user_id': 'user-1',
        'group_id': 'group-1',
        'name': 'Machine washable',
      };

      await repository.createSavedView(
        const WardrobeSavedViewCreateRequest(name: 'Machine washable'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/saved-views');
    });

    test('updateSavedView is a partial patch (only sent fields)', () async {
      adapter.responseData = {
        'id': 'view-1',
        'user_id': 'user-1',
        'group_id': 'group-1',
        'name': 'Renamed',
      };

      await repository.updateSavedView(
        'view-1',
        const WardrobeSavedViewUpdateRequest(name: 'Renamed'),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      final body = adapter.lastRequest?.body as Map<String, dynamic>;
      expect(body['name'], 'Renamed');
      expect(body['icon'], isNull);
    });

    test('deleteSavedView calls DELETE', () async {
      adapter.responseData = null;
      await repository.deleteSavedView('view-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/saved-views/view-1');
    });

    test('reorderSavedViews posts {"ids": [...]}', () async {
      adapter.responseData = null;
      await repository.reorderSavedViews(['view-2', 'view-1']);
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/saved-views/reorder');
      expect((adapter.lastRequest?.body as Map)['ids'], ['view-2', 'view-1']);
    });

    test('pinSavedView posts {"pinned": true}', () async {
      adapter.responseData = null;
      await repository.pinSavedView('view-1', true);
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/saved-views/view-1/pin',
      );
      expect((adapter.lastRequest?.body as Map)['pinned'], true);
    });

    test(
      'applySavedView posts to /saved-views/{id}/apply and decodes a search response',
      () async {
        adapter.responseData = {'hits': []};
        final result = await repository.applySavedView('view-1');
        expect(adapter.lastRequest?.method, 'POST');
        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/saved-views/view-1/apply',
        );
        expect(result.hits, isEmpty);
      },
    );

    test('saved-view errors keep their status: 404 unknown view, 409 pin '
        'limit (WR8)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/saved-views/view-1',
        404,
        {'error': 'saved view not found'},
      );
      await expectLater(
        repository.updateSavedView(
          'view-1',
          const WardrobeSavedViewUpdateRequest(name: 'x'),
        ),
        throwsA(isA<NotFoundException>()),
      );

      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/saved-views/view-1/pin',
        409,
        {'error': 'pin limit reached'},
      );
      await expectLater(
        repository.pinSavedView('view-1', true),
        throwsA(isA<ConflictException>()),
      );
    });
  });

  group('Status / timeline', () {
    test(
      'fetchTimeline sends optional query params only when provided',
      () async {
        adapter.responseData = {
          'events': [],
          'current_status': 'owned',
          'valid_next_statuses': ['in_use', 'archived'],
        };

        await repository.fetchTimeline('item-1');
        expect(adapter.lastRequest?.queryParameters, isEmpty);

        await repository.fetchTimeline('item-1', status: 'owned', limit: 10);
        expect(adapter.lastRequest?.queryParameters, {
          'status': 'owned',
          'limit': 10,
        });
      },
    );

    test('changeStatus posts and decodes the nested timeline', () async {
      adapter.responseData = {
        'event': {
          'id': 'evt-1',
          'group_id': 'g',
          'item_id': 'item-1',
          'wardrobe_profile_id': 'p',
          'status': 'in_use',
          'previous_status': 'owned',
          'source': 'manual',
          'transitioned_at': '2026-08-04T12:01:00Z',
        },
        'previous_status': 'owned',
        'timeline': {
          'events': [],
          'current_status': 'in_use',
          'valid_next_statuses': [],
        },
      };

      final result = await repository.changeStatus(
        'item-1',
        const WardrobeStatusChangeRequest(newStatus: 'in_use'),
      );

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/status');
      expect(result.event.status, 'in_use');
      expect(result.timeline.currentStatus, 'in_use');
    });

    test('changeStatus no-op transition (422) maps to ValidationException '
        '(status_timeline.md)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/status',
        422,
        {'error': 'lifecycle: no-op transition "owned" -> "owned"'},
      );

      await expectLater(
        repository.changeStatus(
          'item-1',
          const WardrobeStatusChangeRequest(newStatus: 'owned'),
        ),
        throwsA(isA<ValidationException>()),
      );
    });
  });

  group('Wear + cost-per-wear', () {
    test('logWear returns a full event on 201', () async {
      adapter.statusCode = 201;
      adapter.responseData = {
        'id': 'wear-1',
        'wardrobe_profile_id': 'p',
        'worn_on': '2026-08-04T09:00:00Z',
        'kind': 'manual',
      };

      final result = await repository.logWear(
        'item-1',
        const WardrobeWearRequest(occasion: 'work'),
      );

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/wear');
      expect(result.idempotent, isFalse);
      expect(result.event, isNotNull);
      expect(result.event!.id, 'wear-1');
    });

    test(
      'logWear returns idempotent:true with no event on 200 passive-wear branch',
      () async {
        adapter.statusCode = 200;
        adapter.responseData = {'idempotent': true};

        final result = await repository.logWear(
          'item-1',
          const WardrobeWearRequest(),
        );

        expect(result.idempotent, isTrue);
        expect(result.event, isNull);
      },
    );

    test('fetchTodayCount 404 (item not in group) maps to NotFoundException '
        '(wear.md 404-vs-422 inconsistency, today-count branch)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/wear/today-count',
        404,
        {'error': 'not found'},
      );

      await expectLater(
        repository.fetchTodayCount('item-1'),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('logWear for the analogous "item not in group" condition surfaces as '
        '422 instead (wear.md 404-vs-422 inconsistency, wear/status branch) '
        '— repository must not assume one convention app-wide', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/wear',
        422,
        {'error': 'wearsvc: profile not found'},
      );

      await expectLater(
        repository.logWear('item-1', const WardrobeWearRequest()),
        throwsA(isA<ValidationException>()),
      );
    });

    test('fetchToday hits GET /wear/today with the local date and device tz '
        'and reads worn_today_count (WR3)', () async {
      adapter.responseData = {
        'items': [
          {
            'profile_id': 'p1',
            'item_id': 'i1',
            'name': 'Blazer',
            'times_worn': 4,
            'worn_today_count': 2,
          },
          {'profile_id': 'p2', 'item_id': 'i2', 'name': 'Scarf'},
        ],
      };
      final now = DateTime.now();
      final today = await repository.fetchToday(now: now);
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/wear/today');
      final tz = wardrobeTzParam(now);
      final ymd =
          '${now.year.toString().padLeft(4, '0')}-'
          '${now.month.toString().padLeft(2, '0')}-'
          '${now.day.toString().padLeft(2, '0')}';
      expect(adapter.lastRequest?.queryParameters, {'today': ymd, 'tz': ?tz});
      if (tz != null) {
        expect(today.items.first.wornTodayCount, 2);
        expect(today.wornTodayTotal, 1);
      }
    });

    test('wardrobeTzParam prefers the device IANA zone', () {
      DeviceTimeZone.debugName = 'Asia/Kolkata';
      addTearDown(() => DeviceTimeZone.debugName = null);
      expect(wardrobeTzParam(DateTime(2026, 10, 13)), 'Asia/Kolkata');
    });

    test('wardrobeTzForOffset maps whole-hour offsets to Etc zones', () {
      expect(wardrobeTzForOffset(Duration.zero), 'UTC');
      expect(wardrobeTzForOffset(const Duration(hours: 2)), 'Etc/GMT-2');
      expect(wardrobeTzForOffset(const Duration(hours: -5)), 'Etc/GMT+5');
      expect(
        wardrobeTzForOffset(const Duration(hours: 5, minutes: 30)),
        isNull,
      );
    });

    test('rebuildStats decodes the stats ARRAY envelope', () async {
      adapter.responseData = {
        'stats': [
          {'profile_id': 'p1', 'times_worn': 12, 'cost_per_wear_minor': 3500},
        ],
      };

      final result = await repository.rebuildStats();

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/wear/rebuild');
      expect(result.stats.single.costPerWearMinor, 3500);
    });

    test('fetchCostPerWearDashboard sends sort/order query params', () async {
      adapter.responseData = {
        'headline': {'total_items': 1, 'total_wears': 1},
        'rows': [],
        'coverage': {'logged_fraction': 0.5},
      };

      await repository.fetchCostPerWearDashboard(sort: 'name', order: 'asc');

      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/dashboard/cost-per-wear',
      );
      expect(adapter.lastRequest?.queryParameters, {
        'sort': 'name',
        'order': 'asc',
      });
    });
  });

  group('Bulk operations (Wave 5)', () {
    test('bulk posts op/item_ids/args and decodes applied/skipped', () async {
      adapter.responseData = {
        'applied': ['item-1'],
        'skipped': [
          {'item_id': 'item-2', 'reason': 'not found or deleted'},
        ],
        'errors': <Map<String, dynamic>>[],
      };

      final result = await repository.bulk(
        const WardrobeBulkRequest(
          op: 'move',
          itemIds: ['item-1', 'item-2'],
          args: {
            'move': {'pseudo_location': 'laundry_basket'},
          },
        ),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/bulk');
      final body = adapter.lastRequest?.body as Map<String, dynamic>;
      expect(body['op'], 'move');
      expect(body['item_ids'], ['item-1', 'item-2']);
      expect(result.applied, ['item-1']);
      expect(result.skipped.single.itemId, 'item-2');
    });

    test('undoBulk posts to /bulk/{undoID}/undo', () async {
      adapter.responseData = {
        'applied': ['item-1'],
        'skipped': <Map<String, dynamic>>[],
        'errors': <Map<String, dynamic>>[],
      };

      await repository.undoBulk('undo-1');

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/bulk/undo-1/undo');
    });
  });

  group('Style profile (Wave 5)', () {
    test('fetchStyleProfile hits GET /style-profile', () async {
      adapter.responseData = {
        'profile': <String, dynamic>{},
        'schema_version': '1.0.0',
        'empty': true,
      };

      final response = await repository.fetchStyleProfile();

      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/style-profile');
      expect(response.empty, isTrue);
    });

    test('recomputeStyleProfile POSTs /style-profile/recompute', () async {
      adapter.responseData = {
        'profile': {
          'counts': {
            'by_category': {'outerwear': 5},
          },
        },
        'schema_version': '1.0.0',
        'empty': false,
      };

      final response = await repository.recomputeStyleProfile();

      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/style-profile/recompute',
      );
      expect(response.empty, isFalse);
    });
  });

  test(
    'a cancellation DioException is rethrown, never mapped to AppException',
    () {
      final options = RequestOptions(path: '/api/v1/wardrobe/items');
      adapter.throwError = DioException(
        requestOptions: options,
        type: DioExceptionType.cancel,
      );

      expect(repository.fetchItems(), throwsA(isA<DioException>()));
    },
  );
}
