import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';
import 'widgets/force_offline_tile.dart';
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
  const SettingsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        0,
        HoomiSpacing.lg,
        0,
        HoomiSpacing.sm,
      ),
      child: SectionHeader(label: label),
    );

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this page title and
      // navigation action single-source.
      appBar: AppBar(
        title: Text(l10n.settingsTitle, style: theme.textTheme.displayLarge),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(Routes.dashboard_),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        children: [
          // ── Account ──────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccount),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.lock_outline,
                title: l10n.changePasswordTileLabel,
                onTap: () => context.push(Routes.settingsChangePassword_),
              ),
              SettingsTile(
                icon: Icons.workspace_premium_outlined,
                title: l10n.subscriptionTile,
                onTap: () => context.push(Routes.settingsSubscription_),
              ),
              SettingsTile(
                icon: Icons.logout,
                title: l10n.signOut,
                onTap: () => _confirmSignOut(context, ref, l10n),
                isDestructive: true,
              ),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Collection ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionCollection),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.home_work_outlined,
                title: l10n.collectionSettingsTile,
                onTap: () => context.push(Routes.settingsCollection_),
              ),
              SettingsTile(
                icon: Icons.group_outlined,
                title: l10n.membersTile,
                onTap: () => context.push(Routes.settingsMembers_),
              ),
              SettingsTile(
                icon: Icons.mail_outline,
                title: l10n.invitesTile,
                onTap: () => context.push(Routes.settingsInvites_),
              ),
              const _GroupStorageTile(),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Access Control ───────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccessControl),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.shield_outlined,
                title: l10n.rolesTile,
                onTap: () => context.push(Routes.settingsRoles_),
              ),
              SettingsTile(
                icon: Icons.key_outlined,
                title: l10n.apiKeySettingsTile,
                subtitle: l10n.apiKeySettingsTileSubtitle,
                onTap: () => context.push(Routes.apiKeys_),
              ),
              SettingsTile(
                icon: Icons.webhook_outlined,
                title: l10n.notifiersTile,
                onTap: () => context.push(Routes.settingsNotifiers_),
              ),
              SettingsTile(
                icon: Icons.link_outlined,
                title: l10n.sharesTile,
                onTap: () => context.push(Routes.settingsShares_),
              ),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Data ─────────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionData),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.build_outlined,
                title: l10n.toolsTile,
                onTap: () => context.push(Routes.settingsTools_),
              ),
              SettingsTile(
                icon: Icons.swap_horiz,
                title: l10n.importsTile,
                onTap: () => context.push(Routes.settingsImports_),
              ),
              SettingsTile(
                icon: Icons.delete_outline,
                title: l10n.trashTile,
                onTap: () => context.push(Routes.settingsTrash_),
              ),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Appearance ───────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAppearance),
          SettingsCard(
            children: [
              const ThemeSelectorTile(),
              const LanguageSelectorTile(),
              SettingsTile(
                icon: Icons.dashboard_customize_outlined,
                title: l10n.settingsMenuModules,
                onTap: () => context.push(Routes.settingsModules_),
              ),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Notifications ────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionNotifications),
          SettingsCard(
            children: [
              const NotificationToggleTile(),
              SettingsTile(
                icon: Icons.history_outlined,
                title: l10n.settingsMenuNotificationLog,
                onTap: () => context.push(Routes.settingsNotificationLog_),
              ),
              SettingsTile(
                icon: Icons.tune_outlined,
                title: l10n.settingsMenuNotificationChannels,
                onTap: () => context.push(Routes.settingsNotificationChannels_),
              ),
            ],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── Server ───────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionServer),
          const SettingsCard(
            children: [ServerUrlStubTile(), ForceOfflineTile()],
          ),

          const SizedBox(height: HoomiSpacing.md),

          // ── About (standalone tile) ──────────────────────────────────
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.health_and_safety_outlined,
                title: l10n.syncDiagnosticsTitle,
                subtitle: l10n.syncDiagnosticsSettingsSubtitle,
                onTap: () => context.push(Routes.syncDiagnostics_),
              ),
              SettingsTile(
                icon: Icons.info_outline,
                title: l10n.aboutTitle,
                onTap: () => context.push(Routes.settingsAbout_),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _confirmSignOut(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.logout,
        title: l10n.signOutOfHoomi,
        description: l10n.signOutConfirmationBody,
        destructiveLabel: l10n.signOut,
        keepLabel: l10n.cancel,
        onConfirm: () => ref.read(authControllerProvider.notifier).logout(),
      ),
    );
  }
}

/// Displays group storage usage as a single SettingsTile with a LinearProgressIndicator.
/// Only shown when limitBytes > 0 (hides for unlimited/unconfigured groups).
class _GroupStorageTile extends ConsumerWidget {
  const _GroupStorageTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storageAsync = ref.watch(_groupStorageProvider);
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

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

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SettingsTile(
              icon: Icons.storage_outlined,
              title: l10n.settingsStorageUsage(usedMb, limitMb),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: pct,
                  backgroundColor: colors.accentSoft,
                  color: colors.accent,
                  minHeight: 6,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
