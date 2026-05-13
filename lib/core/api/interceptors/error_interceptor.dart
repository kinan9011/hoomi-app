import 'package:dio/dio.dart';

import '../api_error_mapper.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mappedError = ApiErrorMapper.map(err);
    handler.reject(err.copyWith(error: mappedError));
  }
}
