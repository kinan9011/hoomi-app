// Contract tests for the standalone unauthenticated public share viewer
// repository (Wave 6). Critical assertion: no Authorization/X-Group-Id
// header is ever sent — see shares.md.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_public_share_repository.dart';

class _CapturedRequest {
  const _CapturedRequest({required this.path, required this.headers});

  final String path;
  final Map<String, dynamic> headers;
}

class _RecordingAdapter implements HttpClientAdapter {
  final List<_CapturedRequest> requests = [];
  int statusCode = 200;
  Object? responseJson;
  DioException? throwError;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(
      _CapturedRequest(
        path: options.path,
        headers: Map<String, dynamic>.from(options.headers),
      ),
    );

    if (throwError != null) {
      throw throwError!;
    }

    final payload = responseJson == null ? '' : jsonEncode(responseJson);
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
  late WardrobePublicShareRepository repo;
  late _RecordingAdapter adapter;

  setUp(() {
    adapter = _RecordingAdapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://hoomi.example'));
    dio.httpClientAdapter = adapter;
    repo = WardrobePublicShareRepository(
      baseUrl: 'https://hoomi.example',
      dio: dio,
    );
  });

  test(
    'load() sends no Authorization or X-Group-Id header on either call',
    () async {
      adapter.responseJson = {
        'id': 'share-1',
        'recipient_label': 'Mom',
        'policy': {
          'redact_purchase': true,
          'redact_private_photos': true,
          'redact_internal_notes': true,
          'redact_ai_suggestions': true,
          'redact_sell_data': true,
          'redact_lend_data': true,
          'redact_exact_timestamps': true,
        },
        'items': <Map<String, dynamic>>[],
      };

      await repo.load('tok-1');

      expect(adapter.requests.length, 2, reason: 'resolve + items, one each');
      for (final request in adapter.requests) {
        expect(request.headers.containsKey('Authorization'), isFalse);
        expect(request.headers.containsKey('X-Group-Id'), isFalse);
      }
    },
  );

  test('a 410 response maps to WardrobeShareExpiredException', () async {
    adapter.statusCode = 410;
    adapter.throwError = DioException(
      requestOptions: RequestOptions(path: '/api/v1/wardrobe/shares/tok-1'),
      response: Response(
        requestOptions: RequestOptions(path: '/api/v1/wardrobe/shares/tok-1'),
        statusCode: 410,
        data: {'error': 'sharesvc: share expired'},
      ),
      type: DioExceptionType.badResponse,
    );

    await expectLater(
      repo.load('tok-1'),
      throwsA(isA<WardrobeShareExpiredException>()),
    );
  });

  test('a 404 response maps to NotFoundException', () async {
    adapter.throwError = DioException(
      requestOptions: RequestOptions(path: '/api/v1/wardrobe/shares/tok-1'),
      response: Response(
        requestOptions: RequestOptions(path: '/api/v1/wardrobe/shares/tok-1'),
        statusCode: 404,
        data: {'error': 'sharesvc: share not found'},
      ),
      type: DioExceptionType.badResponse,
    );

    await expectLater(repo.load('tok-1'), throwsA(isA<NotFoundException>()));
  });

  test(
    'a 400 (non-UUID token) response also maps to NotFoundException',
    () async {
      adapter.throwError = DioException(
        requestOptions: RequestOptions(
          path: '/api/v1/wardrobe/shares/not-a-uuid',
        ),
        response: Response(
          requestOptions: RequestOptions(
            path: '/api/v1/wardrobe/shares/not-a-uuid',
          ),
          statusCode: 400,
          data: {'error': 'invalid token'},
        ),
        type: DioExceptionType.badResponse,
      );

      await expectLater(
        repo.load('not-a-uuid'),
        throwsA(isA<NotFoundException>()),
      );
    },
  );

  test('load() parses share + redacted items from both endpoints', () async {
    adapter.responseJson = {
      'id': 'share-1',
      'recipient_label': 'Mom',
      'policy': {
        'redact_purchase': true,
        'redact_private_photos': true,
        'redact_internal_notes': true,
        'redact_ai_suggestions': true,
        'redact_sell_data': true,
        'redact_lend_data': true,
        'redact_exact_timestamps': true,
      },
      'items': [
        {
          'id': 'item-1',
          'name': 'Wool coat',
          'photos': [
            {
              'id': 'photo-1',
              'url':
                  '/api/v1/wardrobe/shares/tok-1/items/item-1/photos/photo-1',
            },
          ],
          'created_at': '2026-09-01',
        },
      ],
    };

    final view = await repo.load('tok-1');
    expect(view.share.recipientLabel, 'Mom');
    expect(view.items.single.name, 'Wool coat');
    expect(view.items.single.photos.single.id, 'photo-1');
  });
}
