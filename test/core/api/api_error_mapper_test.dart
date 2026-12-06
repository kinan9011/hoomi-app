import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/api_error_mapper.dart';
import 'package:hoomi_app/core/api/app_exception.dart';

void main() {
  group('ApiErrorMapper.map', () {
    test('maps status 401 to SessionExpiredException', () {
      final exception = ApiErrorMapper.map(_dioExceptionWithStatusCode(401));

      expect(exception, isA<SessionExpiredException>());
      expect(exception.message, 'Request could not be completed.');
    });

    test('maps status 403 to ForbiddenException', () {
      final exception = ApiErrorMapper.map(_dioExceptionWithStatusCode(403));

      expect(exception, isA<ForbiddenException>());
    });

    test('maps status 404 to NotFoundException', () {
      final exception = ApiErrorMapper.map(_dioExceptionWithStatusCode(404));

      expect(exception, isA<NotFoundException>());
    });

    test('maps timeout exceptions to NetworkException', () {
      final timeoutTypes = [
        DioExceptionType.connectionTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
      ];

      for (final type in timeoutTypes) {
        final exception = ApiErrorMapper.map(
          DioException(
            requestOptions: RequestOptions(path: '/status'),
            type: type,
          ),
        );

        expect(exception, isA<NetworkException>());
      }
    });

    test('maps connection exceptions to NetworkException', () {
      final exception = ApiErrorMapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/status'),
          type: DioExceptionType.connectionError,
        ),
      );

      expect(exception, isA<NetworkException>());
    });

    test('maps status 400 with field errors to ValidationException', () {
      final exception = ApiErrorMapper.map(
        _dioExceptionWithStatusCode(
          400,
          data: const {
            'message': 'Validation failed',
            'errors': {
              'email': ['must be a valid email'],
              'password': ['must not be empty'],
            },
          },
        ),
      );

      expect(exception, isA<ValidationException>());
      expect(exception.message, 'Validation failed');
      expect((exception as ValidationException).fieldErrors, {
        'email': ['must be a valid email'],
        'password': ['must not be empty'],
      });
    });

    // Regression: the Hoomi backend sends `{"error": ..., "fields": {...}}`,
    // which the mapper never read, so field errors were always empty.
    test('reads backend 422 `fields` and `error`', () {
      final exception = ApiErrorMapper.map(
        _dioExceptionWithStatusCode(
          422,
          data: const {
            'error': 'Validation Error',
            'fields': {'name': 'is required'},
          },
        ),
      );

      expect(exception.message, 'Validation Error');
      expect((exception as ValidationException).fieldErrors, {
        'name': ['is required'],
      });
    });

    // Regression: Go `http.Error` handlers send plain text; the real reason
    // (e.g. an importer the server doesn't know) was dropped.
    test('keeps short plain-text error bodies, drops HTML', () {
      final plain = ApiErrorMapper.map(
        _dioExceptionWithStatusCode(
          400,
          data: 'unsupported format: moneylover\n',
        ),
      );
      expect(plain.message, 'unsupported format: moneylover');

      final html = ApiErrorMapper.map(
        _dioExceptionWithStatusCode(502, data: '<html>Bad Gateway</html>'),
      );
      expect(userErrorMessage(html, 'localized'), 'localized');
    });

    // Regression: the mapper's English placeholders were shown verbatim,
    // bypassing the caller's localized fallback.
    test('userErrorMessage prefers the fallback over placeholders', () {
      final network = ApiErrorMapper.map(
        DioException.connectionError(
          requestOptions: RequestOptions(path: '/status'),
          reason: 'offline',
        ),
      );
      expect(userErrorMessage(network, 'localized'), 'localized');
      expect(
        userErrorMessage(
          ApiErrorMapper.map(_dioExceptionWithStatusCode(500)),
          'localized',
        ),
        'localized',
      );
      expect(
        userErrorMessage(
          ApiErrorMapper.map(
            _dioExceptionWithStatusCode(409, data: const {'error': 'Taken'}),
          ),
          'localized',
        ),
        'Taken',
      );
    });
  });
}

DioException _dioExceptionWithStatusCode(int statusCode, {Object? data}) {
  return DioException.badResponse(
    statusCode: statusCode,
    requestOptions: RequestOptions(path: '/status'),
    response: Response<dynamic>(
      requestOptions: RequestOptions(path: '/status'),
      statusCode: statusCode,
      data: data,
    ),
  );
}
