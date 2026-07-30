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

  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _groupTokenController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Focus Nodes for keyboard navigation
  final _emailFocus = FocusNode();
  final _groupTokenFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  bool _obscurePassword = true;
  bool _termsAccepted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _groupTokenController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    _emailFocus.dispose();
    _groupTokenFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(HoomiColors colors, {Widget? suffixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.hairlineSoft),
    );
    return InputDecoration(
      filled: true,
      fillColor: colors.surfaceAlt,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: border,
      enabledBorder: border,
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.hairlineSoft.withOpacity(0.5)),
      ),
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
      color: isSubmitting ? colors.inkMuted : colors.ink,
    );

    return AuthFormShell(
      title: l10n.registerHeading,
      subtitle: l10n.registerBody,
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showBackendError) ...[
                AuthErrorBanner(message: l10n.registerBackendError),
                const SizedBox(height: HoomiSpacing.md),
              ],

              // 1. Name Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.nameLabel.toUpperCase(), style: labelStyle),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _nameController,
                    enabled: !isSubmitting,
                    style: fieldStyle,
                    textCapitalization: TextCapitalization.words,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    decoration: _fieldDecoration(colors),
                    onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? l10n.registerNameRequired
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 2. Email Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.email.toUpperCase(), style: labelStyle),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _emailController,
                    focusNode: _emailFocus,
                    enabled: !isSubmitting,
                    style: fieldStyle,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    autofillHints: const [AutofillHints.email],
                    decoration: _fieldDecoration(colors),
                    onFieldSubmitted: (_) => _groupTokenFocus.requestFocus(),
                    validator: (value) {
                      final trimmed = value?.trim() ?? '';
                      if (trimmed.isEmpty) return l10n.registerEmailRequired;
                      if (!RegExp(
                        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                      ).hasMatch(trimmed)) {
                        return l10n.emailInvalidFormat;
                      }
                      return null;
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 3. Group Token Field (Moved above passwords for better UX flow)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.groupTokenLabel.toUpperCase(), style: labelStyle),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _groupTokenController,
                    focusNode: _groupTokenFocus,
                    enabled: !isSubmitting,
                    style: fieldStyle,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration(colors),
                    onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 4. Password Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.password.toUpperCase(), style: labelStyle),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _passwordController,
                    focusNode: _passwordFocus,
                    enabled: !isSubmitting,
                    style: fieldStyle,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newPassword],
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
                        onPressed: isSubmitting
                            ? null
                            : () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                      ),
                    ),
                    onFieldSubmitted: (_) =>
                        _confirmPasswordFocus.requestFocus(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.registerPasswordRequired;
                      }
                      if (value.length < 8) return l10n.passwordTooShort;
                      return null;
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 5. Confirm Password Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.confirmPasswordLabel.toUpperCase(),
                    style: labelStyle,
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _confirmPasswordController,
                    focusNode: _confirmPasswordFocus,
                    enabled: !isSubmitting,
                    style: fieldStyle,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.newPassword],
                    decoration: _fieldDecoration(colors),
                    onFieldSubmitted: (_) => _submit(),
                    validator: (v) => (v == null || v.isEmpty)
                        ? l10n.registerConfirmPasswordRequired
                        : (v != _passwordController.text
                              ? l10n.registerPasswordMismatch
                              : null),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 6. Terms Checkbox
              FormField<bool>(
                initialValue: _termsAccepted,
                validator: (v) =>
                    (v != true) ? l10n.registerTermsRequired : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxListTile(
                      value: _termsAccepted,
                      onChanged: isSubmitting
                          ? null
                          : (v) {
                              setState(() => _termsAccepted = v ?? false);
                              field.didChange(v ?? false);
                            },
                      title: Text(
                        l10n.registerTermsLabel,
                        style: TextStyle(
                          color: isSubmitting ? colors.inkMuted : colors.ink,
                        ),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: colors.accent,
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

              // Submit Button
              FilledButton(
                onPressed: isSubmitting ? null : _submit,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: isSubmitting
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      )
                    : Text(l10n.createAccountCta),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Navigation to Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      l10n.alreadyHaveAccountPrompt,
                      style: TextStyle(color: colors.ink),
                    ),
                  ),
                  TextButton(
                    onPressed: isSubmitting ? null : widget.onSignIn,
                    child: Text(
                      l10n.signInInstead,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: colors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    // Dismiss keyboard on submit
    FocusScope.of(context).unfocus();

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
