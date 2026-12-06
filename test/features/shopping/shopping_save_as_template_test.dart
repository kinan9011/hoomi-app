import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';

/// Records the single request and answers with a template list.
class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      jsonEncode({
        'id': 'tpl-1',
        'name': 'My List',
        'status': 'active',
        'isTemplate': true,
        'itemCount': 5,
      }),
      201,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  test(
    'saveAsTemplate POSTs /lists/{id}/save-as-template with no body',
    () async {
      final adapter = _RecordingAdapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = adapter;

      final result = await ShoppingRepository(dio).saveAsTemplate('list-123');

      expect(adapter.last!.method, 'POST');
      expect(
        adapter.last!.path,
        '/api/v1/shopping/lists/list-123/save-as-template',
      );
      expect(adapter.last!.data, isNull);
      expect(result.id, 'tpl-1');
      expect(result.isTemplate, isTrue);
      expect(result.status, ShoppingListStatus.active);
    },
  );
}
