import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/profile_controller.dart';
import '../../data/security_controller.dart';

class SecurityDangerZone extends ConsumerStatefulWidget {
  const SecurityDangerZone({super.key});

  @override
  ConsumerState<SecurityDangerZone> createState() => _SecurityDangerZoneState();
}

class _SecurityDangerZoneState extends ConsumerState<SecurityDangerZone> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final profileState = ref.watch(profileControllerProvider);
    final securityState = ref.watch(securityControllerProvider);

    final userEmail = profileState.valueOrNull?.email ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityDangerZone,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            side: BorderSide(color: theme.colorScheme.error),
          ),
          child: ListTile(
            leading:
                Icon(Icons.delete_forever, color: theme.colorScheme.error),
            title: Text(
              l10n.securityDeleteAccount,
              style: TextStyle(color: theme.colorScheme.error),
            ),
            subtitle: Text(l10n.securityDeleteAccountBody),
            onTap: securityState.isDeleting
                ? null
                : () => _showDeleteDialog(context, l10n, theme, userEmail),
          ),
        ),
      ],
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    String userEmail,
  ) {
    _emailController.clear();

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final securityState = ref.watch(securityControllerProvider);
            final emailMatches = _emailController.text == userEmail;

            return AlertDialog(
              title: Text(l10n.securityDeleteAccountTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.securityDeleteAccountBody),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(l10n.securityDeleteAccountConfirmLabel),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: l10n.securityDeleteAccountConfirmHint,
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _emailController.clear();
                    Navigator.of(ctx).pop();
                  },
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.error,
                  ),
                  onPressed:
                      (emailMatches && !securityState.isDeleting)
                          ? () async {
                              Navigator.of(ctx).pop();
                              await ref
                                  .read(securityControllerProvider.notifier)
                                  .deleteAccount();
                              // GoRouter listens to authControllerProvider;
                              // redirect to /login fires automatically.
                            }
                          : null,
                  child: securityState.isDeleting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.securityDeleteAccountConfirm),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
