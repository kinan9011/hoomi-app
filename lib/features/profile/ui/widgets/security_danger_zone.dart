import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/settings_card.dart';
import '../../../../core/widgets/settings_tile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/profile_controller.dart';
import '../../data/security_controller.dart';

class SecurityDangerZone extends ConsumerWidget {
  const SecurityDangerZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final userEmail = ref.watch(
      profileControllerProvider.select(
        (state) => state.valueOrNull?.email ?? '',
      ),
    );
    final isDeleting = ref.watch(
      securityControllerProvider.select((state) => state.isDeleting),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityDangerZone,
          style: HoomiOneUi.title(context)?.copyWith(
            color: theme.colorScheme.error,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SettingsCard(
          children: [
            SettingsTile(
              icon: Icons.delete_forever,
              title: l10n.securityDeleteAccount,
              subtitle: l10n.securityDeleteAccountBody,
              isDestructive: true,
              onTap: isDeleting || userEmail.isEmpty
                  ? null
                  : () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(HoomiOneUi.focusBlockRadius),
                        ),
                      ),
                      builder: (_) => _DeleteAccountSheet(userEmail: userEmail),
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DeleteAccountSheet extends ConsumerStatefulWidget {
  const _DeleteAccountSheet({required this.userEmail});

  final String userEmail;

  @override
  ConsumerState<_DeleteAccountSheet> createState() =>
      _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends ConsumerState<_DeleteAccountSheet> {
  final _emailController = TextEditingController();
  bool _showError = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _deleteAccount() async {
    setState(() => _showError = false);
    await ref.read(securityControllerProvider.notifier).deleteAccount();
    if (!mounted) return;
    final failed = ref.read(securityControllerProvider).sectionError != null;
    if (failed) {
      setState(() => _showError = true);
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final isDeleting = ref.watch(
      securityControllerProvider.select((state) => state.isDeleting),
    );
    final emailMatches = _emailController.text.trim() == widget.userEmail;

    return Padding(
      padding: EdgeInsets.only(
        left: HoomiOneUi.minimumSideMargin,
        right: HoomiOneUi.minimumSideMargin,
        top: HoomiOneUi.sectionSpacing,
        bottom:
            HoomiOneUi.sectionSpacing + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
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

          // Danger icon header
          Center(
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: colors.danger.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.delete_forever, size: 28, color: colors.danger),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Title
          Text(
            l10n.securityDeleteAccountTitle,
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),

          // Description
          Text(
            l10n.securityDeleteAccountBody,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.lg),

          // Instructions
          Text(
            l10n.securityDeleteAccountConfirmLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.inkMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),

          // Email Input
          TextField(
            controller: _emailController,
            enabled: !isDeleting,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              labelText: l10n.securityDeleteAccountEmailLabel,
              hintText: l10n.securityDeleteAccountConfirmHint,
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) {
              if (emailMatches && !isDeleting) _deleteAccount();
            },
          ),

          if (_showError) ...[
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.securityDeleteAccountError,
                style: TextStyle(color: colors.danger, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ),
          ],
          const SizedBox(height: HoomiSpacing.lg),

          // Bottom Sheet Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isDeleting
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.danger,
                    foregroundColor: colors.accentInk,
                  ),
                  onPressed: emailMatches && !isDeleting
                      ? _deleteAccount
                      : null,
                  child: isDeleting
                      ? SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(l10n.securityDeleteAccountConfirm),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
