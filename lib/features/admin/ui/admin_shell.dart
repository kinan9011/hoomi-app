import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/unblock_requests_controller.dart';
import 'widgets/admin_form_helpers.dart';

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
    final selectedIndex = _selectedIndex(currentRoute);

    Future<void> navigate(int index) async {
      if (!await confirmAdminLeave(context) || !context.mounted) return;
      context.go(_routeForIndex(index));
    }

    Future<void> leaveAdmin() async {
      if (!await confirmAdminLeave(context) || !context.mounted) return;
      context.go(Routes.dashboard_);
    }

    // Pending unblock requests; the badge hides while loading or on error.
    final pendingUnblocks =
        ref.watch(adminPendingUnblockCountProvider).valueOrNull ?? 0;

    final destinations = <NavigationDrawerDestination>[
      NavigationDrawerDestination(
        icon: const Icon(Icons.manage_accounts_outlined),
        selectedIcon: const Icon(Icons.manage_accounts),
        label: Text(l10n.adminUsersTitle),
      ),
      NavigationDrawerDestination(
        icon: _countBadge(
          pendingUnblocks,
          const Icon(Icons.lock_open_outlined),
        ),
        selectedIcon: _countBadge(pendingUnblocks, const Icon(Icons.lock_open)),
        label: Text(l10n.adminUnblockTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.subscriptions_outlined),
        selectedIcon: const Icon(Icons.subscriptions),
        label: Text(l10n.adminSubscriptionsTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.folder_outlined),
        selectedIcon: const Icon(Icons.folder),
        label: Text(l10n.adminCollectionsTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.palette_outlined),
        selectedIcon: const Icon(Icons.palette),
        label: Text(l10n.adminBrandingTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.web_outlined),
        selectedIcon: const Icon(Icons.web),
        label: Text(l10n.adminLandingPageTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.security_outlined),
        selectedIcon: const Icon(Icons.security),
        label: Text(l10n.adminAuthTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.tune_outlined),
        selectedIcon: const Icon(Icons.tune),
        label: Text(l10n.adminAiTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.backup_outlined),
        selectedIcon: const Icon(Icons.backup),
        label: Text(l10n.adminBackupTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.view_module_outlined),
        selectedIcon: const Icon(Icons.view_module),
        label: Text(l10n.adminModulesTitle),
      ),
      NavigationDrawerDestination(
        icon: const Icon(Icons.settings_outlined),
        selectedIcon: const Icon(Icons.settings),
        label: Text(l10n.adminInstanceSettingsTitle),
      ),
    ];

    Widget navigation({required ValueChanged<int> onDestinationSelected}) {
      return NavigationDrawer(
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(28, 24, 24, 16),
            child: Text(
              l10n.adminPanelTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...destinations,
        ],
      );
    }

    // A 304dp side panel leaves too little room below 900dp, so tablets in
    // portrait use the drawer like phones.
    final compact = context.breakpoint != LayoutBreakpoint.expanded;
    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this shell header as
      // the single source for navigation and the admin title.
      appBar: AppBar(
        title: Text(l10n.adminPanelTitle),
        leading: compact
            ? Builder(
                builder: (ctx) => IconButton(
                  icon: _countBadge(pendingUnblocks, const Icon(Icons.menu)),
                  tooltip: MaterialLocalizations.of(ctx).openAppDrawerTooltip,
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                ),
              )
            : IconButton(
                icon: const BackButtonIcon(),
                tooltip: l10n.adminBackToDashboard,
                onPressed: leaveAdmin,
              ),
        actions: compact
            ? [
                IconButton(
                  icon: const Icon(Icons.home_outlined),
                  tooltip: l10n.adminBackToDashboard,
                  onPressed: leaveAdmin,
                ),
              ]
            : null,
      ),
      drawer: compact
          ? Builder(
              builder: (drawerContext) => navigation(
                onDestinationSelected: (index) {
                  Navigator.of(drawerContext).pop();
                  navigate(index);
                },
              ),
            )
          : null,
      body: HoomiFoldAwarePane(
        child: compact
            ? child
            : Row(
                children: [
                  SizedBox(
                    width: 304,
                    child: navigation(onDestinationSelected: navigate),
                  ),
                  const VerticalDivider(width: 1),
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

  static int _selectedIndex(String route) {
    if (route.startsWith(Routes.adminUnblockRequests_)) return 1;
    if (route.startsWith(Routes.adminSubscriptions_)) return 2;
    if (route.startsWith(Routes.adminCollections_)) return 3;
    if (route.startsWith(Routes.adminBranding_)) return 4;
    if (route.startsWith(Routes.adminSupportLinks_)) return 4;
    if (route.startsWith(Routes.adminLandingPage_)) return 5;
    if (route.startsWith(Routes.adminAuth_)) return 6;
    if (route.startsWith(Routes.adminAi_)) return 7;
    if (route.startsWith(Routes.adminMcpConfig_)) return 7;
    if (route.startsWith(Routes.adminBackup_)) return 8;
    if (route.startsWith(Routes.adminModules_)) return 9;
    if (route.startsWith(Routes.adminInstanceSettings_)) return 10;
    return 0;
  }

  static String _routeForIndex(int index) => switch (index) {
    1 => Routes.adminUnblockRequests_,
    2 => Routes.adminSubscriptions_,
    3 => Routes.adminCollections_,
    4 => Routes.adminBranding_,
    5 => Routes.adminLandingPage_,
    6 => Routes.adminAuth_,
    7 => Routes.adminAi_,
    8 => Routes.adminBackup_,
    9 => Routes.adminModules_,
    10 => Routes.adminInstanceSettings_,
    _ => Routes.adminUsers_,
  };
}
