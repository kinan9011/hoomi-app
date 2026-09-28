import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

class SecurityTotpSection extends ConsumerStatefulWidget {
  const SecurityTotpSection({super.key});

  @override
  ConsumerState<SecurityTotpSection> createState() =>
      _SecurityTotpSectionState();
}

class _SecurityTotpSectionState extends ConsumerState<SecurityTotpSection> {
  final _totpCodeController = TextEditingController();
  bool _showPinInput = false;
  bool _codesShown = false;
  bool _isWorking = false;

  @override
  void dispose() {
    _totpCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);

    // Show recovery codes dialog when codes appear after verifyTotp/regenerate
    if (state.recoveryCodes != null && !_codesShown) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_codesShown) {
          _codesShown = true;
          _showRecoveryCodesDialog(context, l10n, state.recoveryCodes!);
        }
      });
    }
    // Reset dialog gate when codes are cleared
    if (state.recoveryCodes == null && _codesShown) {
      _codesShown = false;
    }

    return _buildContent(context, l10n, state);
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    SecurityState state,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    switch (state.totpStep) {
      case TotpStep.idle:
        return state.status.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: l10n.securityLoadError,
            onRetry: () =>
                ref.read(securityControllerProvider.notifier).load(),
            retryLabel: l10n.securityLoadRetry,
          ),
          data: (status) => status.totpEnabled
              ? _buildEnabledCard(context, l10n, colors, status)
              : _buildDisabledCard(context, l10n, colors),
        );

      case TotpStep.setup:
        if (_showPinInput) {
          return _buildPinInputView(context, l10n);
        }
        return _buildQrView(context, l10n, state);

      case TotpStep.verify:
        return const LoadingView();

      case TotpStep.enabled:
        return state.status.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: l10n.securityLoadError,
            onRetry: () =>
                ref.read(securityControllerProvider.notifier).load(),
            retryLabel: l10n.securityLoadRetry,
          ),
          data: (status) => _buildEnabledCard(context, l10n, colors, status),
        );
    }
  }

  Widget _buildDisabledCard(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  Icons.phone_iphone_outlined,
                  color: colors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Text(
                l10n.securityAuthenticatorApp,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.securityTotpDisabledBody,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkMuted,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _isWorking
                  ? null
                  : () => _run(
                        ref.read(securityControllerProvider.notifier).setupTotp,
                      ),
              style: FilledButton.styleFrom(backgroundColor: colors.accent),
              child: Text(
                l10n.securityTotpSetup,
                style: TextStyle(color: colors.accentInk),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnabledCard(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
    TwoFactorStatus status,
  ) {
    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  Icons.phone_iphone_outlined,
                  color: colors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Text(
                l10n.securityAuthenticatorApp,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Icon(Icons.check_circle, color: colors.accent, size: 18),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                l10n.securityTotpEnabled,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.securityTotpRecoveryCodesRemaining(
              status.recoveryCodesRemaining,
            ),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkMuted,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _isWorking
                  ? null
                  : () => _run(
                        ref
                            .read(securityControllerProvider.notifier)
                            .regenerateRecoveryCodes,
                      ),
              child: Text(l10n.securityTotpRegenerate),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _isWorking ? null : () => _confirmDisableTotp(context, l10n),
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              child: Text(
                l10n.securityRemoveAuthenticator,
                style: TextStyle(color: colors.accentInk),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQrView(
    BuildContext context,
    AppLocalizations l10n,
    SecurityState state,
  ) {
    final theme = Theme.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final pendingSetup = state.pendingSetup;
    if (pendingSetup == null) {
      return const LoadingView();
    }
    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.securityTotpScan, style: theme.textTheme.bodyMedium),
          const SizedBox(height: HoomiSpacing.md),
          Center(
            child: QrImageView(
              data: pendingSetup.qrCodeURI,
              version: QrVersions.auto,
              size: 200.0,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          SelectableText(
            pendingSetup.secret,
            style: theme.textTheme.bodySmall?.copyWith(
              fontFamily: 'monospace',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: () => setState(() => _showPinInput = true),
            style: FilledButton.styleFrom(backgroundColor: colors.accent),
            child: Text(
              l10n.securityTotpEnable,
              style: TextStyle(color: colors.accentInk),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinInputView(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.securityTotpEnterCode, style: theme.textTheme.bodyMedium),
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final pinWidth = ((constraints.maxWidth - 40) / 6).clamp(
                36.0,
                56.0,
              );
              return Pinput(
                controller: _totpCodeController,
                length: 6,
                defaultPinTheme: PinTheme(
                  width: pinWidth,
                  height: 56,
                  textStyle: theme.textTheme.titleLarge,
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.colorScheme.outline),
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusMd,
                    ),
                  ),
                ),
                onCompleted: (code) {
                  setState(() => _showPinInput = false);
                  _run(
                    () => ref
                        .read(securityControllerProvider.notifier)
                        .verifyTotp(code),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  void _showRecoveryCodesDialog(
    BuildContext context,
    AppLocalizations l10n,
    List<String> codes,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (sheetContext) {
        final colors = Theme.of(sheetContext).extension<HoomiColors>()!;
        final theme = Theme.of(sheetContext);
        return Padding(
          padding: EdgeInsets.only(
            left: HoomiOneUi.minimumSideMargin,
            right: HoomiOneUi.minimumSideMargin,
            top: HoomiOneUi.sectionSpacing,
            bottom: HoomiOneUi.sectionSpacing +
                MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 32,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                l10n.securityTotpRecoveryCodesTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              ...codes.map(
                (code) => Container(
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceAlt,
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          code,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontFamily: 'monospace',
                            color: colors.ink,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 18),
                        tooltip: l10n.securityTotpCopyCode,
                        onPressed: () => _copyText(context, code, l10n),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.icon(
                icon: const Icon(Icons.copy_all),
                label: Text(l10n.securityTotpCopyAll),
                onPressed: () => _copyText(context, codes.join('\n'), l10n),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: Text(l10n.cancel),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDisableTotp(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.phonelink_erase_outlined,
        title: l10n.securityDisableTotpTitle,
        description: l10n.securityDisableTotpBody,
        destructiveLabel: l10n.securityDisableTotpConfirm,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            _run(ref.read(securityControllerProvider.notifier).disableTotp),
      ),
    );
  }

  Future<void> _copyText(
    BuildContext context,
    String text,
    AppLocalizations l10n,
  ) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.securityCopied)));
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_isWorking) return;
    setState(() => _isWorking = true);
    await action();
    if (mounted) setState(() => _isWorking = false);
  }
}
