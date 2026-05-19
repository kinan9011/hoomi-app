import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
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
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.more)),
      body: ListView(
        children: [
          _tile(
            context,
            hoomiColors,
            Icons.person_outline,
            l10n.profile,
            () => context.push(AppRoutes.profile),
          ),
          _tile(
            context,
            hoomiColors,
            Icons.palette_outlined,
            l10n.appearance,
            () => context.push(AppRoutes.appearance),
          ),
          _tile(
            context,
            hoomiColors,
            Icons.home_work_outlined,
            l10n.homeSettings,
            () => context.push(AppRoutes.settingsCollection),
          ),
          _tile(
            context,
            hoomiColors,
            Icons.group_outlined,
            l10n.peopleAndRoles,
            () => context.push(AppRoutes.settingsMembers),
          ),
          _tile(
            context,
            hoomiColors,
            Icons.shield_outlined,
            l10n.securityTitle,
            () => context.push(AppRoutes.profileSecurity),
          ),
          _tile(
            context,
            hoomiColors,
            Icons.info_outline,
            l10n.aboutTitle,
            () => context.push(AppRoutes.settingsAbout),
          ),
          ListTile(
            leading: Icon(Icons.logout, color: hoomiColors.danger),
            title: Text(l10n.signOut),
            onTap: () => ref.read(authControllerProvider.notifier).logout(),
          ),
        ],
      ),
    );
  }

  ListTile _tile(
    BuildContext context,
    HoomiColors hoomiColors,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: hoomiColors.inkSoft),
      title: Text(label),
      trailing: Icon(Icons.chevron_right, color: hoomiColors.inkMuted),
      onTap: onTap,
    );
  }
}
