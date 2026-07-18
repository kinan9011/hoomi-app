import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/theme/hoomi_typography.dart';
import '../../auth/auth_controller.dart';
import '../../../l10n/app_localizations.dart';

/// More menu screen — index 3 of the bottom navigation shell.
///
/// Lists 7 destination tiles: Profile, Appearance, Home Settings,
/// People & Roles, Security, About, and Sign Out.
class MoreMenuScreen extends ConsumerWidget {
  const MoreMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typography = Theme.of(context).extension<HoomiTypography>()!;
    final isSuperuser =
        ref.watch(authControllerProvider).user?.isSuperuser ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.more, style: typography.displayTitle)),
      body: SafeArea(
        child: ListView(
          children: [
            _tile(
              context,
              colors,
              Icons.person_outline,
              l10n.profile,
              () => context.push(Routes.profileRoot_),
            ),
            _tile(
              context,
            colors,
            Icons.palette_outlined,
            l10n.appearance,
            () => context.push(Routes.appearance_),
          ),
          _tile(
            context,
            colors,
            Icons.home_work_outlined,
            l10n.homeSettings,
            () => context.push(Routes.settingsCollection_),
          ),
          _tile(
            context,
            colors,
            Icons.group_outlined,
            l10n.peopleAndRoles,
            () => context.push(Routes.settingsMembers_),
          ),
          _tile(
            context,
            colors,
            Icons.shield_outlined,
            l10n.securityTitle,
            () => context.push(Routes.profileSecurity_),
          ),
          _tile(
            context,
            colors,
            Icons.settings,
            l10n.settings,
            () => context.push(Routes.settings_),
          ),
          if (isSuperuser)
            _tile(
              context,
              colors,
              Icons.admin_panel_settings_outlined,
              l10n.adminPanelTitle,
              () => context.push(Routes.adminUsers_),
            ),
          _tile(
            context,
            colors,
            Icons.info_outline,
            l10n.aboutTitle,
            () => context.push(Routes.settingsAbout_),
          ),
          ListTile(
            leading: Icon(Icons.logout, color: colors.danger),
            title: Text(
              l10n.signOut,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.50,
                color: colors.danger,
              ),
            ),
            onTap: () => ref.read(authControllerProvider.notifier).logout(),
          ),
          ],
        ),
      ),
    );
  }

  ListTile _tile(
    BuildContext context,
    HoomiColors colors,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Icon(icon, color: colors.accent, size: 20),
      ),
      title: Text(label),
      trailing: Icon(Icons.chevron_right, color: colors.inkSoft, size: 20),
      onTap: onTap,
    );
  }

}
