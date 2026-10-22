import '../../../core/api/app_exception.dart';
import '../models/migration_models.dart';
import 'source_error.dart';

/// Maps whatever an import step threw to what the screen should say.
({MigrationError kind, String? detail}) classifyMigrationError(Object e) {
  switch (e) {
    case SourceException(:final kind):
      return (
        kind: switch (kind) {
          SourceErrorKind.unreachable => MigrationError.unreachable,
          SourceErrorKind.unauthorized => MigrationError.unauthorized,
          SourceErrorKind.notRecognised ||
          SourceErrorKind.notFound => MigrationError.notRecognised,
          SourceErrorKind.other => MigrationError.server,
        },
        detail: null,
      );
    case AppException():
      final msg = userErrorMessage(e, '');
      return (kind: MigrationError.server, detail: msg.isEmpty ? null : msg);
    default:
      return (kind: MigrationError.server, detail: null);
  }
}
