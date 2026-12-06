import 'package:flutter/material.dart';

import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';

/// Inline error panel: a danger [HBanner] announced as a live region. Also
/// used outside auth (settings, trash, …), so the API stays a plain message.
class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      container: true,
      child: HBanner(
        tone: HTone.danger,
        icon: Icons.error_outline_rounded,
        title: message,
        margin: EdgeInsets.zero,
      ),
    );
  }
}

/// User-facing text for a failed auth action. [fallback] is the flow's
/// generic message, used when the failure has no more specific cause.
String authErrorText(
  AppLocalizations l10n,
  AuthErrorKind? kind, {
  required String fallback,
}) {
  return switch (kind) {
    AuthErrorKind.invalidCredentials => l10n.authErrorInvalidCredentials,
    AuthErrorKind.invalidCode => l10n.authErrorInvalidCode,
    AuthErrorKind.localLoginDisabled => l10n.authErrorLocalLoginDisabled,
    AuthErrorKind.registrationDisabled => l10n.authErrorRegistrationDisabled,
    AuthErrorKind.passwordTooShort => l10n.passwordTooShort,
    AuthErrorKind.accessDenied => l10n.authErrorAccessDenied,
    AuthErrorKind.socialLoginFailed => l10n.authSocialLoginFailed,
    AuthErrorKind.passkeyFailed => l10n.authPasskeyFailed,
    AuthErrorKind.passkeyUnavailable => l10n.authPasskeyUnavailable,
    AuthErrorKind.rateLimited => l10n.authErrorRateLimited,
    AuthErrorKind.network => l10n.authErrorNetwork,
    AuthErrorKind.server || null => fallback,
  };
}
