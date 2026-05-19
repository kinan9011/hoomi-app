import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';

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
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.securityLoadError),
              TextButton(
                onPressed: () =>
                    ref.read(securityControllerProvider.notifier).load(),
                child: Text(l10n.securityLoadRetry),
              ),
            ],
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
        return const Center(child: CircularProgressIndicator());

      case TotpStep.enabled:
        return state.status.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l10n.securityLoadError),
          data: (status) => _buildEnabledCard(context, l10n, colors, status),
        );
    }
  }

  Widget _buildDisabledCard(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pattern E: 48dp accentSoft icon header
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
                  'Authenticator App',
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
            // Pattern F: FilledButton for setup (accent)
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () =>
                    ref.read(securityControllerProvider.notifier).setupTotp(),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                ),
                child: Text(
                  l10n.securityTotpSetup,
                  style: TextStyle(color: colors.accentInk),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnabledCard(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
    dynamic status,
  ) {
    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pattern E: 48dp accentSoft icon header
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
                  'Authenticator App',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            // TOTP enabled status row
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
            // Regenerate codes button (OutlinedButton — secondary action)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => ref
                    .read(securityControllerProvider.notifier)
                    .regenerateRecoveryCodes(),
                child: Text(l10n.securityTotpRegenerate),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            // Pattern F: FilledButton for remove (danger style)
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () =>
                    ref.read(securityControllerProvider.notifier).disableTotp(),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                ),
                child: Text(
                  'Remove Authenticator',
                  style: TextStyle(color: colors.accentInk),
                ),
              ),
            ),
          ],
        ),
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
      return const Center(child: CircularProgressIndicator());
    }
    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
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
      ),
    );
  }

  Widget _buildPinInputView(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.securityTotpEnterCode,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Pinput(
              controller: _totpCodeController,
              length: 6,
              onCompleted: (code) {
                setState(() => _showPinInput = false);
                ref
                    .read(securityControllerProvider.notifier)
                    .verifyTotp(code);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRecoveryCodesDialog(
    BuildContext context,
    AppLocalizations l10n,
    List<String> codes,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.securityTotpRecoveryCodesTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...codes.map(
                  (code) => Row(
                    children: [
                      Expanded(
                        child: Text(
                          code,
                          style: const TextStyle(fontFamily: 'monospace'),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 18),
                        tooltip: l10n.securityTotpCopyCode,
                        onPressed: () =>
                            Clipboard.setData(ClipboardData(text: code)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextButton.icon(
                  icon: const Icon(Icons.copy_all),
                  label: Text(l10n.securityTotpCopyAll),
                  onPressed: () => Clipboard.setData(
                    ClipboardData(text: codes.join('\n')),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
          ],
        );
      },
    );
  }
}
