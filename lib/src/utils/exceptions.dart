/// Base class for all domain exceptions in the Hoomi App.
abstract class AppException implements Exception {
  final String message;
  final dynamic originalError;

  const AppException(this.message, {this.originalError});

  @override
  String toString() => message;
}

/// Exception thrown when authentication or authorization fails (401/403).
class AuthException extends AppException {
  const AuthException(super.message, {super.originalError});
}

/// Exception thrown when network connectivity issues occur (timeout, no internet).
class NetworkException extends AppException {
  const NetworkException(super.message, {super.originalError});
}

/// Exception thrown when the server returns a 5xx error.
class ServerException extends AppException {
  const ServerException(super.message, {super.originalError});
}

/// Exception thrown when the server returns a 400 error with validation details.
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;

  const ValidationException(
    super.message, {
    this.errors,
    super.originalError,
  });

  @override
  String toString() {
    if (errors == null || errors!.isEmpty) return message;
    final buffer = StringBuffer(message);
    buffer.writeln(':');
    errors!.forEach((field, messages) {
      buffer.writeln('  $field: ${messages.join(", ")}');
    });
    return buffer.toString();
  }
}

/// Exception thrown when JSON parsing or data mapping fails.
class DataParseException extends AppException {
  const DataParseException(super.message, {super.originalError});
}
