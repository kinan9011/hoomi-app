// LoggingInterceptor redaction — Wave 7 added `api_key` masking because a
// Wardrobe AI settings PUT can carry a live provider credential, and this
// interceptor otherwise logs every request body verbatim in debug builds.

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/interceptors/logging_interceptor.dart';

class _RecordingHandler extends RequestInterceptorHandler {
  bool nextCalled = false;

  @override
  void next(RequestOptions requestOptions) {
    nextCalled = true;
  }
}

void main() {
  test('a request body containing api_key is redacted before logging', () {
    final captured = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) {
      if (message != null) captured.add(message);
    };
    addTearDown(() => debugPrint = original);

    final options = RequestOptions(
      path: '/api/v1/wardrobe/ai/settings',
      data: {
        'base_url': 'https://chatgpt.example',
        'api_key': 'sk-live-secret',
      },
    );
    final handler = _RecordingHandler();

    LoggingInterceptor().onRequest(options, handler);

    expect(handler.nextCalled, isTrue);
    final logged = captured.join('\n');
    expect(logged, isNot(contains('sk-live-secret')));
    expect(logged, contains('***redacted***'));
    expect(logged, contains('chatgpt.example'));
  });

  test('a request body without api_key is logged unchanged', () {
    final captured = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) {
      if (message != null) captured.add(message);
    };
    addTearDown(() => debugPrint = original);

    final options = RequestOptions(
      path: '/api/v1/wardrobe/items',
      data: {'name': 'Navy blazer'},
    );
    final handler = _RecordingHandler();

    LoggingInterceptor().onRequest(options, handler);

    expect(captured.join('\n'), contains('Navy blazer'));
  });

  // Regression: only a top-level `api_key` was masked; login and nested
  // bodies logged passwords and tokens verbatim in debug builds.
  test('passwords and tokens are redacted at any depth', () {
    final captured = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) {
      if (message != null) captured.add(message);
    };
    addTearDown(() => debugPrint = original);

    LoggingInterceptor().onRequest(
      RequestOptions(
        path: '/api/v1/users/login',
        data: {
          'username': 'me@example.com',
          'Password': 'hunter2',
          'nested': [
            {'token': 'tok-123'},
          ],
        },
      ),
      _RecordingHandler(),
    );
    LoggingInterceptor().onRequest(
      RequestOptions(
        path: '/api/v1/users/self/change-password',
        data: {'current': 'old-pw', 'new': 'new-pw'},
      ),
      _RecordingHandler(),
    );

    LoggingInterceptor().onRequest(
      RequestOptions(
        path: '/api/v1/shopping/lists/1/sse',
        queryParameters: {'access_token': 'sse-hex'},
      ),
      _RecordingHandler(),
    );

    final logged = captured.join('\n');
    expect(logged, contains('me@example.com'));
    for (final secret in [
      'hunter2',
      'tok-123',
      'old-pw',
      'new-pw',
      'sse-hex',
    ]) {
      expect(logged, isNot(contains(secret)));
    }
  });
}
