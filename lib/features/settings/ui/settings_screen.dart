import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/notification_toggle_tile.dart';
import 'widgets/server_url_stub_tile.dart';
import 'widgets/theme_selector_tile.dart';

/// Full settings screen with seven sections:
/// Account, Collection, Access Control, Data, Appearance, Notifications, Server.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    Widget iconContainer(IconData icon) => Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: colors.accentSoft,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Icon(icon, color: colors.accent, size: 20),
        );

    Widget chevron() =>
        Icon(Icons.chevron_right, color: colors.inkSoft, size: 20);

    Widget sectionHeader(String label) => Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.lg,
            HoomiSpacing.md,
            HoomiSpacing.sm,
          ),
          child: SectionHeader(label: label),
        );

    Widget sectionCard(List<Widget> tiles) => Card(
          color: colors.surfaceAlt,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: Column(children: tiles),
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settingsTitle,
          style: theme.textTheme.displayLarge,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          // ── Account ──────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccount),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.lock_outline),
              title: Text(l10n.changePasswordTileLabel,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsChangePassword),
            ),
            ListTile(
              leading: iconContainer(Icons.workspace_premium_outlined),
              title: Text(l10n.subscriptionTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsSubscription),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(l10n.signOut, style: theme.textTheme.bodyMedium),
              onTap: () =>
                  ref.read(authControllerProvider.notifier).logout(),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Collection ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionCollection),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.home_work_outlined),
              title: Text(l10n.collectionSettingsTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsCollection),
            ),
            ListTile(
              leading: iconContainer(Icons.group_outlined),
              title: Text(l10n.membersTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsMembers),
            ),
            ListTile(
              leading: iconContainer(Icons.mail_outline),
              title: Text(l10n.invitesTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsInvites),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Access Control ───────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccessControl),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.shield_outlined),
              title: Text(l10n.rolesTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsRoles),
            ),
            ListTile(
              leading: iconContainer(Icons.key_outlined),
              title: Text(l10n.apiKeySettingsTile,
                  style: theme.textTheme.bodyMedium),
              subtitle: Text(l10n.apiKeySettingsTileSubtitle),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.apiKeys),
            ),
            ListTile(
              leading: iconContainer(Icons.webhook_outlined),
              title: Text(l10n.notifiersTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsNotifiers),
            ),
            ListTile(
              leading: iconContainer(Icons.link_outlined),
              title: Text(l10n.sharesTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsShares),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Data ─────────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionData),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.build_outlined),
              title: Text(l10n.toolsTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsTools),
            ),
            ListTile(
              leading: iconContainer(Icons.swap_horiz),
              title: Text(l10n.importsTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsImports),
            ),
            ListTile(
              leading: iconContainer(Icons.delete_outline),
              title: Text(l10n.trashTile,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsTrash),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Appearance ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAppearance),
          sectionCard(const [
            ThemeSelectorTile(),
            LanguageSelectorTile(),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Notifications ────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionNotifications),
          sectionCard([
            const NotificationToggleTile(),
            ListTile(
              leading: iconContainer(Icons.history_outlined),
              title: Text('Notification Log', style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsNotificationLog),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Server ───────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionServer),
          sectionCard(const [
            ServerUrlStubTile(),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── About (standalone tile) ──────────────────────────────────
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.info_outline),
              title: Text(l10n.aboutTitle,
                  style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(AppRoutes.settingsAbout),
            ),
          ]),
        ],
      ),
    );
  }
}
