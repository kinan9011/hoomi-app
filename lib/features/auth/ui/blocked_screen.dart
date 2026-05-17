import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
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

  Widget _buildContent(AppLocalizations l10n) {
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
            child: TextFormField(
              controller: _reasonController,
              minLines: 3,
              maxLines: 6,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                labelText: l10n.blockedReasonLabel,
                alignLabelWithHint: true,
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty)
                      ? l10n.blockedReasonRequired
                      : null,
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

    return AuthFormShell(
      title: l10n.blockedHeading,
      subtitle: l10n.blockedBody,
      child: _buildContent(l10n),
    );
  }
}
