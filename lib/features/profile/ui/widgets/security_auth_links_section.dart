import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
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
                ...links.map(
                  (link) => SettingsTile(
                    icon: Icons.link,
                    title: link.providerSlug,
                    subtitle: link.providerEmail,
                    trailing: IconButton(
                      icon: const Icon(Icons.link_off),
                      tooltip: l10n.securityLinkedAccountsUnlink,
                      onPressed: () =>
                          _confirmUnlink(context, ref, l10n, link.id),
                    ),
                  ),
                ),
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
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.link_off,
        title: l10n.securityLinkedAccountsUnlinkTitle,
        description: l10n.securityLinkedAccountsUnlinkBody,
        destructiveLabel: l10n.securityLinkedAccountsUnlink,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            ref.read(securityControllerProvider.notifier).deleteAuthLink(id),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.comingSoonMessage)),
    );
  }
}
