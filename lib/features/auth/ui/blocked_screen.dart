import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_repository.dart';
import 'auth_error_banner.dart';
import 'auth_form_shell.dart';

class BlockedScreen extends ConsumerStatefulWidget {
  const BlockedScreen({super.key});

  @override
  ConsumerState<BlockedScreen> createState() => _BlockedScreenState();
}

class _BlockedScreenState extends ConsumerState<BlockedScreen> {
  bool _isSubmitting = false;
  bool _submitted = false;
  String? _error;

  final _reasonController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || _submitted) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    try {
      await ref
          .read(authRepositoryProvider)
          .submitUnblockRequest(_reasonController.text.trim());
      if (mounted) {
        setState(() {
          _submitted = true;
        });
      }
    } on AppException catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _error = e.message.isNotEmpty ? e.message : l10n.blockedError;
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

  Widget _buildContent(AppLocalizations l10n, HoomiColors colors) {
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_error != null) ...[
          AuthErrorBanner(message: _error!),
          const SizedBox(height: HoomiSpacing.md),
        ],
        if (_submitted) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.blockedSuccessTitle,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.blockedSuccessBody,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
        if (!_submitted) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.blockedReasonLabel.toUpperCase(), style: labelStyle),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _reasonController,
                  minLines: 3,
                  maxLines: 6,
                  textInputAction: TextInputAction.newline,
                  style: fieldStyle,
                  decoration: _fieldDecoration(colors),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty)
                          ? l10n.blockedReasonRequired
                          : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
        FilledButton(
          onPressed: (_isSubmitting || _submitted) ? null : _submit,
          child: Text(
            _isSubmitting ? l10n.blockedSubmitting : l10n.blockedSubmit,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return AuthFormShell(
      title: l10n.blockedHeading,
      subtitle: l10n.blockedBody,
      child: _buildContent(l10n, colors),
    );
  }
}
