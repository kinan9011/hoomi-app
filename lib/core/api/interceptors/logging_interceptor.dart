import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../logging/logs.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      options.extra['_requestStart'] = DateTime.now();
      final body = options.data != null
          ? ' | body: ${_truncate(_redact(options.data).toString(), 200)}'
          : '';
      printLog('[Dio] --> ${options.method} ${options.uri}$body');
    }
    handler.next(options);
  }

  /// Masks known-sensitive fields (currently: Wardrobe AI settings'
  /// `api_key`) before a request body reaches the debug log. Even a
  /// debug-only log must never carry a live provider credential.
  static dynamic _redact(dynamic data) {
    if (data is Map) {
      return data.map(
        (key, value) =>
            MapEntry(key, key == 'api_key' ? '***redacted***' : value),
      );
    }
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
        '[Dio] <-- ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.uri}',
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
        '[Dio] ERROR ${err.response?.statusCode ?? "?"} ${err.requestOptions.method} ${err.requestOptions.uri}',
      );
    }
    handler.next(err);
  }

  static String _truncate(String s, int max) =>
      s.length <= max ? s : '${s.substring(0, max)}...';
}
