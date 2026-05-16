import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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
          data: (links) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (links.isEmpty)
                ListTile(title: Text(l10n.securityLinkedAccountsNone))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: links.length,
                  itemBuilder: (context, index) {
                    final link = links[index];
                    return ListTile(
                      leading: const Icon(Icons.link),
                      title: Text(link.providerSlug),
                      subtitle: Text(link.providerEmail),
                      trailing: IconButton(
                        icon: const Icon(Icons.link_off),
                        tooltip: l10n.securityLinkedAccountsUnlink,
                        onPressed: () =>
                            _confirmUnlink(context, ref, l10n, link.id),
                      ),
                    );
                  },
                ),
              const SizedBox(height: HoomiSpacing.sm),
              OutlinedButton.icon(
                icon: const Icon(Icons.add_link),
                label: Text(l10n.securityLinkedAccountsAdd),
                onPressed: () => _showComingSoon(context),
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
      const SnackBar(
        content: Text('Coming soon in a future update'),
      ),
    );
  }
}
