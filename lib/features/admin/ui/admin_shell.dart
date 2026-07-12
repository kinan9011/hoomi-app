import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final selectedIndex = currentRoute.startsWith(Routes.adminUnblockRequests_)
        ? 1
        : currentRoute.startsWith(Routes.adminSubscriptions_)
            ? 2
            : currentRoute.startsWith(Routes.adminCollections_)
                ? 3
                : currentRoute.startsWith(Routes.adminBranding_)
                    ? 4
                    : currentRoute.startsWith(Routes.adminLandingPage_)
                        ? 5
                        : currentRoute.startsWith(Routes.adminAuth_)
                            ? 6
                            : currentRoute.startsWith(Routes.adminAi_)
                                ? 7
                                : currentRoute.startsWith(Routes.adminBackup_)
                                    ? 8
                                    : currentRoute.startsWith(
                                          Routes.adminModules_,
                                        )
                                        ? 9
                                        : currentRoute.startsWith(
                                              Routes.adminSupportLinks_,
                                            )
                                            ? 10
                                            : currentRoute.startsWith(
                                                  Routes.adminInstanceSettings_,
                                                )
                                                ? 11
                                                : currentRoute.startsWith(
                                                      Routes.adminMcpConfig_,
                                                    )
                                                    ? 12
                                                    : 0;

    void onDestinationSelected(int i) => context.go(switch (i) {
      1 => Routes.adminUnblockRequests_,
      2 => Routes.adminSubscriptions_,
      3 => Routes.adminCollections_,
      4 => Routes.adminBranding_,
      5 => Routes.adminLandingPage_,
      6 => Routes.adminAuth_,
      7 => Routes.adminAi_,
      8 => Routes.adminBackup_,
      9 => Routes.adminModules_,
      10 => Routes.adminSupportLinks_,
      11 => Routes.adminInstanceSettings_,
      12 => Routes.adminMcpConfig_,
      _ => Routes.adminUsers_,
    });

    final railDestinations = [
      NavigationRailDestination(
        icon: const Icon(Icons.manage_accounts_outlined),
        selectedIcon: const Icon(Icons.manage_accounts),
        label: Text(l10n.adminUsersTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.lock_open_outlined),
        selectedIcon: const Icon(Icons.lock_open),
        label: Text(l10n.adminUnblockTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.subscriptions_outlined),
        selectedIcon: const Icon(Icons.subscriptions),
        label: Text(l10n.adminSubscriptionsTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.folder_outlined),
        selectedIcon: const Icon(Icons.folder),
        label: Text(l10n.adminCollectionsTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.palette_outlined),
        selectedIcon: const Icon(Icons.palette),
        label: Text(l10n.adminBrandingTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.web_outlined),
        selectedIcon: const Icon(Icons.web),
        label: Text(l10n.adminLandingPageTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.security_outlined),
        selectedIcon: const Icon(Icons.security),
        label: Text(l10n.adminAuthTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.smart_toy_outlined),
        selectedIcon: const Icon(Icons.smart_toy),
        label: Text(l10n.adminAiTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.backup_outlined),
        selectedIcon: const Icon(Icons.backup),
        label: Text(l10n.adminBackupTitle),
      ),
      NavigationRailDestination(
        icon: const Icon(Icons.view_module_outlined),
        selectedIcon: const Icon(Icons.view_module),
        label: Text(l10n.adminModulesTitle),
      ),
      const NavigationRailDestination(
        icon: Icon(Icons.link_outlined),
        selectedIcon: Icon(Icons.link),
        label: Text('Support Links'), // TODO: add l10n key adminSupportLinksTitle
      ),
      const NavigationRailDestination(
        icon: Icon(Icons.settings_outlined),
        selectedIcon: Icon(Icons.settings),
        label: Text('Instance Settings'),
      ),
      const NavigationRailDestination(
        icon: Icon(Icons.smart_toy_outlined),
        selectedIcon: Icon(Icons.smart_toy),
        label: Text('MCP Configuration'),
      ),
    ];

    final drawerItems = [
      ListTile(
        leading: Icon(
          selectedIndex == 0
              ? Icons.manage_accounts
              : Icons.manage_accounts_outlined,
        ),
        title: Text(l10n.adminUsersTitle),
        selected: selectedIndex == 0,
        onTap: () => context.go(Routes.adminUsers_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 1 ? Icons.lock_open : Icons.lock_open_outlined,
        ),
        title: Text(l10n.adminUnblockTitle),
        selected: selectedIndex == 1,
        onTap: () => context.go(Routes.adminUnblockRequests_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 2
              ? Icons.subscriptions
              : Icons.subscriptions_outlined,
        ),
        title: Text(l10n.adminSubscriptionsTitle),
        selected: selectedIndex == 2,
        onTap: () => context.go(Routes.adminSubscriptions_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 3 ? Icons.folder : Icons.folder_outlined,
        ),
        title: Text(l10n.adminCollectionsTitle),
        selected: selectedIndex == 3,
        onTap: () => context.go(Routes.adminCollections_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 4 ? Icons.palette : Icons.palette_outlined,
        ),
        title: Text(l10n.adminBrandingTitle),
        selected: selectedIndex == 4,
        onTap: () => context.go(Routes.adminBranding_),
      ),
      const Divider(
        height: 1,
        indent: HoomiSpacing.md,
        endIndent: HoomiSpacing.md,
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 5 ? Icons.web : Icons.web_outlined,
        ),
        title: Text(l10n.adminLandingPageTitle),
        selected: selectedIndex == 5,
        onTap: () => context.go(Routes.adminLandingPage_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 6 ? Icons.security : Icons.security_outlined,
        ),
        title: Text(l10n.adminAuthTitle),
        selected: selectedIndex == 6,
        onTap: () => context.go(Routes.adminAuth_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 7 ? Icons.smart_toy : Icons.smart_toy_outlined,
        ),
        title: Text(l10n.adminAiTitle),
        selected: selectedIndex == 7,
        onTap: () => context.go(Routes.adminAi_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 8 ? Icons.backup : Icons.backup_outlined,
        ),
        title: Text(l10n.adminBackupTitle),
        selected: selectedIndex == 8,
        onTap: () => context.go(Routes.adminBackup_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 9 ? Icons.view_module : Icons.view_module_outlined,
        ),
        title: Text(l10n.adminModulesTitle),
        selected: selectedIndex == 9,
        onTap: () => context.go(Routes.adminModules_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 10 ? Icons.link : Icons.link_outlined,
        ),
        title: const Text('Support Links'), // TODO: add l10n key adminSupportLinksTitle
        selected: selectedIndex == 10,
        onTap: () => context.go(Routes.adminSupportLinks_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 11 ? Icons.settings : Icons.settings_outlined,
        ),
        title: const Text('Instance Settings'),
        selected: selectedIndex == 11,
        onTap: () => context.go(Routes.adminInstanceSettings_),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 12
              ? Icons.smart_toy
              : Icons.smart_toy_outlined,
        ),
        title: const Text('MCP Configuration'),
        selected: selectedIndex == 12,
        onTap: () => context.go(Routes.adminMcpConfig_),
      ),
    ];

    return switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminPanelTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
          actions: [
            Builder(
              builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),
          ],
        ),
        drawer: Drawer(
          child: SafeArea(child: ListView(children: drawerItems)),
        ),
        body: child,
      ),
      _ => Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminPanelTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
        ),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: selectedIndex,
              destinations: railDestinations,
              onDestinationSelected: onDestinationSelected,
              labelType: NavigationRailLabelType.all,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      ),
    };
  }
}
