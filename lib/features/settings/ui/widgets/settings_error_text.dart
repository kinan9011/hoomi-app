import '../../../../core/api/app_exception.dart';
import '../../../../l10n/app_localizations.dart';

/// User-facing text for a failed settings request.
///
/// Known backend codes (`owner_required`, `system_role`,
/// `notifier_send_failed`) get their own line; any other 403 a clear
/// "no permission" line; offline gets the connection
/// message; a server validation message (e.g. "role name already exists")
/// is shown as sent; everything else falls back to [fallback], or the
/// generic "couldn't complete" text. Never shows exception type names.
String settingsErrorText(
  AppLocalizations l10n,
  Object? error, {
  String? fallback,
}) {
  final generic = fallback ?? l10n.settingsActionError;
  return switch (error) {
    AppException(code: 'owner_required') => l10n.settingsOwnerRequired,
    AppException(code: 'system_role') => l10n.settingsSystemRoleLocked,
    AppException(code: 'notifier_send_failed') => l10n.notifierTestFailed,
    ForbiddenException() => l10n.settingsNoPermission,
    NetworkException() => l10n.settingsOfflineError,
    // The backend answers many validation problems with a bare 500, so its
    // message is only trusted on 4xx (ValidationException / NotFound / etc).
    ServerException() || null => generic,
    _ => userErrorMessage(error, generic),
  };
}
