import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  final _groupTokenController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _groupTokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authControllerProvider);
    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'register';
    final isSubmitting = authState.status == AuthStatus.authenticating;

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
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(labelText: l10n.nameLabel),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? l10n.nameLabel
                  : null,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(labelText: l10n.email),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                final trimmed = value?.trim() ?? '';
                return trimmed.isEmpty || !trimmed.contains('@')
                    ? l10n.email
                    : null;
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: l10n.password),
              obscureText: true,
              validator: (value) =>
                  (value == null || value.isEmpty) ? l10n.password : null,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _groupTokenController,
              decoration: InputDecoration(
                labelText: l10n.groupTokenLabel,
                helperText: l10n.groupTokenHelper,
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
