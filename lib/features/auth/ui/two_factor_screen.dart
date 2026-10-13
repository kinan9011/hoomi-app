import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import 'auth_error_banner.dart';
import 'auth_fields.dart';
import 'auth_form_shell.dart';

class TwoFactorScreen extends ConsumerStatefulWidget {
  const TwoFactorScreen({super.key});

  @override
  ConsumerState<TwoFactorScreen> createState() => _TwoFactorScreenState();
}

class _TwoFactorScreenState extends ConsumerState<TwoFactorScreen> {
  static const _codeLength = 6;
  static const _pinGap = HoomiSpacing.sm;

  final _formKey = GlobalKey<FormState>();
  final _totpController = TextEditingController();
  final _recoveryController = TextEditingController();
  bool _useRecoveryCode = false;
  String? _totpError;

  @override
  void dispose() {
    _totpController.dispose();
    _recoveryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final authState = ref.watch(authControllerProvider);
    final isSubmitting = authState.status == AuthStatus.authenticating;
    final showBackendError = authState.errorMessage == 'twoFactor';

    // A failed attempt clears the boxes so the next code can be typed fresh.
    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      if (next.errorMessage == 'twoFactor' &&
          previous?.errorMessage != 'twoFactor') {
        _totpController.clear();
      }
    });

    return AuthFormShell(
      title: l10n.twoFactorTitle,
      subtitle: _useRecoveryCode
          ? l10n.authTwoFactorRecoverySubtitle
          : l10n.twoFactorSubtitle,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showBackendError) ...[
              AuthErrorBanner(
                message: authErrorText(
                  l10n,
                  authState.errorKind,
                  fallback: l10n.twoFactorBackendError,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            if (_useRecoveryCode) ...[
              AuthFieldLabel(l10n.recoveryCodeLabel),
              TextFormField(
                key: const Key('twoFactor.recovery'),
                controller: _recoveryController,
                enabled: !isSubmitting,
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.done,
                style: TextStyle(fontSize: 14, color: colors.ink),
                decoration: authInputDecoration(colors),
                onFieldSubmitted: (_) => _submit(),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.twoFactorCodeRequired
                    : null,
              ),
            ] else ...[
              AuthFieldLabel(l10n.twoFactorCodeLabel),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Six boxes must fit a 320dp phone: shrink them, never
                  // overflow.
                  final size =
                      ((constraints.maxWidth - (_codeLength - 1) * _pinGap) /
                              _codeLength)
                          .clamp(32.0, 52.0);
                  PinTheme pinTheme(Color border, [double width = 1]) =>
                      PinTheme(
                        width: size,
                        height: size + 4,
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceAlt,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusLg,
                          ),
                          border: Border.all(color: border, width: width),
                        ),
                      );
                  return Semantics(
                    label: l10n.twoFactorCodeLabel,
                    child: Pinput(
                      key: const Key('twoFactor.totp'),
                      controller: _totpController,
                      length: _codeLength,
                      enabled: !isSubmitting,
                      autofocus: true,
                      // Pinput's fading cursor is an endless animation; a
                      // static cursor reads the same and lets frames settle.
                      isCursorAnimationEnabled: false,
                      separatorBuilder: (_) => const SizedBox(width: _pinGap),
                      autofillHints: const [AutofillHints.oneTimeCode],
                      defaultPinTheme: pinTheme(colors.hairlineSoft),
                      focusedPinTheme: pinTheme(colors.accent, 1.5),
                      errorPinTheme: pinTheme(colors.danger),
                      forceErrorState: _totpError != null,
                      onChanged: (_) {
                        if (_totpError != null) {
                          setState(() => _totpError = null);
                        }
                      },
                      onCompleted: (_) => _submit(),
                    ),
                  );
                },
              ),
              if (_totpError != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  _totpError!,
                  style: TextStyle(color: colors.danger, fontSize: 12),
                ),
              ],
            ],
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('twoFactor.submit'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: isSubmitting ? null : _submit,
              child: Text(
                isSubmitting ? l10n.twoFactorLoading : l10n.verifyLoginCode,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              key: const Key('twoFactor.toggleMode'),
              onPressed: isSubmitting
                  ? null
                  : () => setState(() {
                      _useRecoveryCode = !_useRecoveryCode;
                      _totpError = null;
                    }),
              child: Text(
                _useRecoveryCode
                    ? l10n.authTwoFactorUseAuthenticator
                    : l10n.authTwoFactorUseRecovery,
                textAlign: TextAlign.center,
              ),
            ),
            TextButton.icon(
              key: const Key('twoFactor.cancel'),
              onPressed: isSubmitting
                  ? null
                  : () => ref
                        .read(authControllerProvider.notifier)
                        .cancelTwoFactor(),
              icon: const Icon(Icons.arrow_back),
              label: Text(l10n.authBackToSignIn, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (ref.read(authControllerProvider).status == AuthStatus.authenticating) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final String code;
    if (_useRecoveryCode) {
      if (!(_formKey.currentState?.validate() ?? false)) return;
      code = _recoveryController.text.trim();
    } else {
      code = _totpController.text.trim();
      if (code.length != _codeLength) {
        setState(() => _totpError = l10n.twoFactorCodeRequired);
        return;
      }
    }
    FocusScope.of(context).unfocus();

    await ref
        .read(authControllerProvider.notifier)
        .verifyTwoFactor(
          method: _useRecoveryCode ? 'recovery' : 'totp',
          code: code,
        );
  }
}
