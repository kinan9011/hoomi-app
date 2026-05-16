import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:qr_flutter/qr_flutter.dart';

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
    final theme = Theme.of(context);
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityTotpSection,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _buildContent(context, l10n, theme, state),
      ],
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    SecurityState state,
  ) {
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
              ? _buildEnabledCard(context, l10n, theme, status)
              : _buildDisabledCard(l10n),
        );

      case TotpStep.setup:
        if (_showPinInput) {
          return _buildPinInputView(l10n, theme);
        }
        return _buildQrView(l10n, theme, state);

      case TotpStep.verify:
        return const Center(child: CircularProgressIndicator());

      case TotpStep.enabled:
        return state.status.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l10n.securityLoadError),
          data: (status) => _buildEnabledCard(context, l10n, theme, status),
        );
    }
  }

  Widget _buildDisabledCard(AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.securityTotpDisabledBody),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: () =>
                  ref.read(securityControllerProvider.notifier).setupTotp(),
              child: Text(l10n.securityTotpSetup),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnabledCard(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    dynamic status,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.check_circle, color: theme.colorScheme.primary),
                const SizedBox(width: HoomiSpacing.sm),
                Text(
                  l10n.securityTotpEnabled,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.securityTotpRecoveryCodesRemaining(
                status.recoveryCodesRemaining,
              ),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton(
              onPressed: () => ref
                  .read(securityControllerProvider.notifier)
                  .regenerateRecoveryCodes(),
              child: Text(l10n.securityTotpRegenerate),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
                side: BorderSide(color: theme.colorScheme.error),
              ),
              onPressed: () =>
                  ref.read(securityControllerProvider.notifier).disableTotp(),
              child: Text(l10n.securityTotpDisable),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrView(
    AppLocalizations l10n,
    ThemeData theme,
    SecurityState state,
  ) {
    final pendingSetup = state.pendingSetup;
    if (pendingSetup == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Card(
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
              child: Text(l10n.securityTotpEnable),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinInputView(AppLocalizations l10n, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.securityTotpEnterCode, style: theme.textTheme.bodyMedium),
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
