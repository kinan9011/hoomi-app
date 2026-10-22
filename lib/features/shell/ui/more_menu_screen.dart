import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/custom_headers.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/branding/public_branding.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../notifications/controllers/notifications_controller.dart';
import '../../notifications/ui/widgets/notification_settings_parts.dart'
    show NotificationChevron, NotificationIconSquare;
import '../../payments/ui/widgets/tier_badge.dart';
import '../../profile/ui/widgets/profile_avatar.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/locale_notifier.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';
import '../../settings/ui/widgets/custom_headers_sheet.dart';
import '../../settings/ui/widgets/force_offline_tile.dart';
import '../../settings/ui/widgets/language_selector_tile.dart';
import '../../settings/ui/widgets/notification_toggle_tile.dart';
import '../../settings/ui/widgets/privacy_toggle_tiles.dart';
import '../../settings/ui/widgets/server_url_stub_tile.dart';
import '../../settings/ui/widgets/theme_selector_tile.dart';
import '../widgets/all_apps_sheet.dart';
import '../widgets/group_switcher_sheet.dart';

final _groupStorageProvider = FutureProvider.autoDispose<GroupStorageInfo>((
  ref,
) {
  // The More tab stays mounted across collection switches; refetch for the
  // new collection instead of showing the old one's usage.
  ref.watch(activeGroupIdProvider.select((id) => id));
  return ref.watch(settingsRepositoryProvider).fetchGroupStorage();
});

/// `(icon, label, url)` of every help / support link [b] configures.
List<(IconData, String, String)> _helpLinks(
  AppLocalizations l10n,
  BrandingSettings b,
) {
  final help = b.helpLinks;
  return [
    if (help != null && help.documentation.trim().isNotEmpty)
      (Icons.menu_book_rounded, l10n.moreHelpDocs, help.documentation),
    for (final link in b.supportLinks)
      if (link.label.trim().isNotEmpty && link.url.trim().isNotEmpty)
        (Icons.link_rounded, link.label, link.url),
    if (help != null && help.reportBug.trim().isNotEmpty)
      (Icons.bug_report_rounded, l10n.moreHelpReportBug, help.reportBug),
    if (help != null && help.requestFeature.trim().isNotEmpty)
      (
        Icons.lightbulb_rounded,
        l10n.moreHelpRequestFeature,
        help.requestFeature,
      ),
  ];
}

