import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';
import 'reauth_dialog.dart';
import 'security_method_card.dart';

class SecurityTotpSection extends ConsumerStatefulWidget {
  const SecurityTotpSection({super.key});

  @override
  ConsumerState<SecurityTotpSection> createState() =>
      _SecurityTotpSectionState();
}

class _SecurityTotpSectionState extends ConsumerState<SecurityTotpSection> {
  final _codeController = TextEditingController();
  bool _isWorking = false;
  bool _codeRejected = false;

  SecurityController get _notifier =>
      ref.read(securityControllerProvider.notifier);

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);
    final pendingSetup = state.pendingSetup;

    if (state.totpStep == TotpStep.setup && pendingSetup != null) {
      return _buildSetup(context, l10n, pendingSetup);
    }
    return state.status.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: LoadingView(),
      ),
      error: (_, _) => HoomiInlineErrorBanner(
        message: l10n.securityLoadError,
        retryLabel: l10n.securityLoadRetry,
        onRetry: _notifier.load,
      ),
      data: (status) => status.totpEnabled
          ? _buildEnabled(context, l10n, status)
          : _buildDisabled(l10n),
    );
  }

  Widget _buildDisabled(AppLocalizations l10n) {
    return SecurityMethodCard(
      icon: Icons.phone_iphone_outlined,
      title: l10n.securityAuthenticatorApp,
      children: [
        SecurityMethodBody(l10n.securityTotpDisabledBody),
        const SizedBox(height: HoomiSpacing.md),
        FilledButton.icon(
          onPressed: _isWorking ? null : _startSetup,
          icon: _isWorking ? const _ButtonProgress() : const Icon(Icons.add),
          label: Text(l10n.securityTotpSetup),
        ),
      ],
    );
  }

  Widget _buildEnabled(
    BuildContext context,
    AppLocalizations l10n,
    TwoFactorStatus status,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final lowOnCodes = status.recoveryCodesRemaining <= 2;
    return SecurityMethodCard(
      icon: Icons.phone_iphone_outlined,
      title: l10n.securityAuthenticatorApp,
      children: [
        _StatusLine(
          icon: Icons.check_circle,
          color: colors.accent,
          text: l10n.securityTotpEnabled,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        _StatusLine(
          icon: lowOnCodes ? Icons.warning_amber_rounded : Icons.key_outlined,
          color: lowOnCodes ? colors.danger : colors.inkMuted,
          text: l10n.securityTotpRecoveryCodesRemaining(
            status.recoveryCodesRemaining,
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        OutlinedButton.icon(
          onPressed: _isWorking ? null : () => _confirmRegenerate(l10n),
          icon: _isWorking
              ? const _ButtonProgress()
              : const Icon(Icons.refresh),
          label: Text(l10n.securityTotpRegenerate),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: colors.danger),
          onPressed: _isWorking ? null : () => _confirmDisable(l10n),
          icon: const Icon(Icons.phonelink_erase_outlined),
          label: Text(l10n.securityRemoveAuthenticator),
        ),
      ],
    );
  }

  Widget _buildSetup(
    BuildContext context,
    AppLocalizations l10n,
    TotpSetupResponse setup,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return SecurityMethodCard(
      icon: Icons.qr_code_2,
      title: l10n.securityTotpSection,
      children: [
        SecurityMethodBody(l10n.securityTotpScan),
        const SizedBox(height: HoomiSpacing.md),
        Center(
          // Always dark-on-white so the code stays scannable in dark mode.
          child: Container(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: QrImageView(
              data: setup.qrCodeURI,
              version: QrVersions.auto,
              size: 184,
              backgroundColor: Colors.white,
              semanticsLabel: l10n.securityTotpScan,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        // Same-device setup: hand the otpauth:// URI to an installed app.
        TextButton.icon(
          onPressed: () => _openInAuthenticator(setup.qrCodeURI, l10n),
          icon: const Icon(Icons.open_in_new),
          label: Text(l10n.securityTotpOpenApp),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          l10n.securityTotpSecretLabel,
          style: theme.textTheme.labelMedium?.copyWith(color: colors.inkMuted),
        ),
        Row(
          children: [
            Expanded(
              child: SelectableText(
                setup.secret,
                textDirection: TextDirection.ltr,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                  color: colors.ink,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.copy),
              tooltip: l10n.securityTotpCopySecret,
              onPressed: () => _copy(setup.secret, l10n),
            ),
          ],
        ),
        const Divider(height: HoomiSpacing.xl),
        SecurityMethodBody(l10n.securityTotpEnterCode),
        const SizedBox(height: HoomiSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final pinWidth = ((constraints.maxWidth - 40) / 6).clamp(
              36.0,
              56.0,
            );
            PinTheme pinTheme(Color border) => PinTheme(
              width: pinWidth,
              height: 56,
              textStyle: theme.textTheme.titleLarge,
              decoration: BoxDecoration(
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
            );
            // Digits read left-to-right in every locale.
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Pinput(
                controller: _codeController,
                length: 6,
                enabled: !_isWorking,
                forceErrorState: _codeRejected,
                defaultPinTheme: pinTheme(theme.colorScheme.outline),
                focusedPinTheme: pinTheme(colors.accent),
                errorPinTheme: pinTheme(colors.danger),
                onChanged: (_) {
                  if (_codeRejected) setState(() => _codeRejected = false);
                },
                onCompleted: (code) => _verify(code, l10n),
              ),
            );
          },
        ),
        if (_codeRejected) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.securityTotpCodeInvalid,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.danger),
            ),
          ),
        ],
        if (_isWorking) ...[
          const SizedBox(height: HoomiSpacing.md),
          const Center(child: _ButtonProgress()),
        ],
        const SizedBox(height: HoomiSpacing.sm),
        TextButton(
          onPressed: _isWorking ? null : _cancelSetup,
          child: Text(l10n.cancel),
        ),
      ],
    );
  }

  // ---- Actions -------------------------------------------------------------

  Future<void> _startSetup() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _busy(_notifier.setupTotp);
    if (!ok && mounted) _snack(l10n.securityActionError);
  }

  void _cancelSetup() {
    _codeController.clear();
    setState(() => _codeRejected = false);
    _notifier.cancelTotpSetup();
  }

  Future<void> _verify(String code, AppLocalizations l10n) async {
    final codes = await _busy(() => _notifier.verifyTotp(code));
    if (!mounted) return;
    if (codes == null) {
      _codeController.clear();
      setState(() => _codeRejected = true);
      return;
    }
    _codeController.clear();
    _snack(l10n.securityTotpTurnedOn);
    await _showRecoveryCodes(codes, l10n);
  }

  Future<void> _confirmRegenerate(AppLocalizations l10n) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.refresh,
        title: l10n.securityRegenerateCodesTitle,
        description: l10n.securityRegenerateCodesBody,
        destructiveLabel: l10n.securityRegenerateCodesConfirm,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          List<String>? codes;
          final ran = await _busy(
            () => withReauth(context, (reauth) async {
              codes = await _notifier.regenerateRecoveryCodes(reauth: reauth);
              return true;
            }),
          );
          if (!mounted || ran == null) return; // cancelled at the password
          if (codes == null) {
            _snack(l10n.securityActionError);
          } else {
            await _showRecoveryCodes(codes!, l10n);
          }
        },
      ),
    );
  }

  Future<void> _confirmDisable(AppLocalizations l10n) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.phonelink_erase_outlined,
        title: l10n.securityDisableTotpTitle,
        description: l10n.securityDisableTotpBody,
        destructiveLabel: l10n.securityDisableTotpConfirm,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final ok = await _busy(
            () => withReauth(
              context,
              (reauth) => _notifier.disableTotp(reauth: reauth),
            ),
          );
          if (mounted && ok != null) {
            _snack(ok ? l10n.securityTotpTurnedOff : l10n.securityActionError);
          }
        },
      ),
    );
  }

  Future<void> _showRecoveryCodes(List<String> codes, AppLocalizations l10n) =>
      showRecoveryCodesSheet(context, codes);

  Future<void> _openInAuthenticator(String uri, AppLocalizations l10n) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(uri),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
    if (!opened && mounted) _snack(l10n.securityTotpOpenAppFailed);
  }

  Future<void> _copy(String text, AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) _snack(l10n.securityCopied);
  }

  void _snack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<T> _busy<T>(Future<T> Function() action) async {
    setState(() => _isWorking = true);
    try {
      return await action();
    } finally {
      if (mounted) setState(() => _isWorking = false);
    }
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: HoomiOneUi.body(context)?.copyWith(color: colors.inkMuted),
          ),
        ),
      ],
    );
  }
}

