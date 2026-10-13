import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/settings_repository.dart';
import '../../../core/widgets/responsive_scaffold.dart';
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
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.passwordUpdatedNote)));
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              settingsErrorText(l10n, e, fallback: l10n.changePasswordError),
            ),
          ),
        );
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.changePasswordTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _currentPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.currentPasswordLabel,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureCurrent ? Icons.visibility_off : Icons.visibility,
                    ),
                    tooltip: _obscureCurrent
                        ? l10n.showPassword
                        : l10n.hidePassword,
                    onPressed: () =>
                        setState(() => _obscureCurrent = !_obscureCurrent),
                  ),
                ),
                obscureText: _obscureCurrent,
                autofillHints: const [AutofillHints.password],
                textInputAction: TextInputAction.next,
                validator: (v) => (v == null || v.isEmpty)
                    ? l10n.requiredCurrentPasswordError
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _newPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.newPasswordLabel,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureNew ? Icons.visibility_off : Icons.visibility,
                    ),
                    tooltip: _obscureNew
                        ? l10n.showPassword
                        : l10n.hidePassword,
                    onPressed: () => setState(() => _obscureNew = !_obscureNew),
                  ),
                ),
                obscureText: _obscureNew,
                autofillHints: const [AutofillHints.newPassword],
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return l10n.requiredNewPasswordError;
                  }
                  if (v.length < 8) return l10n.passwordTooShort;
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.confirmNewPasswordLabel,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                    ),
                    tooltip: _obscureConfirm
                        ? l10n.showPassword
                        : l10n.hidePassword,
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
                obscureText: _obscureConfirm,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _isSubmitting ? null : _submit(),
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
              const SizedBox(height: HoomiSpacing.md),
              FilledButton(
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.updatePassword),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
