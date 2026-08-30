// Repository contract tests for WardrobeLifecycleRepository (care/wash/
// damage notes, lending/borrowing).

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';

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
  late WardrobeLifecycleRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      GroupHeaderInterceptor(readGroupId: () => 'group-123'),
    );
    repository = WardrobeLifecycleRepository(dio);
  });

  group('Care', () {
    test('fetchCare hits GET /items/{id}/care', () async {
      adapter.responseData = {
        'id': 'care-1',
        'created_at': '2026-01-05T09:00:00Z',
        'updated_at': '2026-02-01T10:15:00Z',
        'group_id': 'g',
        'item_id': 'item-1',
        'wash_temp': 'wash_30',
        'times_washed': 3,
      };

      final care = await repository.fetchCare('item-1');

      expect(adapter.lastRequest?.method, 'GET');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/care');
      expect(adapter.lastRequest?.headers['X-Group-Id'], 'group-123');
      expect(care.washTemp, 'wash_30');
      expect(care.timesWashed, 3);
    });

    test('fetchCare 404 (no care row yet) maps to NotFoundException, not a '
        'hard error', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/care',
        404,
        {'error': 'caresvc: care record not found'},
      );

      await expectLater(
        repository.fetchCare('item-1'),
        throwsA(isA<NotFoundException>()),
      );
    });

    test(
      'putCare invalid enum surfaces as 422, not 400 (care.md behavior)',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/items/item-1/care',
          422,
          {'error': 'caresvc: invalid wash_temp "warm"'},
        );

        await expectLater(
          repository.putCare(
            'item-1',
            const WardrobeCareUpdateRequest(washTemp: 'warm'),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('putCare puts to /items/{id}/care (upsert)', () async {
      adapter.responseData = {
        'id': 'care-1',
        'created_at': '2026-01-05T09:00:00Z',
        'updated_at': '2026-02-01T10:15:00Z',
        'group_id': 'g',
        'item_id': 'item-1',
        'times_washed': 0,
      };

      await repository.putCare(
        'item-1',
        const WardrobeCareUpdateRequest(washTemp: 'wash_30'),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      expect((adapter.lastRequest?.body as Map)['wash_temp'], 'wash_30');
    });

    test('logWash posts to /items/{id}/wash', () async {
      adapter.responseData = {
        'id': 'wash-1',
        'created_at': '2026-02-01T10:00:00Z',
        'updated_at': '2026-02-01T10:00:00Z',
        'group_id': 'g',
        'item_id': 'item-1',
        'wardrobe_care_id': 'care-1',
        'washed_at': '2026-02-01T10:00:00Z',
      };

      final event = await repository.logWash(
        'item-1',
        const WardrobeWashEventCreateRequest(notes: 'Cold wash'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/wash');
      expect(event.wardrobeCareId, 'care-1');
    });

    test(
      'logWash 422 when no care row exists yet (care.md — no auto-create)',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/items/item-1/wash',
          422,
          {'error': 'caresvc: care row required before logging a wash'},
        );

        await expectLater(
          repository.logWash('item-1', const WardrobeWashEventCreateRequest()),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('fetchWashEvents decodes the {"events": [...]} envelope', () async {
      adapter.responseData = {'events': []};
      await repository.fetchWashEvents('item-1');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/wash');
    });

    test('logDamageNote posts to /items/{id}/damage-notes', () async {
      adapter.responseData = {
        'id': 'note-1',
        'created_at': '2026-02-10T08:30:00Z',
        'updated_at': '2026-02-10T08:30:00Z',
        'group_id': 'g',
        'item_id': 'item-1',
        'note': 'Small tear',
        'noted_at': '2026-02-10T08:30:00Z',
      };

      await repository.logDamageNote(
        'item-1',
        const WardrobeDamageNoteCreateRequest(note: 'Small tear'),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/damage-notes',
      );
    });

    test('fetchDamageNotes decodes the {"notes": [...]} envelope', () async {
      adapter.responseData = {'notes': []};
      await repository.fetchDamageNotes('item-1');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/items/item-1/damage-notes',
      );
    });

    test('searchCare sends only the provided filter query params', () async {
      adapter.responseData = {'item_ids': []};

      await repository.searchCare(washTemp: 'wash_30');

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/care/search');
      expect(adapter.lastRequest?.queryParameters, {'wash_temp': 'wash_30'});
    });
  });

  group('Lending (out)', () {
    test(
      'lendOut posts to /items/{id}/lend and decodes the nested detail',
      () async {
        adapter.statusCode = 201;
        adapter.responseData = {
          'detail': {
            'id': 'lend-1',
            'created_at': '2026-02-15T12:00:00Z',
            'updated_at': '2026-02-15T12:00:00Z',
            'group_id': 'g',
            'item_id': 'item-1',
            'host_lending_record_id': 'host-1',
          },
          'host_record_id': 'host-1',
        };

        final result = await repository.lendOut(
          'item-1',
          WardrobeLendOutRequest(dueBack: DateTime.utc(2026, 3, 1)),
        );

        expect(adapter.lastRequest?.method, 'POST');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/lend');
        expect(result.detail.hostLendingRecordId, 'host-1');
        expect(result.hostRecordId, 'host-1');
      },
    );

    test('lendOut already-lent conflict maps to ConflictException (409, the '
        'one 409 in this capability)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/items/item-1/lend',
        409,
        {'error': 'lendsvc: item is already lent out'},
      );

      await expectLater(
        repository.lendOut(
          'item-1',
          WardrobeLendOutRequest(dueBack: DateTime.utc(2026, 3, 1)),
        ),
        throwsA(isA<ConflictException>()),
      );
    });

    test(
      'returnLent for a genuinely nonexistent lendingDetailId surfaces as '
      '422, not 404 (lending.md blocker) — must not assume 404 semantics',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/items/item-1/lend/return',
          422,
          {'error': 'lendsvc: detail does not belong to item'},
        );

        await expectLater(
          repository.returnLent(
            'item-1',
            const WardrobeLendReturnRequest(
              lendingDetailId: 'missing',
              hostRecordId: 'host-1',
            ),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('fetchActiveLendings hits GET /lending/active', () async {
      adapter.responseData = {'lendings': []};
      await repository.fetchActiveLendings();
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/lending/active');
    });
  });

  group('Borrowing (in)', () {
    test('createBorrowing posts to /borrowing with no path id', () async {
      adapter.statusCode = 201;
      adapter.responseData = {
        'id': 'borrow-1',
        'created_at': '2026-03-01T09:00:00Z',
        'updated_at': '2026-03-01T09:00:00Z',
        'group_id': 'g',
        'lender_name': 'Alex Rivera',
        'borrowed_at': '2026-03-01T09:00:00Z',
        'due_back_at': '2026-03-15T09:00:00Z',
        'description': 'Black leather jacket',
      };

      final record = await repository.createBorrowing(
        WardrobeBorrowRequest(
          lenderName: 'Alex Rivera',
          dueBackAt: DateTime.utc(2026, 3, 15, 9),
          description: 'Black leather jacket',
        ),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/borrowing');
      expect(record.lenderName, 'Alex Rivera');
    });

    test('returnBorrowing for a genuinely nonexistent id surfaces as 422, not '
        '404 (same caveat as returnLent)', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/borrowing/missing/return',
        422,
        {'error': 'ent: borrowing record not found'},
      );

      await expectLater(
        repository.returnBorrowing(
          'missing',
          const WardrobeBorrowReturnRequest(),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('returnBorrowing posts to /borrowing/{id}/return', () async {
      adapter.responseData = {
        'id': 'borrow-1',
        'created_at': '2026-03-01T09:00:00Z',
        'updated_at': '2026-03-01T09:00:00Z',
        'group_id': 'g',
        'lender_name': 'Alex Rivera',
        'borrowed_at': '2026-03-01T09:00:00Z',
        'due_back_at': '2026-03-15T09:00:00Z',
        'returned_at': '2026-03-10T09:00:00Z',
        'description': 'Black leather jacket',
      };

      await repository.returnBorrowing(
        'borrow-1',
        const WardrobeBorrowReturnRequest(),
      );

      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/borrowing/borrow-1/return',
      );
    });

    test('fetchActiveBorrowing hits GET /borrowing/active', () async {
      adapter.responseData = {'borrowed': []};
      await repository.fetchActiveBorrowing();
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/borrowing/active');
    });
  });
}
