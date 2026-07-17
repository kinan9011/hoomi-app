import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_repository.dart';
import '../models/auth_models.dart';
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
  UnblockRequest? _unblockRequest;
  bool _isLoadingRequest = true;

  final _reasonController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadUnblockRequest();
  }

  Future<void> _loadUnblockRequest() async {
    try {
      final request = await ref
          .read(authRepositoryProvider)
          .fetchUnblockRequest();
      if (mounted) {
        setState(() {
          _unblockRequest = request;
          _isLoadingRequest = false;
        });
      }
    } catch (e) {
      printLog('[BlockedScreen] _loadUnblockRequest failed: $e');
      if (mounted) {
        setState(() => _isLoadingRequest = false);
      }
    }
  }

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
      printError(e, null, '[BlockedScreen] submitUnblockRequest failed');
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

  Widget _buildPendingCard(AppLocalizations l10n, HoomiColors colors) {
    return Container(
      decoration: BoxDecoration(
        color: colors.info.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.info.withValues(alpha: 0.40)),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schedule_outlined, color: colors.info, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                l10n.blockedPendingTitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.blockedPendingBody,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkSoft,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeniedCard(AppLocalizations l10n, HoomiColors colors) {
    return Container(
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.warning.withValues(alpha: 0.40)),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.warning_amber_outlined,
                color: colors.warning,
                size: 20,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                l10n.blockedDeniedTitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.blockedDeniedBody(_unblockRequest?.reason ?? ''),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkSoft,
              height: 1.5,
            ),
          ),
        ],
      ),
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_error != null) ...[
          AuthErrorBanner(message: _error!),
          const SizedBox(height: HoomiSpacing.md),
        ],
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
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.blockedReasonRequired
                    : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        FilledButton(
          onPressed: _isSubmitting ? null : _submit,
          child: Text(
            _isSubmitting ? l10n.blockedSubmitting : l10n.blockedSubmit,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(AppLocalizations l10n, HoomiColors colors) {
    if (_isLoadingRequest) {
      // State 1: Loading
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    if (_submitted || _unblockRequest?.status == UnblockStatus.pending) {
      // State 3: Pending — server-reported or optimistic post-submit
      return _buildPendingCard(l10n, colors);
    }

    if (_unblockRequest?.status == UnblockStatus.denied) {
      // State 4: Denied — show denial card above re-submit form
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDeniedCard(l10n, colors),
          const SizedBox(height: HoomiSpacing.md),
          _buildForm(l10n, colors),
        ],
      );
    }

    // State 2: No request (null) or fetch error — show form (existing behavior)
    return _buildForm(l10n, colors);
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
