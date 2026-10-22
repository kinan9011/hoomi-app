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

/// HTTP 409 — manufacturer cannot be deleted because N filament(s) reference it.
/// Source: divergence #2 (`Hoomi-Modules/printing/docs/api/divergences.md`).
class ManufacturerHasFilamentsException extends AppException {
  const ManufacturerHasFilamentsException({
    required super.message,
    super.code,
    super.details,
  });
}

/// HTTP 409 — filament cannot be deleted because one or more spools still reference it.
/// Source: divergence #26.
class FilamentHasSpoolsException extends AppException {
  const FilamentHasSpoolsException({
    required super.message,
    super.code,
    super.details,
  });
}

/// HTTP 409 — optimistic-concurrency retry exhaustion on spool weight write
/// (`/use`, `/measure`, `/adjust-weight`). Caller should refetch the spool
/// and offer the user a single manual retry.
///
/// Also the carrier of the backend's stale-write rejection
/// (`{"error":"version conflict","code":"version_conflict","current":{…}}`):
/// [ApiErrorMapper] keeps the whole body in [details], so [isVersionConflict]
/// and [current] expose the code and the server's current entity.
class ConflictException extends AppException {
  const ConflictException({required super.message, super.code, super.details});

  /// `code` the backend sends when an `If-Match` version check fails.
  static const versionConflictCode = 'version_conflict';

  /// True when the write was rejected because the entity changed since the
  /// version the client based it on.
  bool get isVersionConflict => code == versionConflictCode;

  /// The server's current copy of the entity from a version-conflict body;
  /// null for other 409s or when the body carries none.
  Map<String, dynamic>? get current {
    final body = details;
    if (body is! Map) return null;
    final value = body['current'];
    return value is Map ? Map<String, dynamic>.from(value) : null;
  }
}

/// English placeholders [ApiErrorMapper] uses when the server sent no message.
const String defaultNetworkErrorMessage =
    'Unable to connect. Please try again.';
const String defaultRequestErrorMessage = 'Request could not be completed.';
const String defaultServerErrorMessage =
    'Something went wrong. Please try again.';

/// User-facing text for [error]: the server's message when it sent one,
/// otherwise [fallback]. Never exposes exception type names or stack text.
/// The mapper's untranslated placeholders also yield [fallback], so the
/// caller's localized text wins over hardcoded English.
String userErrorMessage(Object error, String fallback) =>
    error is AppException &&
        error.message.isNotEmpty &&
        error.message != defaultNetworkErrorMessage &&
        error.message != defaultRequestErrorMessage &&
        error.message != defaultServerErrorMessage
    ? error.message
    : fallback;

/// A mutation could not reach the server and was saved to the offline
/// outbox instead; `SyncEngine` replays it once the connection is back.
/// Carries a user-facing [message] so `error is AppException ? error.message`
/// call sites surface it verbatim instead of a generic failure.
class QueuedOfflineException extends AppException {
  const QueuedOfflineException({
    super.message =
        'No connection — this change is saved and will sync automatically.',
    super.code = 'queued_offline',
  });
}
