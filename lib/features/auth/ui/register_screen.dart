import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../models/auth_models.dart';
import 'auth_error_banner.dart';
import 'auth_form_shell.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key, required this.onSignIn});

  final VoidCallback onSignIn;

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _groupTokenController = TextEditingController();

  bool _obscurePassword = true;
  bool _termsAccepted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _groupTokenController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(
    HoomiColors colors, {
    Widget? suffixIcon,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.hairlineSoft),
    );
    return InputDecoration(
      filled: true,
      fillColor: colors.surfaceAlt,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.accent, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.danger, width: 1.5),
      ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final authState = ref.watch(authControllerProvider);
    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'register';
    final isSubmitting = authState.status == AuthStatus.authenticating;

    final labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
      color: colors.inkMuted,
    );
    final fieldStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: colors.ink,
    );

    return AuthFormShell(
      title: l10n.registerHeading,
      subtitle: l10n.registerBody,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showBackendError) ...[
              AuthErrorBanner(message: l10n.registerBackendError),
              const SizedBox(height: HoomiSpacing.md),
            ],
            // Name field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.nameLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _nameController,
                  style: fieldStyle,
                  decoration: _fieldDecoration(colors),
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? l10n.registerNameRequired
                          : null,
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Email field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.email.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _emailController,
                  style: fieldStyle,
                  decoration: _fieldDecoration(colors),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) return l10n.registerEmailRequired;
                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)) return l10n.emailInvalidFormat;
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Password field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.password.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _passwordController,
                  style: fieldStyle,
                  obscureText: _obscurePassword,
                  decoration: _fieldDecoration(
                    colors,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: colors.inkMuted,
                      ),
                      tooltip: _obscurePassword
                          ? l10n.showPassword
                          : l10n.hidePassword,
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return l10n.registerPasswordRequired;
                    if (value.length < 8) return l10n.passwordTooShort;
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Group token field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.groupTokenLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _groupTokenController,
                  style: fieldStyle,
                  decoration: _fieldDecoration(colors),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Confirm password field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.confirmPasswordLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _confirmPasswordController,
                  style: fieldStyle,
                  obscureText: true,
                  decoration: _fieldDecoration(colors),
                  validator: (v) => (v == null || v.isEmpty)
                      ? l10n.registerConfirmPasswordRequired
                      : (v != _passwordController.text ? l10n.registerPasswordMismatch : null),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Terms checkbox
            FormField<bool>(
              initialValue: _termsAccepted,
              validator: (v) => (v != true) ? l10n.registerTermsRequired : null,
              builder: (field) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    value: _termsAccepted,
                    onChanged: (v) {
                      setState(() => _termsAccepted = v ?? false);
                      field.didChange(v ?? false);
                    },
                    title: Text(l10n.registerTermsLabel),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  if (field.hasError)
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        field.errorText!,
                        style: TextStyle(color: colors.danger, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: isSubmitting ? null : _submit,
              child: Text(
                isSubmitting ? l10n.registerLoading : l10n.createAccountCta,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(child: Text(l10n.alreadyHaveAccountPrompt)),
                TextButton(
                  onPressed: isSubmitting ? null : widget.onSignIn,
                  child: Text(l10n.signInInstead),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    await ref
        .read(authControllerProvider.notifier)
        .register(
          RegisterRequest(
            token: _groupTokenController.text.trim().isEmpty
                ? null
                : _groupTokenController.text.trim(),
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );

    if (!mounted) {
      return;
    }

    if (ref.read(authControllerProvider).status == AuthStatus.unauthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.registerSuccess)),
      );
      widget.onSignIn();
    }
  }
}
