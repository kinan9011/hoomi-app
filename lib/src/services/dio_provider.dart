import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/src/features/authentication/presentation/auth_controller.dart';
import '../env.dart';
import '../utils/exceptions.dart';

/// Provider for the Dio HTTP client configured with interceptors.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.defaultBaseUrl,
      connectTimeout: const Duration(seconds: Env.requestTimeoutSeconds),
      receiveTimeout: const Duration(seconds: Env.requestTimeoutSeconds),
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(ref),
    LoggingInterceptor(),
    ErrorInterceptor(),
  ]);

  return dio;
});

/// Interceptor that adds the authentication token to requests and handles 401 errors.
class AuthInterceptor extends QueuedInterceptor {
  final Ref ref;

  AuthInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final state = ref.read(authControllerProvider);
    final token = state.token;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Check if error is 401 Unauthorized and not already a refresh request
    if (err.response?.statusCode == 401 && 
        !err.requestOptions.path.contains('/v1/users/refresh')) {
      
      developer.log('401 error detected. Attempting token refresh...');
      
      try {
        final authController = ref.read(authControllerProvider.notifier);
        // Attempt to refresh the token
        final newToken = await authController.refreshToken();
        
        if (newToken != null) {
          developer.log('Token refreshed successfully. Retrying request.');
          
          // Update the authorization header for the original request
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $newToken';
          
          // Re-execute the request with the new token
          // We use the dioProvider directly to ensure we use the same configured Dio instance
          final dio = ref.read(dioProvider);
          final response = await dio.fetch(options);
          
          return handler.resolve(response);
        }
      } catch (e) {
        developer.log('Error during token refresh/retry: $e');
      }
    }
    
    // If we reach here, either it wasn't a 401 or refresh failed
    handler.next(err);
  }
}

/// Interceptor for logging network requests and responses.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    developer.log('REQUEST[${options.method}] => PATH: ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    developer.log(
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    developer.log(
      'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    );
    handler.next(err);
  }
}

/// Interceptor that maps Dio errors to domain exceptions.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = _mapToAppException(err);
    // We pass the mapped exception in the 'error' field of DioException
    handler.next(DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: exception,
      message: exception.toString(),
    ));
  }

  AppException _mapToAppException(DioException err) {
    final response = err.response;
    if (response == null) {
      return NetworkException('Network connection failed', originalError: err);
    }

    final statusCode = response.statusCode;
    final data = response.data;
    
    // Extract message from response data if available
    String message = 'An unexpected error occurred';
    if (data is Map) {
      if (data.containsKey('message')) {
        message = data['message'] as String;
      } else if (data.containsKey('error')) {
        message = data['error'] as String;
      }
    }

    switch (statusCode) {
      case 401:
      case 403:
        return AuthException(message, originalError: err);
      case 400:
        final errors = (data is Map && data.containsKey('errors'))
            ? _parseValidationErrors(data['errors'])
            : null;
        return ValidationException(message, errors: errors, originalError: err);
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(message, originalError: err);
      default:
        return ServerException('Server error: $statusCode', originalError: err);
    }
  }

  Map<String, List<String>> _parseValidationErrors(dynamic errorsData) {
    if (errorsData is! Map) return {};
    return errorsData.map(
      (key, value) {
        final messages = value is List 
            ? value.map((e) => e.toString()).toList()
            : [value.toString()];
        return MapEntry(key.toString(), messages);
      },
    );
  }
}
