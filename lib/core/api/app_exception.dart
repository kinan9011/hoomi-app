abstract class AppException implements Exception {
  const AppException({required this.message, this.code, this.details});

  final String message;
  final String? code;
  final Object? details;

  @override
  String toString() {
    if (message.isEmpty) {
      return runtimeType.toString();
    }

    return '$runtimeType: $message';
  }
}

class NetworkException extends AppException {
  const NetworkException({required super.message, super.code, super.details});
}

class ServerException extends AppException {
  const ServerException({required super.message, super.code, super.details});
}

class AuthException extends AppException {
  const AuthException({required super.message, super.code, super.details});
}

class SessionExpiredException extends AppException {
  const SessionExpiredException({
    required super.message,
    super.code,
    super.details,
  });
}

class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    this.fieldErrors = const {},
    super.code,
    super.details,
  });

  final Map<String, List<String>> fieldErrors;
}

class ForbiddenException extends AppException {
  const ForbiddenException({required super.message, super.code, super.details});
}

class NotFoundException extends AppException {
  const NotFoundException({required super.message, super.code, super.details});
}
