import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../data/auth_repository.dart';
import '../models/auth_models.dart';
import 'auth_error_banner.dart';
import 'auth_fields.dart';
import 'auth_form_shell.dart';

/// Shown while the signed-in account is blocked. The user can ask an admin
/// to restore access, re-check after a decision, or sign out.
class BlockedScreen extends ConsumerStatefulWidget {
  const BlockedScreen({super.key});

  @override
  ConsumerState<BlockedScreen> createState() => _BlockedScreenState();
}

class _BlockedScreenState extends ConsumerState<BlockedScreen> {
  bool _isSubmitting = false;
  bool _isRefreshing = false;
  bool _isSigningOut = false;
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

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _loadUnblockRequest() async {
    UnblockRequest? request;
    try {
      request = await ref.read(authRepositoryProvider).fetchUnblockRequest();
    } catch (e) {
      // Could not load: fall back to the request form. A duplicate submit is
      // answered with 409, which we treat as "pending".
      printLog('[BlockedScreen] _loadUnblockRequest failed: $e');
    }
    if (!mounted) return;
    setState(() {
      _unblockRequest = request;
      _isLoadingRequest = false;
    });
  }

  Future<void> _submit() async {
    if (_isSubmitting || _submitted) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    try {
      await ref
          .read(authRepositoryProvider)
          .submitUnblockRequest(_reasonController.text.trim());
      if (mounted) setState(() => _submitted = true);
    } on ConflictException {
      // Already pending server-side — show that instead of an error.
      if (mounted) setState(() => _submitted = true);
    } catch (e, st) {
      printError(e, st, '[BlockedScreen] submitUnblockRequest failed');
      if (mounted) {
        setState(() => _error = AppLocalizations.of(context)!.blockedError);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  /// Re-reads the account: if an admin unblocked it, the router moves on.
  Future<void> _refresh() async {
    if (_isRefreshing) return;
    setState(() => _isRefreshing = true);
    await ref.read(authControllerProvider.notifier).refreshCurrentUser();
    if (!mounted) return;
    await _loadUnblockRequest();
    if (mounted) setState(() => _isRefreshing = false);
  }

  Future<void> _signOut() async {
    if (_isSigningOut) return;
    setState(() => _isSigningOut = true);
    await ref.read(authControllerProvider.notifier).logout();
    if (mounted) setState(() => _isSigningOut = false);
  }

  Widget _statusCard({
    required HTone tone,
    required IconData icon,
    required String title,
    required String body,
  }) {
    return Semantics(
      container: true,
      liveRegion: true,
      child: HBanner(
        tone: tone,
        icon: icon,
        title: title,
        subtitle: body,
        margin: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildForm(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_error != null) ...[
          AuthErrorBanner(message: _error!),
          const SizedBox(height: HoomiSpacing.md),
        ],
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthFieldLabel(l10n.blockedReasonLabel),
              TextFormField(
                key: const Key('blocked.reason'),
                controller: _reasonController,
                enabled: !_isSubmitting,
                minLines: 3,
                maxLines: 6,
                maxLength: 1000,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                textCapitalization: TextCapitalization.sentences,
                style: authFieldStyle(context),
                decoration: authFieldDecoration(context, pill: false),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.blockedReasonRequired
                    : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        HButton(
          key: const Key('blocked.submit'),
          full: true,
          onPressed: _isSubmitting ? null : _submit,
          label: _isSubmitting ? l10n.blockedSubmitting : l10n.blockedSubmit,
        ),
      ],
    );
  }

  Widget _buildContent(AppLocalizations l10n) {
    if (_isLoadingRequest) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    final status = _submitted ? UnblockStatus.pending : _unblockRequest?.status;
    switch (status) {
      case UnblockStatus.pending:
        return _statusCard(
          tone: HTone.info,
          icon: Icons.schedule_rounded,
          title: l10n.blockedPendingTitle,
          body: l10n.blockedPendingBody,
        );
      case UnblockStatus.approved:
        // Approved but still blocked here (stale session data, or blocked
        // again later): checking status re-reads the account.
        return _statusCard(
          tone: HTone.ok,
          icon: Icons.check_circle_rounded,
          title: l10n.authBlockedApprovedTitle,
          body: l10n.authBlockedApprovedBody,
        );
      case UnblockStatus.denied:
        final reason = _unblockRequest?.reason?.trim() ?? '';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _statusCard(
              tone: HTone.warn,
              icon: Icons.warning_amber_rounded,
              title: l10n.blockedDeniedTitle,
              body: reason.isEmpty
                  ? l10n.authBlockedDeniedNoReason
                  : l10n.blockedDeniedBody(reason),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _buildForm(l10n),
          ],
        );
      case null:
        return _buildForm(l10n);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AuthFormShell(
      title: l10n.blockedHeading,
      subtitle: l10n.blockedBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildContent(l10n),
          const SizedBox(height: HoomiSpacing.lg),
          // Two secondary actions; a Wrap keeps long translations readable
          // on narrow phones instead of squeezing each button.
          Wrap(
            alignment: WrapAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              HButton.glass(
                key: const Key('blocked.refresh'),
                icon: Icons.refresh_rounded,
                loading: _isRefreshing,
                onPressed: _isSigningOut || _isLoadingRequest ? null : _refresh,
                label: l10n.authBlockedCheckStatus,
              ),
              HButton.ghost(
                key: const Key('blocked.signOut'),
                icon: Icons.logout_rounded,
                loading: _isSigningOut,
                onPressed: _isRefreshing ? null : _signOut,
                label: l10n.signOut,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
