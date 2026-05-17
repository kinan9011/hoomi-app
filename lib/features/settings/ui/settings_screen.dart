import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/notification_toggle_tile.dart';
import 'widgets/server_url_stub_tile.dart';
import 'widgets/theme_selector_tile.dart';

/// Full settings screen with five sections:
/// Account, Appearance, Notifications, Server, About.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          _SectionHeader(title: l10n.settingsSectionAccount),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: Text(l10n.changePasswordTileLabel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsChangePassword),
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium_outlined),
            title: Text(l10n.subscriptionTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsSubscription),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l10n.signOut),
            onTap: () =>
                ref.read(authControllerProvider.notifier).logout(),
          ),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionCollection),
          ListTile(
            leading: const Icon(Icons.home_work_outlined),
            title: Text(l10n.collectionSettingsTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsCollection),
          ),
          ListTile(
            leading: const Icon(Icons.group_outlined),
            title: Text(l10n.membersTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsMembers),
          ),
          ListTile(
            leading: const Icon(Icons.mail_outline),
            title: Text(l10n.invitesTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsInvites),
          ),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionAccessControl),
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: Text(l10n.rolesTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsRoles),
          ),
          ListTile(
            leading: const Icon(Icons.key_outlined),
            title: Text(l10n.apiKeySettingsTile),
            subtitle: Text(l10n.apiKeySettingsTileSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.apiKeys),
          ),
          ListTile(
            leading: const Icon(Icons.webhook_outlined),
            title: Text(l10n.notifiersTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsNotifiers),
          ),
          ListTile(
            leading: const Icon(Icons.link_outlined),
            title: Text(l10n.sharesTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsShares),
          ),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionData),
          ListTile(
            leading: const Icon(Icons.build_outlined),
            title: Text(l10n.toolsTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsTools),
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: Text(l10n.trashTile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsTrash),
          ),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionAppearance),
          const ThemeSelectorTile(),
          const LanguageSelectorTile(),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionNotifications),
          const NotificationToggleTile(),
          const Divider(),
          _SectionHeader(title: l10n.settingsSectionServer),
          const ServerUrlStubTile(),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.aboutTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settingsAbout),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