/// More hub (`MoreScreen`, `hoomi-screens2.jsx:317-339`) — the `/more` tab
/// root, also rendered at `/settings`. Profile card, then Household, Make it
/// yours, Access & data, Account, Help, Admin (superusers), a collapsed
/// Advanced group and Sign out. The shell draws the top bar (`show_drawer`).
class MoreMenuScreen extends ConsumerWidget {
  const MoreMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).user;
    final isSuperuser = user?.isSuperuser ?? false;
    final groupName = ref.watch(activeGroupNotifierProvider)?.name;
    final unread = ref.watch(
      notificationsControllerProvider.select((s) => s.unreadCount),
    );
    final storage = ref.watch(_groupStorageProvider).valueOrNull;
    final branding = ref.watch(publicBrandingProvider).valueOrNull;
    final helpLinks = branding == null
        ? const <(IconData, String, String)>[]
        : _helpLinks(l10n, branding);

    void open(String route) => context.push(route);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        children: [
          BigTitle(title: l10n.more),
          if (user != null) _ProfileCard(user: user, groupName: groupName),

          // ── Household ───────────────────────────────────────────────
          SecTitle(title: l10n.moreHousehold),
          GlassList(
            children: [
              _NavRow(
                icon: Icons.group_rounded,
                title: l10n.membersTile,
                onTap: () => open(Routes.settingsMembers_),
              ),
              _NavRow(
                icon: Icons.person_add_rounded,
                title: l10n.moreInviteSomeone,
                subtitle: l10n.moreInviteSomeoneSub,
                onTap: () => open(Routes.settingsInvites_),
              ),
              _NavRow(
                icon: Icons.swap_horiz_rounded,
                title: l10n.moreSwitchHousehold,
                subtitle: (groupName?.trim().isEmpty ?? true)
                    ? null
                    : groupName,
                onTap: () => showGroupSwitcher(context),
              ),
              _NavRow(
                icon: Icons.home_work_rounded,
                title: l10n.moreCollectionSettings,
                onTap: () => open(Routes.settingsCollection_),
              ),
              if (storage != null) _StorageRow(info: storage),
            ],
          ),

          // ── Make it yours ───────────────────────────────────────────
          SecTitle(title: l10n.moreMakeItYours),
          GlassList(
            children: [
              _NavRow(
                icon: Icons.palette_rounded,
                title: l10n.shellLookAndFeel,
                subtitle: l10n.moreLookAndFeelSub,
                onTap: () => open(Routes.appearance_),
              ),
              _NavRow(
                icon: Icons.apps_rounded,
                title: l10n.shellYourApps,
                subtitle: l10n.moreYourAppsSub,
                onTap: () => open(Routes.settingsModules_),
              ),
              // Replaces the old per-module launcher rows.
              _NavRow(
                icon: Icons.grid_view_rounded,
                title: l10n.shellAllApps,
                subtitle: l10n.moreAllAppsSub,
                onTap: () => showAllApps(context),
              ),
              _NavRow(
                icon: Icons.translate_rounded,
                title: l10n.languageLabel,
                subtitle: currentLanguageLabel(
                  l10n,
                  ref.watch(localeNotifierProvider),
                ),
                onTap: () => showLanguageSheet(context),
              ),
              _NavRow(
                icon: Icons.brightness_6_rounded,
                title: l10n.themeLabel,
                subtitle: themeModeLabel(
                  l10n,
                  ref.watch(themeModeNotifierProvider),
                ),
                onTap: () => showThemeSheet(context),
              ),
            ],
          ),

          // ── Access & data ───────────────────────────────────────────
          SecTitle(title: l10n.moreAccessData),
          GlassList(
            children: [
              _NavRow(
                icon: Icons.shield_rounded,
                title: l10n.rolesTile,
                onTap: () => open(Routes.settingsRoles_),
              ),
              _NavRow(
                icon: Icons.key_rounded,
                title: l10n.apiKeySettingsTile,
                subtitle: l10n.apiKeySettingsTileSubtitle,
                onTap: () => open(Routes.apiKeys_),
              ),
              _NavRow(
                icon: Icons.webhook_rounded,
                title: l10n.notifiersTile,
                onTap: () => open(Routes.settingsNotifiers_),
              ),
              _NavRow(
                icon: Icons.link_rounded,
                title: l10n.sharesTile,
                onTap: () => open(Routes.settingsShares_),
              ),
              _NavRow(
                icon: Icons.build_rounded,
                title: l10n.toolsTile,
                onTap: () => open(Routes.settingsTools_),
              ),
              _NavRow(
                icon: Icons.import_export_rounded,
                title: l10n.importsTile,
                onTap: () => open(Routes.settingsImports_),
              ),
              _NavRow(
                icon: Icons.delete_rounded,
                title: l10n.trashTile,
                onTap: () => open(Routes.settingsTrash_),
              ),
            ],
          ),

          // ── Account ─────────────────────────────────────────────────
          SecTitle(title: l10n.settingsSectionAccount),
          GlassList(
            children: [
              _NavRow(
                icon: Icons.notifications_rounded,
                title: l10n.notifScreenTitle,
                subtitle: unread > 0
                    ? l10n.moreNotificationsNew(unread)
                    : l10n.moreNotificationsNone,
                onTap: () => open(Routes.notifications_),
              ),
              _NavRow(
                icon: Icons.history_rounded,
                title: l10n.settingsMenuNotificationLog,
                onTap: () => open(Routes.settingsNotificationLog_),
              ),
              _NavRow(
                icon: Icons.tune_rounded,
                title: l10n.settingsMenuNotificationChannels,
                onTap: () => open(Routes.settingsNotificationChannels_),
              ),
              const NotificationToggleTile(),
              _NavRow(
                icon: Icons.lock_rounded,
                title: l10n.moreSecurity,
                subtitle: l10n.moreSecuritySub,
                onTap: () => open(Routes.profileSecurity_),
              ),
              _NavRow(
                icon: Icons.password_rounded,
                title: l10n.changePasswordTileLabel,
                onTap: () => open(Routes.settingsChangePassword_),
              ),
              _NavRow(
                icon: Icons.cloud_done_rounded,
                title: l10n.moreSyncBackup,
                subtitle: l10n.syncDiagnosticsSettingsSubtitle,
                onTap: () => open(Routes.syncDiagnostics_),
              ),
              if (Env.paymentsEnabled)
                _NavRow(
                  icon: Icons.workspace_premium_rounded,
                  title: l10n.subscriptionTile,
                  onTap: () => open(Routes.settingsSubscription_),
                ),
              _NavRow(
                icon: Icons.info_rounded,
                title: l10n.aboutTitle,
                onTap: () => open(Routes.settingsAbout_),
              ),
              if (Env.enableSupportPage)
                _NavRow(
                  icon: Icons.favorite_rounded,
                  title: l10n.supportTitle,
                  subtitle: l10n.supportMoreSub,
                  onTap: () => open(Routes.settingsSupport_),
                ),
            ],
          ),

          // ── Privacy (opt-in crash reports / usage analytics) ────────
          SecTitle(title: l10n.privacySectionTitle),
          const PrivacyToggleTiles(),

          // ── Help ────────────────────────────────────────────────────
          SecTitle(title: l10n.moreHelp),
          GlassList(
            children: [
              if (helpLinks.isNotEmpty)
                _NavRow(
                  icon: Icons.help_rounded,
                  title: l10n.moreHelpTips,
                  subtitle: l10n.moreHelpTipsSub,
                  onTap: () => _showHelpLinks(context, helpLinks),
                ),
              _NavRow(
                icon: Icons.waving_hand_rounded,
                title: l10n.moreShowWelcome,
                subtitle: l10n.moreShowWelcomeSub,
                onTap: () => open('${Routes.onboarding_}?replay=1'),
              ),
            ],
          ),

          // ── Admin (superusers) ──────────────────────────────────────
          if (isSuperuser) ...[
            SecTitle(title: l10n.adminPanelTitle),
            GlassList(
              children: [
                for (final (icon, title, route) in _adminPages(l10n))
                  _NavRow(icon: icon, title: title, onTap: () => open(route)),
              ],
            ),
          ],

          const SizedBox(height: 26),
          const _AdvancedGroup(),

          const SizedBox(height: 18),
          HButton.danger(
            full: true,
            icon: Icons.logout_rounded,
            label: l10n.signOut,
            onPressed: () => _confirmSignOut(context, ref, l10n),
          ),
        ],
      ),
    );
  }

  /// Every admin page in the manifest (the admin panel's own order).
  static List<(IconData, String, String)> _adminPages(
    AppLocalizations l10n,
  ) => [
    (Icons.manage_accounts_rounded, l10n.adminUsersTitle, Routes.adminUsers_),
    (
      Icons.lock_open_rounded,
      l10n.adminUnblockTitle,
      Routes.adminUnblockRequests_,
    ),
    (
      Icons.subscriptions_rounded,
      l10n.adminSubscriptionsTitle,
      Routes.adminSubscriptions_,
    ),
    (
      Icons.folder_rounded,
      l10n.adminCollectionsTitle,
      Routes.adminCollections_,
    ),
    (Icons.brush_rounded, l10n.adminBrandingTitle, Routes.adminBranding_),
    (
      Icons.support_agent_rounded,
      l10n.adminSupportLinksTitle,
      Routes.adminSupportLinks_,
    ),
    (Icons.web_rounded, l10n.adminLandingPageTitle, Routes.adminLandingPage_),
    (Icons.security_rounded, l10n.adminAuthTitle, Routes.adminAuth_),
    (Icons.auto_awesome_rounded, l10n.adminAiTitle, Routes.adminAi_),
    (
      Icons.hub_rounded,
      l10n.adminMcpConfigurationTitle,
      Routes.adminMcpConfig_,
    ),
    (Icons.backup_rounded, l10n.adminBackupTitle, Routes.adminBackup_),
    (Icons.view_module_rounded, l10n.adminModulesTitle, Routes.adminModules_),
    (
      Icons.settings_rounded,
      l10n.adminInstanceSettingsTitle,
      Routes.adminInstanceSettings_,
    ),
  ];

  Future<void> _confirmSignOut(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final auth = ref.read(authControllerProvider.notifier);
    return ConfirmDeleteSheet.show(
      context,
      icon: Icons.logout_rounded,
      title: l10n.signOutOfHoomi,
      description: l10n.signOutConfirmationBody,
      destructiveLabel: l10n.signOut,
      keepLabel: l10n.cancel,
      onConfirm: auth.logout,
    );
  }

  Future<void> _showHelpLinks(
    BuildContext context,
    List<(IconData, String, String)> links,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return showGlassSheet<void>(
      context,
      title: l10n.moreHelpTips,
      builder: (sheetContext) => GlassList(
        children: [
          for (final (icon, label, url) in links)
            HRow(
              leading: NotificationIconSquare(icon: icon),
              title: Text(label),
              trailing: ExcludeSemantics(
                child: Icon(
                  Icons.open_in_new_rounded,
                  color: sheetContext.glass.inkMuted,
                ),
              ),
              onTap: () => _launch(sheetContext, url),
            ),
        ],
      ),
    );
  }

  static Future<void> _launch(BuildContext context, String url) async {
    final error = AppLocalizations.of(context)!.aboutLinkError;
    final uri = Uri.tryParse(url.trim());
    var opened = false;
    // Branding URLs are admin-configured: only web and mail links open.
    if (uri != null &&
        const {'http', 'https', 'mailto'}.contains(uri.scheme.toLowerCase())) {
      try {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (e, st) {
        printError(e, st, '[MoreMenuScreen] launch $url');
      }
    }
    if (!opened && context.mounted) showHToast(context, error);
  }
}

