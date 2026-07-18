import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_repository.dart';
import 'auth_error_banner.dart';
import 'auth_form_shell.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  bool _isSubmitting = false;
  bool _success = false;
  String? _error;

  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    // 1. Dismiss keyboard on submit for better UX
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    try {
      await ref
          .read(authRepositoryProvider)
          .forgotPassword(_emailController.text.trim());
      if (mounted) {
        setState(() {
          _success = true;
        });
      }
    } on AppException catch (e) {
      printError(e, null, '[ForgotPasswordScreen] _submit failed');
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _error = e.message.isNotEmpty ? e.message : l10n.forgotPasswordError;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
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

  Widget _buildSuccess(AppLocalizations l10n, HoomiColors colors) {
    return Column(
      key: const ValueKey('success_view'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 2. Added visual confirmation icon
        Icon(Icons.mark_email_read_outlined, size: 64, color: colors.accent),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.forgotPasswordSuccessTitle,
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.forgotPasswordSuccessBody,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: HoomiSpacing.lg),
        Center(
          child: TextButton(
            onPressed: () => setState(() => _success = false),
            child: Text(l10n.forgotPasswordSendAgain),
          ),
        ),
      ],
    );
  }

  Widget _buildForm(AppLocalizations l10n, HoomiColors colors) {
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

    return Column(
      key: const ValueKey('form_view'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_error != null) ...[
          AuthErrorBanner(message: _error!),
          const SizedBox(height: HoomiSpacing.md),
        ],
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.email.toUpperCase(), style: labelStyle),
              const SizedBox(height: 4),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                // 3. Added autofill hints for seamless UX
                autofillHints: const [AutofillHints.email],
                style: fieldStyle,
                decoration: _fieldDecoration(colors),
                validator: (v) {
                  final trimmed = v?.trim() ?? '';
                  return trimmed.isEmpty
                      ? l10n.forgotPasswordEmailRequired
                      : (!trimmed.contains('@')
                            ? l10n.forgotPasswordEmailInvalid
                            : null);
                },
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        FilledButton(
          onPressed: _isSubmitting ? null : _submit,
          // 4. Added explicit UI loading feedback inside the button
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isSubmitting) ...[
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                _isSubmitting
                    ? l10n.forgotPasswordSubmitting
                    : l10n.forgotPasswordSubmit,
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(),
      ),
      body: SafeArea(
        child: AuthFormShell(
          title: l10n.forgotPasswordHeading,
          subtitle: l10n.forgotPasswordBody,
          // 5. Added AnimatedSwitcher for a premium, non-jarring state transition
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: _success
                ? _buildSuccess(l10n, colors)
                : _buildForm(l10n, colors),
          ),
        ),
      ),
    );
  }
}
