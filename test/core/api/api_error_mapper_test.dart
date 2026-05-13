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
