import 'package:flutter/material.dart';
import '../../_shared/providers.dart';
import '../../_shared/module_definitions.dart';
import '../../../core/routing/adaptive_shell.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../payments/ui/widgets/tier_badge.dart';
import '../../profile/ui/widgets/profile_avatar.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';
import '../../settings/ui/widgets/force_offline_tile.dart';
import '../../settings/ui/widgets/language_selector_tile.dart';
import '../../settings/ui/widgets/notification_toggle_tile.dart';
import '../../settings/ui/widgets/server_url_stub_tile.dart';
import '../../settings/ui/widgets/theme_selector_tile.dart';
import '../../../core/env.dart';

final _groupStorageProvider = FutureProvider.autoDispose<GroupStorageInfo>((
  ref,
) {
  return ref.watch(settingsRepositoryProvider).fetchGroupStorage();
});

/// More menu screen — index 3 of the bottom navigation shell.
///
/// Refactored to serve as the unified, One UI-compliant settings hub.
class MoreMenuScreen extends ConsumerWidget {
  const MoreMenuScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isSuperuser =
        ref.watch(authControllerProvider).user?.isSuperuser ?? false;
    final enabledModules = ref.watch(enabledModulesProvider);
    // Core modules already live in the bottom bar.
    final optionalModules = HoomiModule.values
        .where((m) => !m.isCore && enabledModules.contains(m.id))
        .toList(growable: false);

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        0,
        HoomiSpacing.md,
        0,
        HoomiSpacing.xs,
      ),
      child: SectionHeader(label: label),
    );

    return ResponsiveScaffold(
      maxContentWidth: HoomiOneUi.formMaxContentWidth,
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation treatment single-source.
      body: ListView(
        padding: const EdgeInsets.only(bottom: HoomiOneUi.largeSectionSpacing),
        children: [
          // When optional app bar support is enabled, hide this page header so the
          // title and navigation action remain single-source.
          HoomiOneUiViewingHeader(
            title: l10n.more,
            subtitle: l10n.settingsSubtitle,
          ),

          // User Profile Card / Identity Block
          const _ProfileFocusBlock(),

          const SizedBox(height: HoomiOneUi.sectionSpacing),

          // ── Modules (drawer mirror for bottom-nav users) ────────────
          if (optionalModules.isNotEmpty) ...[
            sectionHeader(l10n.settingsMenuModules),
            SettingsCard(
              children: [
                for (final m in optionalModules)
                  SettingsTile(
                    icon: m.icon,
                    title: m.label(l10n),
                    onTap: () => openModuleRoute(context, m.rootRoute),
                  ),
              ],
            ),
            const SizedBox(height: HoomiOneUi.sectionSpacing),
          ],

          // ── Admin Panel ──────────────────────────────────────────────
          if (isSuperuser) ...[
            sectionHeader(l10n.adminPanelTitle),
            SettingsCard(
              children: [
                SettingsTile(
                  icon: Icons.admin_panel_settings_outlined,
                  title: l10n.adminUsersTitle,
                  onTap: () => context.push(Routes.adminUsers_),
                ),
                SettingsTile(
                  icon: Icons.block_outlined,
                  title: l10n.adminUnblockTitle,
                  onTap: () => context.push(Routes.adminUnblockRequests_),
                ),
                SettingsTile(
                  icon: Icons.workspace_premium_outlined,
                  title: l10n.adminSubscriptionsTitle,
                  onTap: () => context.push(Routes.adminSubscriptions_),
                ),
                SettingsTile(
                  icon: Icons.home_work_outlined,
                  title: l10n.adminCollectionsTitle,
                  onTap: () => context.push(Routes.adminCollections_),
                ),
                SettingsTile(
                  icon: Icons.palette_outlined,
                  title: l10n.adminBrandingTitle,
                  onTap: () => context.push(Routes.adminBranding_),
                ),
                SettingsTile(
                  icon: Icons.dashboard_customize_outlined,
                  title: l10n.adminModulesTitle,
                  onTap: () => context.push(Routes.adminModules_),
                ),
              ],
            ),
            const SizedBox(height: HoomiOneUi.sectionSpacing),
          ],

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
              SettingsTile(
                icon: Icons.palette_outlined,
                title: l10n.appearance,
                onTap: () => context.push(Routes.appearance_),
              ),
              SettingsTile(
                icon: Icons.delete_outline,
                title: l10n.trashTitle,
                onTap: () => context.go(Routes.trash_),
              ),
            ],
          ),

          const SizedBox(height: HoomiOneUi.sectionSpacing),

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

          const SizedBox(height: HoomiOneUi.sectionSpacing),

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

          const SizedBox(height: HoomiOneUi.sectionSpacing),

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

          const SizedBox(height: HoomiOneUi.sectionSpacing),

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

          const SizedBox(height: HoomiOneUi.sectionSpacing),

          // ── Server ───────────────────────────────────────────────────
          sectionHeader(l10n.settingsSectionServer),
          const SettingsCard(
            children: [ServerUrlStubTile(), ForceOfflineTile()],
          ),

          const SizedBox(height: HoomiOneUi.sectionSpacing),

          // ── Account & Info ───────────────────────────────────────────
          sectionHeader(l10n.settingsSectionAccount),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.lock_outline,
                title: l10n.changePasswordTileLabel,
                onTap: () => context.push(Routes.settingsChangePassword_),
              ),
              SettingsTile(
                icon: Icons.shield_outlined,
                title: l10n.securityTitle,
                onTap: () => context.push(Routes.profileSecurity_),
              ),
              if (Env.paymentsEnabled)
                SettingsTile(
                  icon: Icons.workspace_premium_outlined,
                  title: l10n.subscriptionTile,
                  onTap: () => context.push(Routes.settingsSubscription_),
                ),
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
              SettingsTile(
                icon: Icons.logout,
                title: l10n.signOut,
                onTap: () => _confirmSignOut(context, ref, l10n),
                isDestructive: true,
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

class _ProfileFocusBlock extends ConsumerWidget {
  const _ProfileFocusBlock();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    final displayName = user.name.trim();
    final semanticName = displayName.isEmpty ? user.email : displayName;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: HoomiOneUiFocusBlock(
        semanticLabel: l10n.profileAccountOverviewSemantics(
          semanticName,
          user.email,
        ),
        onTap: () => context.push(Routes.profileRoot_),
        child: Row(
          children: [
            ProfileAvatar(user: user, size: 56),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    displayName.isEmpty ? user.email : displayName,
                    style: HoomiOneUi.title(
                      context,
                    )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (displayName.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      user.email,
                      style: HoomiOneUi.subList(
                        context,
                      )?.copyWith(color: colors.inkMuted),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (Env.paymentsEnabled) ...[
                    const SizedBox(height: 6),
                    const TierBadge(),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: colors.inkSoft, size: 20),
          ],
        ),
      ),
    );
  }
}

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
