import 'package:dio/dio.dart';

import '../api_error_mapper.dart';
import '../../logging/logs.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    printError(
      err,
      null,
      '[ErrorInterceptor] ${err.requestOptions.method} ${err.requestOptions.uri} -> ${err.response?.statusCode} | body: ${_summarize(err.response?.data)}',
    );
    final mappedError = ApiErrorMapper.map(err);
    handler.next(err.copyWith(error: mappedError));
  }

  static String _summarize(dynamic data) {
    if (data == null) return '<empty>';
    try {
      final s = data.toString();
      return s.length <= 1000 ? s : '${s.substring(0, 1000)}...';
    } catch (_) {
      return '<unprintable>';
    }
  }
}
