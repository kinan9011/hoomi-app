import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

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
  bool _obscureConfirmPassword = true;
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

  InputDecoration _fieldDecoration(HoomiColors colors, {Widget? suffixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.hairlineSoft),
    );
    return InputDecoration(
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: colors.surfaceAlt,
      floatingLabelBehavior: FloatingLabelBehavior.never,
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

    final fieldTextStyle = TextStyle(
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

            // NAME field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.nameLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _nameController,
                  style: fieldTextStyle,
                  decoration: _fieldDecoration(colors),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? l10n.registerNameRequired
                      : null,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // EMAIL field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.email.toUpperCase(), style: labelStyle),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _emailController,
                  style: fieldTextStyle,
                  decoration: _fieldDecoration(colors),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) return l10n.registerEmailRequired;
                    if (!trimmed.contains('@')) return l10n.registerEmailInvalid;
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // PASSWORD field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.password.toUpperCase(), style: labelStyle),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _passwordController,
                  style: fieldTextStyle,
                  obscureText: _obscurePassword,
                  decoration: _fieldDecoration(
                    colors,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty)
                          ? l10n.registerPasswordRequired
                          : null,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // CONFIRM PASSWORD field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.confirmPasswordLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _confirmPasswordController,
                  style: fieldTextStyle,
                  obscureText: _obscureConfirmPassword,
                  decoration: _fieldDecoration(
                    colors,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () => setState(
                        () => _obscureConfirmPassword = !_obscureConfirmPassword,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.registerConfirmPasswordRequired;
                    }
                    if (value != _passwordController.text) {
                      return l10n.registerPasswordMismatch;
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // GROUP TOKEN field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.groupTokenLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _groupTokenController,
                  style: fieldTextStyle,
                  decoration: _fieldDecoration(colors),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.groupTokenHelper,
                  style: TextStyle(fontSize: 12, color: colors.inkSoft),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // TERMS checkbox
            FormField<bool>(
              validator: (_) =>
                  _termsAccepted ? null : l10n.registerTermsRequired,
              builder: (field) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    value: _termsAccepted,
                    onChanged: isSubmitting
                        ? null
                        : (v) => setState(() => _termsAccepted = v ?? false),
                    activeColor: colors.accent,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    title: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 14, color: colors.inkSoft),
                        children: [
                          TextSpan(text: '${l10n.registerTermsPrefix} '),
                          TextSpan(
                            text: l10n.termsOfServiceLabel,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: colors.accent,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => launchUrl(
                                    Uri.parse('https://hoomi.app/terms'),
                                    mode: LaunchMode.externalApplication,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (field.errorText != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 12, top: 4),
                      child: Text(
                        field.errorText!,
                        style: TextStyle(fontSize: 12, color: colors.danger),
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
