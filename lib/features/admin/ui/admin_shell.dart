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
    final selectedIndex = currentRoute.startsWith(AppRoutes.adminUnblockRequests)
        ? 1
        : currentRoute.startsWith(AppRoutes.adminSubscriptions)
            ? 2
            : currentRoute.startsWith(AppRoutes.adminCollections)
                ? 3
                : currentRoute.startsWith(AppRoutes.adminBranding)
                    ? 4
                    : currentRoute.startsWith(AppRoutes.adminLandingPage)
                        ? 5
                        : currentRoute.startsWith(AppRoutes.adminAuth)
                            ? 6
                            : currentRoute.startsWith(AppRoutes.adminAi)
                                ? 7
                                : currentRoute.startsWith(AppRoutes.adminBackup)
                                    ? 8
                                    : currentRoute.startsWith(
                                          AppRoutes.adminModules,
                                        )
                                        ? 9
                                        : currentRoute.startsWith(
                                              AppRoutes.adminSupportLinks,
                                            )
                                            ? 10
                                            : currentRoute.startsWith(
                                                  AppRoutes.adminInstanceSettings,
                                                )
                                                ? 11
                                                : currentRoute.startsWith(
                                                      AppRoutes.adminMcpConfig,
                                                    )
                                                    ? 12
                                                    : 0;

    void onDestinationSelected(int i) => context.go(switch (i) {
      1 => AppRoutes.adminUnblockRequests,
      2 => AppRoutes.adminSubscriptions,
      3 => AppRoutes.adminCollections,
      4 => AppRoutes.adminBranding,
      5 => AppRoutes.adminLandingPage,
      6 => AppRoutes.adminAuth,
      7 => AppRoutes.adminAi,
      8 => AppRoutes.adminBackup,
      9 => AppRoutes.adminModules,
      10 => AppRoutes.adminSupportLinks,
      11 => AppRoutes.adminInstanceSettings,
      12 => AppRoutes.adminMcpConfig,
      _ => AppRoutes.adminUsers,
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
        onTap: () => context.go(AppRoutes.adminUsers),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 1 ? Icons.lock_open : Icons.lock_open_outlined,
        ),
        title: Text(l10n.adminUnblockTitle),
        selected: selectedIndex == 1,
        onTap: () => context.go(AppRoutes.adminUnblockRequests),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 2
              ? Icons.subscriptions
              : Icons.subscriptions_outlined,
        ),
        title: Text(l10n.adminSubscriptionsTitle),
        selected: selectedIndex == 2,
        onTap: () => context.go(AppRoutes.adminSubscriptions),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 3 ? Icons.folder : Icons.folder_outlined,
        ),
        title: Text(l10n.adminCollectionsTitle),
        selected: selectedIndex == 3,
        onTap: () => context.go(AppRoutes.adminCollections),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 4 ? Icons.palette : Icons.palette_outlined,
        ),
        title: Text(l10n.adminBrandingTitle),
        selected: selectedIndex == 4,
        onTap: () => context.go(AppRoutes.adminBranding),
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
        onTap: () => context.go(AppRoutes.adminLandingPage),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 6 ? Icons.security : Icons.security_outlined,
        ),
        title: Text(l10n.adminAuthTitle),
        selected: selectedIndex == 6,
        onTap: () => context.go(AppRoutes.adminAuth),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 7 ? Icons.smart_toy : Icons.smart_toy_outlined,
        ),
        title: Text(l10n.adminAiTitle),
        selected: selectedIndex == 7,
        onTap: () => context.go(AppRoutes.adminAi),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 8 ? Icons.backup : Icons.backup_outlined,
        ),
        title: Text(l10n.adminBackupTitle),
        selected: selectedIndex == 8,
        onTap: () => context.go(AppRoutes.adminBackup),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 9 ? Icons.view_module : Icons.view_module_outlined,
        ),
        title: Text(l10n.adminModulesTitle),
        selected: selectedIndex == 9,
        onTap: () => context.go(AppRoutes.adminModules),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 10 ? Icons.link : Icons.link_outlined,
        ),
        title: const Text('Support Links'), // TODO: add l10n key adminSupportLinksTitle
        selected: selectedIndex == 10,
        onTap: () => context.go(AppRoutes.adminSupportLinks),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 11 ? Icons.settings : Icons.settings_outlined,
        ),
        title: const Text('Instance Settings'),
        selected: selectedIndex == 11,
        onTap: () => context.go(AppRoutes.adminInstanceSettings),
      ),
      ListTile(
        leading: Icon(
          selectedIndex == 12
              ? Icons.smart_toy
              : Icons.smart_toy_outlined,
        ),
        title: const Text('MCP Configuration'),
        selected: selectedIndex == 12,
        onTap: () => context.go(AppRoutes.adminMcpConfig),
      ),
    ];

    return switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminPanelTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(AppRoutes.dashboard),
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
            onPressed: () => context.go(AppRoutes.dashboard),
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
