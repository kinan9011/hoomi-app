import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import 'auth_error_banner.dart';
import 'auth_form_shell.dart';

class TwoFactorScreen extends ConsumerStatefulWidget {
  const TwoFactorScreen({super.key});

  @override
  ConsumerState<TwoFactorScreen> createState() => _TwoFactorScreenState();
}

class _TwoFactorScreenState extends ConsumerState<TwoFactorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _totpController = TextEditingController();
  final _recoveryController = TextEditingController();
  bool _useRecoveryCode = false;

  @override
  void dispose() {
    _totpController.dispose();
    _recoveryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authControllerProvider);
    final isSubmitting = authState.status == AuthStatus.authenticating;
    final showBackendError = authState.errorMessage == 'twoFactor';

    return AuthFormShell(
      title: l10n.twoFactorTitle,
      subtitle: l10n.twoFactorSubtitle,
      child: Form(
        key: _formKey,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showBackendError) ...[
            AuthErrorBanner(message: l10n.twoFactorBackendError),
            const SizedBox(height: HoomiSpacing.md),
          ],
          SegmentedButton<bool>(
            segments: [
              ButtonSegment<bool>(
                value: false,
                label: Text(l10n.useAuthenticatorCode),
              ),
              ButtonSegment<bool>(
                value: true,
                label: Text(l10n.useRecoveryCode),
              ),
            ],
            selected: {_useRecoveryCode},
            onSelectionChanged: isSubmitting
                ? null
                : (selection) {
                    setState(() {
                      _useRecoveryCode = selection.first;
                    });
                  },
          ),
          const SizedBox(height: HoomiSpacing.lg),
          if (_useRecoveryCode)
            TextFormField(
              controller: _recoveryController,
              decoration: InputDecoration(labelText: l10n.recoveryCodeLabel),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return l10n.twoFactorCodeRequired;
                return null;
              },
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.twoFactorCodeLabel,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Pinput(controller: _totpController, length: 6),
              ],
            ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton(
            onPressed: isSubmitting ? null : _submit,
            child: Text(
              isSubmitting ? l10n.twoFactorLoading : l10n.verifyLoginCode,
            ),
          ),
        ],
        ),
      ),
    );
  }

  Future<void> _submit() {
    if (!_formKey.currentState!.validate()) return Future.value();
    final code = _useRecoveryCode
        ? _recoveryController.text.trim()
        : _totpController.text.trim();
    if (code.isEmpty) return Future.value();

    return ref
        .read(authControllerProvider.notifier)
        .verifyTwoFactor(
          method: _useRecoveryCode ? 'recovery' : 'totp',
          code: code,
        );
  }
}
