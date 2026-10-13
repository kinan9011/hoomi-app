import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';

/// Inline error panel. Also used outside auth (settings, trash, …), so the
/// API stays a plain message.
class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, size: 20, color: colors.onErrorContainer),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onErrorContainer,
                ),
              ),
            ),
          ],
        ),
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
