import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/settings_card.dart';
import '../../../../core/widgets/settings_tile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';

class SecurityAuthLinksSection extends ConsumerWidget {
  const SecurityAuthLinksSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(securityControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityLinkedAccountsSection,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        state.authLinks.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l10n.securityLoadError),
          data: (links) => SettingsCard(
            children: [
              if (links.isEmpty)
                SettingsTile(
                  icon: Icons.link_off,
                  title: l10n.securityLinkedAccountsNone,
                )
              else
                ...links.map((link) => SettingsTile(
                  icon: Icons.link,
                  title: link.providerSlug,
                  subtitle: link.providerEmail,
                  trailing: IconButton(
                    icon: const Icon(Icons.link_off),
                    tooltip: l10n.securityLinkedAccountsUnlink,
                    onPressed: () => _confirmUnlink(context, ref, l10n, link.id),
                  ),
                )),
              SettingsTile(
                icon: Icons.add_link,
                title: l10n.securityLinkedAccountsAdd,
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmUnlink(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.securityLinkedAccountsUnlinkTitle),
        content: Text(l10n.securityLinkedAccountsUnlinkBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.securityLinkedAccountsUnlink),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(securityControllerProvider.notifier).deleteAuthLink(id);
    }
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming soon in a future update')),
    );
  }
}
