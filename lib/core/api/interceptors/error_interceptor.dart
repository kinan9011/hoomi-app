import 'package:dio/dio.dart';

import '../api_error_mapper.dart';
import '../../logging/logs.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // S-001 audit: never log the raw response body. Backend error payloads
    // may contain Authorization headers, session tokens, attachment tokens,
    // or other credentials that should never land in debug logs. The status
    // code + method + URI is enough to diagnose the failure.
    final summary =
        '[ErrorInterceptor] '
        '${err.requestOptions.method} ${redactUri(err.requestOptions.uri)} '
        '-> ${err.response?.statusCode ?? 'no-response'} '
        '(type: ${err.type.name})';
    printError(err, null, summary);
    final mappedError = ApiErrorMapper.map(err);
    handler.next(err.copyWith(error: mappedError));
  }

  /// Keys whose values must never appear in logs. Matched case-insensitively.
  /// [LoggingInterceptor] masks these in debug request-body logs.
  static const Set<String> sensitiveKeys = <String>{
    'authorization',
    'set-cookie',
    'cookie',
    'password',
    'token',
    'attachmenttoken',
    'fcm_token',
    'refresh_token',
    'api_key',
    'secret',
    'clientsecret',
    'access_token',
  };

  /// [uri] with the values of sensitive query parameters (e.g. the shopping
  /// SSE `access_token`) masked, for log lines.
  static Uri redactUri(Uri uri) {
    if (!uri.hasQuery) return uri;
    return uri.replace(
      queryParameters: uri.queryParametersAll.map(
        (key, values) => MapEntry(
          key,
          sensitiveKeys.contains(key.toLowerCase())
              ? const ['***redacted***']
              : values,
        ),
      ),
    );
  }
}
