import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../logging/logs.dart';
import 'error_interceptor.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      options.extra['_requestStart'] = DateTime.now();
      // Password endpoints use generic keys (`current`/`new`): drop the body.
      final body = options.data == null
          ? ''
          : options.path.contains('password')
          ? ' | body: ***redacted***'
          : ' | body: ${_truncate(_redact(options.data).toString(), 200)}';
      printLog(
        '[Dio] --> ${options.method} ${ErrorInterceptor.redactUri(options.uri)}$body',
      );
    }
    handler.next(options);
  }

  /// Masks [ErrorInterceptor.sensitiveKeys] (passwords, tokens, the Wardrobe
  /// AI `api_key`, ...) at any depth before a request body reaches the debug
  /// log. Even a debug-only log must never carry a live credential.
  static dynamic _redact(dynamic data) {
    if (data is Map) {
      return data.map(
        (key, value) => MapEntry(
          key,
          ErrorInterceptor.sensitiveKeys.contains('$key'.toLowerCase())
              ? '***redacted***'
              : _redact(value),
        ),
      );
    }
    if (data is List) return data.map(_redact).toList();
    return data;
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      final start = response.requestOptions.extra['_requestStart'] as DateTime?;
      printLog(
        '[Dio] <-- ${response.statusCode} ${response.requestOptions.method} ${ErrorInterceptor.redactUri(response.requestOptions.uri)}',
        start,
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      printError(
        err,
        null,
        '[Dio] ERROR ${err.response?.statusCode ?? "?"} ${err.requestOptions.method} ${ErrorInterceptor.redactUri(err.requestOptions.uri)}',
      );
    }
    handler.next(err);
  }

  static String _truncate(String s, int max) =>
      s.length <= max ? s : '${s.substring(0, max)}...';
}
