import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../logging/logs.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      options.extra['_requestStart'] = DateTime.now();
      final body = options.data != null
          ? ' | body: ${_truncate(options.data.toString(), 200)}'
          : '';
      printLog('[Dio] --> ${options.method} ${options.uri}$body');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      final start =
          response.requestOptions.extra['_requestStart'] as DateTime?;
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