/// One-time display: the user must tap "I've saved them" to close.
Future<void> showRecoveryCodesSheet(BuildContext context, List<String> codes) {
  final messenger = ScaffoldMessenger.of(context);
  final copied = AppLocalizations.of(context)!.securityCopied;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    useSafeArea: true,
    builder: (_) => RecoveryCodesSheet(
      codes: codes,
      onCopy: (text) async {
        await Clipboard.setData(ClipboardData(text: text));
        messenger.showSnackBar(SnackBar(content: Text(copied)));
      },
    ),
  );
}

class RecoveryCodesSheet extends StatelessWidget {
  const RecoveryCodesSheet({
    super.key,
    required this.codes,
    required this.onCopy,
  });

  final List<String> codes;
  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiOneUi.sectionSpacing),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.key_outlined, size: 32, color: colors.accent),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.securityTotpRecoveryCodesTitle,
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.securityTotpRecoveryCodesBody,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final code in codes)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceAlt,
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: SelectableText(
                    code,
                    textDirection: TextDirection.ltr,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontFamily: 'monospace',
                      color: colors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.lg),
          OutlinedButton.icon(
            icon: const Icon(Icons.copy_all),
            label: Text(l10n.securityTotpCopyAll),
            onPressed: () => onCopy(codes.join('\n')),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.securityTotpRecoveryCodesDone),
          ),
        ],
      ),
    );
  }
}

class _ButtonProgress extends StatelessWidget {
  const _ButtonProgress();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 18,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}
