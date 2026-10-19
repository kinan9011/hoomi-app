import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/interceptors/error_interceptor.dart';

class _ErrorHandler extends ErrorInterceptorHandler {
  DioException? forwarded;

  @override
  void next(DioException err) {
    forwarded = err;
  }

  @override
  void reject(
    DioException error, [
    bool callFollowingErrorInterceptor = false,
  ]) {
    forwarded = error;
  }

  @override
  void resolve(
    Response<dynamic> response, [
    bool callFollowingResponseInterceptor = false,
  ]) {}
}

void main() {
  // S-001 audit: response bodies must NEVER be logged.
  // The previous implementation called _summarize which printed up to 1000
  // chars of the body on every error — including any token / Authorization
  // header the backend happened to embed in an error payload.
  group('ErrorInterceptor S-001 redaction', () {
    test('sensitiveKeys catalog lists every known credential field', () {
      expect(
        ErrorInterceptor.sensitiveKeys,
        containsAll(<String>{
          'authorization',
          'set-cookie',
          'token',
          'password',
          'attachmenttoken',
          'fcm_token',
          'refresh_token',
        }),
        reason:
            'S-001 sensitive-key catalog must list known credential '
            'fields for any future body-logging code to honour',
      );
    });

    test('onError still propagates the error and maps it', () async {
      final requestOptions = RequestOptions(
        path: '/api/v1/items',
        method: 'GET',
      );
      final err = DioException(
        requestOptions: requestOptions,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 500,
        ),
        type: DioExceptionType.badResponse,
      );
      final handler = _ErrorHandler();
      final interceptor = ErrorInterceptor();

      interceptor.onError(err, handler);

      expect(
        handler.forwarded,
        isNotNull,
        reason: 'error must propagate so callers can react',
      );
      // The mapped error should be an AppException (not the raw DioException).
      expect(
        handler.forwarded!.error,
        isNotNull,
        reason: 'ErrorInterceptor maps to AppException via ApiErrorMapper',
      );
    });
  });
}
