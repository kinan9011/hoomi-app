import 'package:dio/dio.dart';

import '../api_error_mapper.dart';
import '../../logging/logs.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    printError(
      err,
      null,
      '[ErrorInterceptor] ${err.requestOptions.method} ${err.requestOptions.uri} -> ${err.response?.statusCode}',
    );
    final mappedError = ApiErrorMapper.map(err);
    handler.reject(err.copyWith(error: mappedError));
  }
}