/// Hub row: 40 px accent-soft icon square, title, optional subtitle, chevron.
class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HRow(
      leading: NotificationIconSquare(icon: icon),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: const NotificationChevron(),
      onTap: onTap,
    );
  }
}

/// Profile card: 58 px avatar, name 18/800, "{collection} · {role}" and a
/// tonal "Profile" button. The button drops under the name on narrow
/// screens or large text so neither gets squeezed.
class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.user, required this.groupName});

  final AuthUser user;
  final String? groupName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = user.name.trim();
    final collection = groupName?.trim() ?? '';
    final role = user.groupRole.trim();
    final detail = collection.isNotEmpty && role.isNotEmpty
        ? l10n.moreProfileRole(collection, role)
        : collection.isNotEmpty
        ? collection
        : role.isNotEmpty
        ? role
        : (name.isEmpty ? '' : user.email);

    final identity = Semantics(
      label: l10n.profileAccountOverviewSemantics(
        name.isEmpty ? user.email : name,
        user.email,
      ),
      excludeSemantics: true,
      child: Row(
        children: [
          ProfileAvatar(user: user, size: 58),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name.isEmpty ? user.email : name,
                  style: hText(context, 18, weight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (detail.isNotEmpty)
                  Text(
                    detail,
                    style: hText(context, 14, color: g.inkSoft),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (Env.paymentsEnabled) ...[
                  const SizedBox(height: 6),
                  const TierBadge(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    final button = HButton.tonal(
      label: l10n.profile,
      onPressed: () => context.push(Routes.profileRoot_),
    );

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, c) {
          final stacked =
              c.maxWidth < 340 ||
              MediaQuery.textScalerOf(context).scale(1) > 1.3;
          if (stacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [identity, const SizedBox(height: 12), button],
            );
          }
          return Row(
            children: [
              Expanded(child: identity),
              const SizedBox(width: 12),
              button,
            ],
          );
        },
      ),
    );
  }
}

/// "x MB of y MB" with a 6 px bar; only the usage when there is no quota.
class _StorageRow extends StatelessWidget {
  const _StorageRow({required this.info});

  final GroupStorageInfo info;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mb = NumberFormat(
      '#,##0.#',
      Localizations.localeOf(context).toLanguageTag(),
    );
    String toMb(int bytes) => mb.format(bytes / (1024 * 1024));
    final hasLimit = info.limitBytes > 0;
    final title = hasLimit
        ? l10n.settingsStorageUsage(toMb(info.usedBytes), toMb(info.limitBytes))
        : l10n.settingsStorageUsed(toMb(info.usedBytes));
    return HRow(
      leading: const NotificationIconSquare(icon: Icons.storage_rounded),
      title: Text(title),
      subtitle: hasLimit
          ? Padding(
              padding: const EdgeInsets.only(top: 6),
              child: HBar(
                value: (info.usedBytes / info.limitBytes).clamp(0.0, 1.0),
                height: 6,
                semanticLabel: title,
              ),
            )
          : null,
    );
  }
}

