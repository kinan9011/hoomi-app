import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_fields.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/settings_repository.dart';
import 'widgets/settings_error_text.dart';

/// Three-field change-password form with obscure toggles and mismatch validation.
/// Calls [SettingsRepository.changePassword] on submit.
/// Disables submit button while in-flight (T-08-03-01).
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(settingsRepositoryProvider)
          .changePassword(
            current: _currentPasswordController.text,
            newPassword: _newPasswordController.text,
          );

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final nav = Navigator.of(context);
        nav.pop();
        // The screen is gone; toast from the navigator instead.
        showHToast(nav.context, l10n.passwordUpdatedNote);
      }
    } catch (e) {
      printLog('[ChangePasswordScreen] _submit: $e');
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        // Clear the current password field — it is wrong/compromised and should
        // not remain in plaintext after a failed attempt.
        _currentPasswordController.clear();
        // A wrong current password comes back as a bare 500 (backend gap),
        // so only 4xx validation messages are shown as sent.
        showHToast(
          context,
          settingsErrorText(l10n, e, fallback: l10n.changePasswordError),
          icon: Icons.error_rounded,
        );
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    Widget field({
      required TextEditingController controller,
      required String label,
      required bool obscured,
      required VoidCallback onToggle,
      required String? Function(String?) validator,
      Iterable<String>? autofillHints,
      TextInputAction action = TextInputAction.next,
      ValueChanged<String>? onSubmitted,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthFieldLabel(label),
        TextFormField(
          controller: controller,
          obscureText: obscured,
          autofillHints: autofillHints,
          textInputAction: action,
          onFieldSubmitted: onSubmitted,
          style: authFieldStyle(context),
          decoration: authFieldDecoration(
            context,
            suffixIcon: PasswordVisibilityButton(
              obscured: obscured,
              onPressed: onToggle,
              showTooltip: l10n.showPassword,
              hideTooltip: l10n.hidePassword,
            ),
          ),
          validator: validator,
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: l10n.changePasswordTitle),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                field(
                  controller: _currentPasswordController,
                  label: l10n.currentPasswordLabel,
                  obscured: _obscureCurrent,
                  onToggle: () =>
                      setState(() => _obscureCurrent = !_obscureCurrent),
                  autofillHints: const [AutofillHints.password],
                  validator: (v) => (v == null || v.isEmpty)
                      ? l10n.requiredCurrentPasswordError
                      : null,
                ),
                const SizedBox(height: 18),
                field(
                  controller: _newPasswordController,
                  label: l10n.newPasswordLabel,
                  obscured: _obscureNew,
                  onToggle: () => setState(() => _obscureNew = !_obscureNew),
                  autofillHints: const [AutofillHints.newPassword],
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return l10n.requiredNewPasswordError;
                    }
                    if (v.length < authMinPasswordLength) {
                      return l10n.passwordTooShort;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                field(
                  controller: _confirmPasswordController,
                  label: l10n.confirmNewPasswordLabel,
                  obscured: _obscureConfirm,
                  onToggle: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  action: TextInputAction.done,
                  onSubmitted: (_) => _isSubmitting ? null : _submit(),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return l10n.requiredConfirmPasswordError;
                    }
                    if (v != _newPasswordController.text) {
                      return l10n.passwordMismatchError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                HButton(
                  full: true,
                  loading: _isSubmitting,
                  onPressed: _isSubmitting ? null : _submit,
                  label: l10n.updatePassword,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
