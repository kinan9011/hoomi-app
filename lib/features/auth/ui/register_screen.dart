import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../models/auth_models.dart';
import 'auth_error_banner.dart';
import 'auth_fields.dart';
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
  final _groupTokenController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _emailFocus = FocusNode();
  final _groupTokenFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  bool _obscurePassword = true;
  bool _termsAccepted = false;
  bool _submitting = false;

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final authState = ref.watch(authControllerProvider);

    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'register';
    final isSubmitting =
        _submitting || authState.status == AuthStatus.authenticating;

    final fieldStyle = authFieldStyle(context, enabled: !isSubmitting);

    final passwordToggle = PasswordVisibilityButton(
      obscured: _obscurePassword,
      showTooltip: l10n.showPassword,
      hideTooltip: l10n.hidePassword,
      onPressed: isSubmitting
          ? null
          : () => setState(() => _obscurePassword = !_obscurePassword),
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
                AuthErrorBanner(
                  message: authErrorText(
                    l10n,
                    authState.errorKind,
                    fallback: l10n.registerBackendError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],

              AuthFieldLabel(l10n.nameLabel),
              TextFormField(
                key: const Key('register.name'),
                controller: _nameController,
                enabled: !isSubmitting,
                style: fieldStyle,
                textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                decoration: authFieldDecoration(context),
                onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.registerNameRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.email),
              TextFormField(
                key: const Key('register.email'),
                controller: _emailController,
                focusNode: _emailFocus,
                enabled: !isSubmitting,
                style: fieldStyle,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.email],
                decoration: authFieldDecoration(context),
                onFieldSubmitted: (_) => _groupTokenFocus.requestFocus(),
                validator: (value) {
                  final trimmed = value?.trim() ?? '';
                  if (trimmed.isEmpty) return l10n.registerEmailRequired;
                  if (!isPlausibleEmail(trimmed)) {
                    return l10n.emailInvalidFormat;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.groupTokenLabel),
              TextFormField(
                key: const Key('register.groupToken'),
                controller: _groupTokenController,
                focusNode: _groupTokenFocus,
                enabled: !isSubmitting,
                style: fieldStyle,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.next,
                decoration: authFieldDecoration(
                  context,
                  helperText: l10n.authGroupTokenHelper,
                ),
                onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.password),
              TextFormField(
                key: const Key('register.password'),
                controller: _passwordController,
                focusNode: _passwordFocus,
                enabled: !isSubmitting,
                style: fieldStyle,
                obscureText: _obscurePassword,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                decoration: authFieldDecoration(
                  context,
                  suffixIcon: passwordToggle,
                ),
                onFieldSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.registerPasswordRequired;
                  }
                  // Runes, like the backend: an emoji counts once.
                  if (value.runes.length < authMinPasswordLength) {
                    return l10n.passwordTooShort;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.confirmPasswordLabel),
              TextFormField(
                key: const Key('register.confirmPassword'),
                controller: _confirmPasswordController,
                focusNode: _confirmPasswordFocus,
                enabled: !isSubmitting,
                style: fieldStyle,
                obscureText: _obscurePassword,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                decoration: authFieldDecoration(context),
                onFieldSubmitted: (_) => _submit(),
                validator: (v) => (v == null || v.isEmpty)
                    ? l10n.registerConfirmPasswordRequired
                    : (v != _passwordController.text
                          ? l10n.registerPasswordMismatch
                          : null),
              ),
              const SizedBox(height: HoomiSpacing.md),

              FormField<bool>(
                initialValue: _termsAccepted,
                validator: (v) =>
                    (v != true) ? l10n.registerTermsRequired : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CheckboxListTile(
                      key: const Key('register.terms'),
                      value: _termsAccepted,
                      onChanged: isSubmitting
                          ? null
                          : (v) {
                              setState(() => _termsAccepted = v ?? false);
                              field.didChange(v ?? false);
                            },
                      title: Text(
                        l10n.registerTermsLabel,
                        style: hText(
                          context,
                          14.5,
                          color: isSubmitting ? g.inkMuted : g.ink,
                        ),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(g.radius),
                      ),
                      checkboxShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      activeColor: g.accent,
                      checkColor: g.accentInk,
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 12),
                        child: Text(
                          field.errorText!,
                          style: hText(
                            context,
                            13,
                            weight: FontWeight.w700,
                            color: g.danger.fg,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              HButton(
                key: const Key('register.submit'),
                full: true,
                loading: isSubmitting,
                label: l10n.createAccountCta,
                // `loading` ignores taps and keeps the button undimmed.
                onPressed: _submit,
              ),
              const SizedBox(height: HoomiSpacing.md),

              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.alreadyHaveAccountPrompt,
                    style: hText(context, 14.5, color: g.inkSoft),
                  ),
                  HButton.ghost(
                    label: l10n.signInInstead,
                    onPressed: isSubmitting ? null : widget.onSignIn,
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
    if (_submitting) return;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final token = _groupTokenController.text.trim();
    setState(() => _submitting = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .register(
            RegisterRequest(
              token: token.isEmpty ? null : token,
              name: _nameController.text.trim(),
              email: _emailController.text.trim(),
              password: _passwordController.text,
            ),
          );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
    if (!mounted) return;

    if (ref.read(authControllerProvider).status == AuthStatus.unauthenticated) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.registerSuccess)));
      widget.onSignIn();
    }
  }
}