/// Collapsed-by-default group: server URL (premium guard unchanged) and the
/// developer "Force offline mode" override.
class _AdvancedGroup extends StatefulWidget {
  const _AdvancedGroup();

  @override
  State<_AdvancedGroup> createState() => _AdvancedGroupState();
}

class _AdvancedGroupState extends State<_AdvancedGroup> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return GlassList(
      children: [
        Semantics(
          expanded: _open,
          child: HRow(
            leading: const NotificationIconSquare(icon: Icons.code_rounded),
            title: Text(l10n.moreAdvanced),
            subtitle: Text(l10n.moreAdvancedSub),
            trailing: ExcludeSemantics(
              child: AnimatedRotation(
                turns: _open ? 0.5 : 0,
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                child: Icon(Icons.expand_more_rounded, color: g.inkMuted),
              ),
            ),
            onTap: () => setState(() => _open = !_open),
          ),
        ),
        if (_open) ...[
          const ServerUrlStubTile(),
          Consumer(
            builder: (context, ref, _) => HRow(
              leading: const NotificationIconSquare(icon: Icons.tune_rounded),
              title: Text(l10n.customHeaders),
              subtitle: Text(
                customHeadersSummary(
                  l10n,
                  ref.watch(customHeadersProvider).length,
                ),
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
              onTap: () => showCustomHeadersSheet(context),
            ),
          ),
          if (!kReleaseMode) const ForceOfflineTile(),
        ],
      ],
    );
  }
}
