import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/nav_rows.dart';
import '../controllers/unblock_requests_controller.dart';
import 'widgets/admin_form_helpers.dart';

/// One admin page in the section menu.
class _Dest {
  const _Dest(this.route, this.icon, this.selectedIcon, this.label);

  final String route;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Hub-style admin shell: a section menu (drawer on phones, a glass sidebar
/// from 900 px) beside the page of the selected section. Leaving a section
/// with unsaved edits asks first ([confirmAdminLeave]).
class AdminShell extends ConsumerWidget {
  const AdminShell({
    super.key,
    required this.child,
    // this.showAppBar = true,
  });

  final Widget child;
  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final selected = _selectedRoute(currentRoute);

    Future<void> navigate(String route) async {
      if (!await confirmAdminLeave(context) || !context.mounted) return;
      context.go(route);
    }

    Future<void> leaveAdmin() async {
      if (!await confirmAdminLeave(context) || !context.mounted) return;
      context.go(Routes.dashboard_);
    }

    // Pending unblock requests; the badge hides while loading or on error.
    final pendingUnblocks =
        ref.watch(adminPendingUnblockCountProvider).valueOrNull ?? 0;

    final groups = <(String, List<_Dest>)>[
      (
        l10n.adminShellGroupPeople,
        [
          _Dest(
            Routes.adminUsers_,
            Icons.manage_accounts_outlined,
            Icons.manage_accounts,
            l10n.adminUsersTitle,
          ),
          _Dest(
            Routes.adminUnblockRequests_,
            Icons.lock_open_outlined,
            Icons.lock_open,
            l10n.adminUnblockTitle,
          ),
          _Dest(
            Routes.adminSubscriptions_,
            Icons.subscriptions_outlined,
            Icons.subscriptions,
            l10n.adminSubscriptionsTitle,
          ),
          _Dest(
            Routes.adminCollections_,
            Icons.folder_outlined,
            Icons.folder,
            l10n.adminCollectionsTitle,
          ),
        ],
      ),
      (
        l10n.adminShellGroupContent,
        [
          _Dest(
            Routes.adminBranding_,
            Icons.palette_outlined,
            Icons.palette,
            l10n.adminBrandingTitle,
          ),
          _Dest(
            Routes.adminLandingPage_,
            Icons.web_outlined,
            Icons.web,
            l10n.adminLandingPageTitle,
          ),
        ],
      ),
      (
        l10n.adminShellGroupInstance,
        [
          _Dest(
            Routes.adminAuth_,
            Icons.security_outlined,
            Icons.security,
            l10n.adminAuthTitle,
          ),
          _Dest(
            Routes.adminAi_,
            Icons.tune_outlined,
            Icons.tune,
            l10n.adminAiTitle,
          ),
          _Dest(
            Routes.adminBackup_,
            Icons.backup_outlined,
            Icons.backup,
            l10n.adminBackupTitle,
          ),
          _Dest(
            Routes.adminModules_,
            Icons.view_module_outlined,
            Icons.view_module,
            l10n.adminModulesTitle,
          ),
          _Dest(
            Routes.adminInstanceSettings_,
            Icons.settings_outlined,
            Icons.settings,
            l10n.adminInstanceSettingsTitle,
          ),
        ],
      ),
    ];

    Widget menu({
      required NavDensity density,
      required ValueChanged<String> onSelected,
    }) {
      return ListView(
        padding: EdgeInsets.zero,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 10, 6),
            child: Semantics(
              header: true,
              child: Text(
                l10n.adminPanelTitle,
                style: hText(context, 20, weight: FontWeight.w800),
              ),
            ),
          ),
          for (final (label, dests) in groups) ...[
            NavSectionLabel(label),
            for (final d in dests)
              NavRow(
                key: ValueKey('adminNav.${d.route}'),
                density: density,
                leading: _countBadge(
                  d.route == Routes.adminUnblockRequests_ ? pendingUnblocks : 0,
                  Icon(d.route == selected ? d.selectedIcon : d.icon),
                ),
                label: d.label,
                selected: d.route == selected,
                onTap: () => onSelected(d.route),
              ),
          ],
        ],
      );
    }

    final g = context.glass;
    // A 264 px side panel leaves too little room below 900 px, so tablets in
    // portrait use the drawer like phones.
    final compact = context.breakpoint != LayoutBreakpoint.expanded;
    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // The shell header is the single source for navigation and the admin
      // title; pages draw none of their own.
      appBar: _AdminTopBar(
        title: l10n.adminPanelTitle,
        backLabel: l10n.adminBackToDashboard,
        compact: compact,
        pendingUnblocks: pendingUnblocks,
        onLeave: leaveAdmin,
      ),
      drawer: compact
          ? Builder(
              builder: (drawerContext) {
                final mq = MediaQuery.of(drawerContext);
                final shape = BorderRadiusDirectional.horizontal(
                  end: Radius.circular(g.radius + 6),
                );
                return Drawer(
                  width: 318,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: shape),
                  child: GlassSurface(
                    decoration: g.sheet.copyWith(
                      borderRadius: shape.resolve(
                        Directionality.of(drawerContext),
                      ),
                    ),
                    blur: g.sheetBlur,
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        14,
                        mq.padding.top + 14,
                        14,
                        mq.padding.bottom + 20,
                      ),
                      child: menu(
                        density: NavDensity.drawer,
                        onSelected: (route) {
                          Navigator.of(drawerContext).pop();
                          navigate(route);
                        },
                      ),
                    ),
                  ),
                );
              },
            )
          : null,
      body: HoomiFoldAwarePane(
        child: compact
            ? child
            : Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 0, 12),
                    child: GlassSurface(
                      decoration: g.bar.copyWith(
                        borderRadius: BorderRadius.circular(g.radius + 4),
                      ),
                      blur: g.barBlur,
                      child: SizedBox(
                        width: 264,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            12,
                            18,
                            12,
                            12,
                          ),
                          child: menu(
                            density: NavDensity.sidebar,
                            onSelected: navigate,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: child),
                ],
              ),
      ),
    );
  }

  static Widget _countBadge(int count, Widget icon) => Badge(
    isLabelVisible: count > 0,
    label: Text(count > 99 ? '99+' : '$count'),
    child: icon,
  );

  /// The menu route that owns [route] (aliases map to their page).
  static String _selectedRoute(String route) {
    bool under(String p) => route == p || route.startsWith('$p/');
    if (under(Routes.adminUnblockRequests_)) {
      return Routes.adminUnblockRequests_;
    }
    if (under(Routes.adminSubscriptions_)) return Routes.adminSubscriptions_;
    if (under(Routes.adminCollections_)) return Routes.adminCollections_;
    if (under(Routes.adminBranding_) || under(Routes.adminSupportLinks_)) {
      return Routes.adminBranding_;
    }
    if (under(Routes.adminLandingPage_)) return Routes.adminLandingPage_;
    if (under(Routes.adminAuth_)) return Routes.adminAuth_;
    if (under(Routes.adminAi_) || under(Routes.adminMcpConfig_)) {
      return Routes.adminAi_;
    }
    if (under(Routes.adminBackup_)) return Routes.adminBackup_;
    if (under(Routes.adminModules_)) return Routes.adminModules_;
    if (under(Routes.adminInstanceSettings_)) {
      return Routes.adminInstanceSettings_;
    }
    return Routes.adminUsers_;
  }
}

