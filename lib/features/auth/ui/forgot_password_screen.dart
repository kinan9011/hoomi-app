import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import 'auth_form_shell.dart';

/// The backend has no password-reset endpoint (the web client shows the same
/// notice), so this screen explains the next step instead of offering a form
/// that could only fail.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  /// Back to sign-in — pops when pushed from login, otherwise (deep link,
  /// restored route) replaces the stack with the login route.
  void _backToSignIn(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      Navigator.of(context).maybePop();
    } else if (router.canPop()) {
      router.pop();
    } else {
      // `Routes.login_`. The manifest is not imported: it pulls in every
      // screen factory, which a leaf auth screen has no business depending on.
      router.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return AuthFormShell(
      title: l10n.forgotPasswordHeading,
      subtitle: l10n.forgotPasswordUnavailable,
      onBack: () => _backToSignIn(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: Icon(
              Icons.admin_panel_settings_outlined,
              size: 64,
              color: colors.accent,
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => _backToSignIn(context),
            child: Text(l10n.authBackToSignIn, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
