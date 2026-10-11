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
        '${err.requestOptions.method} ${err.requestOptions.uri} '
        '-> ${err.response?.statusCode ?? 'no-response'} '
        '(type: ${err.type.name})';
    printError(err, null, summary);
    final mappedError = ApiErrorMapper.map(err);
    handler.next(err.copyWith(error: mappedError));
  }

  /// Kept for backward compatibility but no longer called. Bodies are not
  /// logged at all per S-001; this helper is a no-op so any future caller
  /// that invokes it does not leak data.
  // ignore: unused_element
  static String _summarize(dynamic data) {
    // ignore: unused_element_parameter
    data;
    return '<body-redacted-s001>';
  }

  /// Keys whose values must never appear in logs even if a caller insists on
  /// logging a redacted body in the future. Matched case-insensitively.
  /// Currently unused because the S-001 audit policy is "never log bodies";
  /// retained as a single source of truth so any future logging code can
  /// reuse the redaction set without re-listing the keys.
  static const Set<String> sensitiveKeys = <String>{
    'authorization',
    'set-cookie',
    'cookie',
    'password',
    'token',
    'attachmenttoken',
    'fcm_token',
    'refresh_token',
  };
}
