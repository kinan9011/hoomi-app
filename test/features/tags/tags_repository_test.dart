import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';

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
  late TagsRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    repository = TagsRepository(dio);
  });

  test('fetchTags uses /api/v1/tags and parses tag summaries', () async {
    adapter.responseData = [
      {
        'id': 'tag-1',
        'name': 'Fragile',
        'description': 'Handle carefully',
        'color': '#2563EB',
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T08:30:00.000Z',
      },
    ];

    final tags = await repository.fetchTags();

    expect(adapter.lastRequest?.path, '/api/v1/tags');
    expect(tags.single.name, 'Fragile');
  });

  test('createTag posts backend field names to /api/v1/tags', () async {
    adapter.responseData = {
      'id': 'tag-1',
      'name': 'Fragile',
      'description': 'Handle carefully',
      'color': '#2563EB',
      'createdAt': '2026-05-01T08:30:00.000Z',
      'updatedAt': '2026-05-02T08:30:00.000Z',
    };

    final created = await repository.createTag(
      const TagCreateInput(
        name: 'Fragile',
        description: 'Handle carefully',
        color: '#2563EB',
      ),
    );

    expect(adapter.lastRequest?.path, '/api/v1/tags');
    expect(adapter.lastRequest?.body, {
      'name': 'Fragile',
      'description': 'Handle carefully',
      'color': '#2563EB',
    });
    expect(created.color, '#2563EB');
  });

  test('updateTag puts backend field names to /api/v1/tags/{id}', () async {
    adapter.responseData = {
      'id': 'tag-1',
      'name': 'Fragile',
      'description': 'Updated',
      'color': '#0F766E',
      'createdAt': '2026-05-01T08:30:00.000Z',
      'updatedAt': '2026-05-03T08:30:00.000Z',
    };

    await repository.updateTag(
      'tag-1',
      const TagUpdateInput(
        name: 'Fragile',
        description: 'Updated',
        color: '#0F766E',
      ),
    );

    expect(adapter.lastRequest?.path, '/api/v1/tags/tag-1');
    expect(adapter.lastRequest?.body, {
      'name': 'Fragile',
      'description': 'Updated',
      'color': '#0F766E',
    });
  });

  test('deleteTag calls /api/v1/tags/{id}', () async {
    adapter.responseData = null;

    await repository.deleteTag('tag-9');

    expect(adapter.lastRequest?.path, '/api/v1/tags/tag-9');
    expect(adapter.lastRequest?.method, 'DELETE');
  });

  test('Dio failures map to AppException through repository guard', () async {
    final requestOptions = RequestOptions(path: '/api/v1/tags');
    adapter.throwError = DioException.connectionError(
      requestOptions: requestOptions,
      reason: 'offline',
    );

    expect(repository.fetchTags(), throwsA(isA<AppException>()));
  });
}