/// Glass top bar of the admin shell. Phones: menu (with the pending-unblock
/// count), title, home. Desktop: a Back to dashboard button and the title;
/// the sidebar carries the navigation.
class _AdminTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _AdminTopBar({
    required this.title,
    required this.backLabel,
    required this.compact,
    required this.pendingUnblocks,
    required this.onLeave,
  });

  final String title;
  final String backLabel;
  final bool compact;
  final int pendingUnblocks;
  final VoidCallback onLeave;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final heading = Semantics(
      header: true,
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: compact ? TextAlign.center : TextAlign.start,
        style: hText(context, compact ? 16 : 22, weight: FontWeight.w700),
      ),
    );
    return Material(
      type: MaterialType.transparency,
      child: compact
          ? Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16, top + 10, 16, 10),
              child: Row(
                children: [
                  Builder(
                    builder: (ctx) => HIconButton(
                      icon: Icons.menu_rounded,
                      label: MaterialLocalizations.of(ctx).openAppDrawerTooltip,
                      badgeCount: pendingUnblocks,
                      onPressed: () => Scaffold.of(ctx).openDrawer(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: heading),
                  const SizedBox(width: 10),
                  HIconButton(
                    icon: Icons.home_outlined,
                    label: backLabel,
                    onPressed: onLeave,
                  ),
                ],
              ),
            )
          : Padding(
              padding: EdgeInsetsDirectional.fromSTEB(32, top + 22, 32, 14),
              child: Row(
                children: [
                  HButton.glass(
                    small: true,
                    icon: Icons.arrow_back_rounded,
                    label: backLabel,
                    onPressed: onLeave,
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: heading),
                ],
              ),
            ),
    );
  }
}
