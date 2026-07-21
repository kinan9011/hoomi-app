import 'package:dio/dio.dart';

import 'app_exception.dart';

class ApiErrorMapper {
  const ApiErrorMapper._();

  static AppException map(Object error) {
    if (error is AppException) {
      return error;
    }

    if (error is DioException) {
      return _mapDioException(error);
    }

    return const ServerException(message: _defaultServerMessage);
  }

  static AppException _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return NetworkException(
          message: _defaultNetworkMessage,
          details: error,
        );
      case DioExceptionType.badResponse:
        break;
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (error.response == null) {
          return NetworkException(
            message: _defaultNetworkMessage,
            details: error,
          );
        }
        break;
    }

    final response = error.response;
    if (response == null) {
      return NetworkException(message: _defaultNetworkMessage, details: error);
    }

    final data = response.data is Map<String, dynamic>
        ? response.data as Map<String, dynamic>
        : null;
    final statusCode = response.statusCode ?? 0;
    final message = _extractMessage(data) ?? _defaultServerMessage;
    final code = _extractCode(data);
    final details = data ?? response.data;

    if (statusCode == 400 || statusCode == 422) {
      return ValidationException(
        message: message,
        code: code,
        details: details,
        fieldErrors: _extractFieldErrors(data),
      );
    }

    if (statusCode == 401) {
      return SessionExpiredException(
        message: _defaultRequestMessage,
        code: code,
        details: details,
      );
    }

    if (statusCode == 403) {
      return ForbiddenException(message: message, code: code, details: details);
    }

    if (statusCode == 404) {
      return NotFoundException(message: message, code: code, details: details);
    }

    if (statusCode == 409) {
      return ConflictException(message: message, code: code, details: details);
    }

    if (statusCode >= 500) {
      return ServerException(message: message, code: code, details: details);
    }

    return ServerException(message: message, code: code, details: details);
  }

  static String? _extractMessage(Map<String, dynamic>? data) {
    if (data == null) return null;
    for (final key in const ['message', 'error']) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) {
        return value;
      }
    }
    return null;
  }

  static String? _extractCode(Map<String, dynamic>? data) {
    final value = data?['code'];
    return value is String && value.trim().isNotEmpty ? value : null;
  }

  static Map<String, List<String>> _extractFieldErrors(
    Map<String, dynamic>? data,
  ) {
    final rawErrors = data?['errors'] ?? data?['fieldErrors'];
    if (rawErrors is! Map) {
      return const {};
    }

    final result = <String, List<String>>{};
    for (final entry in rawErrors.entries) {
      final key = entry.key;
      if (key is! String) {
        continue;
      }

      final value = entry.value;
      if (value is List) {
        result[key] = value
            .whereType<Object>()
            .map((item) => item.toString())
            .toList(growable: false);
        continue;
      }

      if (value is String && value.isNotEmpty) {
        result[key] = [value];
      }
    }

    return result;
  }
}

const String _defaultNetworkMessage = 'Unable to connect. Please try again.';
const String _defaultRequestMessage = 'Request could not be completed.';
const String _defaultServerMessage = 'Something went wrong. Please try again.';
