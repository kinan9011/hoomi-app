import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';
import 'widgets/language_selector_tile.dart';
import 'widgets/notification_toggle_tile.dart';
import 'widgets/server_url_stub_tile.dart';
import 'widgets/theme_selector_tile.dart';

final _groupStorageProvider = FutureProvider.autoDispose<GroupStorageInfo>((
  ref,
) {
  return ref.watch(settingsRepositoryProvider).fetchGroupStorage();
});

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
        title: Text(l10n.settingsTitle, style: theme.textTheme.displayLarge),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(Routes.dashboard_),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            // ── Account ──────────────────────────────────────────────────
            sectionHeader(l10n.settingsSectionAccount),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.lock_outline),
              title: Text(
                l10n.changePasswordTileLabel,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsChangePassword_),
            ),
            ListTile(
              leading: iconContainer(Icons.workspace_premium_outlined),
              title: Text(
                l10n.subscriptionTile,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsSubscription_),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(l10n.signOut, style: theme.textTheme.bodyMedium),
              onTap: () => ref.read(authControllerProvider.notifier).logout(),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Collection ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionCollection),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.home_work_outlined),
              title: Text(
                l10n.collectionSettingsTile,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsCollection_),
            ),
            ListTile(
              leading: iconContainer(Icons.group_outlined),
              title: Text(l10n.membersTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsMembers_),
            ),
            ListTile(
              leading: iconContainer(Icons.mail_outline),
              title: Text(l10n.invitesTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsInvites_),
            ),
            _GroupStorageTile(colors: colors, theme: theme),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Access Control ───────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccessControl),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.shield_outlined),
              title: Text(l10n.rolesTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsRoles_),
            ),
            ListTile(
              leading: iconContainer(Icons.key_outlined),
              title: Text(
                l10n.apiKeySettingsTile,
                style: theme.textTheme.bodyMedium,
              ),
              subtitle: Text(l10n.apiKeySettingsTileSubtitle),
              trailing: chevron(),
              onTap: () => context.push(Routes.apiKeys_),
            ),
            ListTile(
              leading: iconContainer(Icons.webhook_outlined),
              title: Text(
                l10n.notifiersTile,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsNotifiers_),
            ),
            ListTile(
              leading: iconContainer(Icons.link_outlined),
              title: Text(l10n.sharesTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsShares_),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Data ─────────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionData),
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.build_outlined),
              title: Text(l10n.toolsTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsTools_),
            ),
            ListTile(
              leading: iconContainer(Icons.swap_horiz),
              title: Text(l10n.importsTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsImports_),
            ),
            ListTile(
              leading: iconContainer(Icons.delete_outline),
              title: Text(l10n.trashTile, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsTrash_),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Appearance ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAppearance),
          sectionCard([
            const ThemeSelectorTile(),
            const LanguageSelectorTile(),
            ListTile(
              leading: iconContainer(Icons.dashboard_customize_outlined),
              title: Text(
                l10n.settingsMenuModules,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsModules_),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Notifications ────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionNotifications),
          sectionCard([
            const NotificationToggleTile(),
            ListTile(
              leading: iconContainer(Icons.history_outlined),
              title: Text(
                'Notification Log',
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsNotificationLog_),
            ),
            ListTile(
              leading: iconContainer(Icons.tune_outlined),
              title: Text(
                'Notification Channels',
                style: theme.textTheme.bodyMedium,
              ),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsNotificationChannels_),
            ),
          ]),

          const SizedBox(height: HoomiSpacing.md),

          // ── Server ───────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionServer),
          sectionCard(const [ServerUrlStubTile()]),

          const SizedBox(height: HoomiSpacing.md),

          // ── About (standalone tile) ──────────────────────────────────
          sectionCard([
            ListTile(
              leading: iconContainer(Icons.info_outline),
              title: Text(l10n.aboutTitle, style: theme.textTheme.bodyMedium),
              trailing: chevron(),
              onTap: () => context.push(Routes.settingsAbout_),
            ),
          ]),
          ],
        ),
      ),
    );
  }
}

/// Displays group storage usage as a single ListTile with a LinearProgressIndicator.
/// Only shown when limitBytes > 0 (hides for unlimited/unconfigured groups).
class _GroupStorageTile extends ConsumerWidget {
  const _GroupStorageTile({required this.colors, required this.theme});

  final HoomiColors colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storageAsync = ref.watch(_groupStorageProvider);
    return storageAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (e, s) => const SizedBox.shrink(),
      data: (info) {
        if (info.limitBytes <= 0) return const SizedBox.shrink();
        final usedMb = (info.usedBytes / (1024 * 1024)).toStringAsFixed(1);
        final limitMb = (info.limitBytes / (1024 * 1024)).toStringAsFixed(1);
        final pct = info.limitBytes > 0
            ? (info.usedBytes / info.limitBytes).clamp(0.0, 1.0)
            : 0.0;
        return ListTile(
          leading: Icon(Icons.storage_outlined, color: colors.accent),
          title: Text(
            'Storage: $usedMb MB / $limitMb MB',
            style: theme.textTheme.bodyMedium,
          ),
          subtitle: LinearProgressIndicator(
            value: pct,
            backgroundColor: colors.accentSoft,
            color: colors.accent,
          ),
        );
      },
    );
  }
}
