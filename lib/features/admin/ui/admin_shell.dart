import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/routing/app_router.dart';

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
                    : 0;

    void onDestinationSelected(int i) => context.go(switch (i) {
      1 => AppRoutes.adminUnblockRequests,
      2 => AppRoutes.adminSubscriptions,
      3 => AppRoutes.adminCollections,
      4 => AppRoutes.adminBranding,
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
    ];

    return switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminPanelTitle),
          leading: Builder(
            builder: (ctx) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),
        ),
        drawer: Drawer(
          child: SafeArea(child: ListView(children: drawerItems)),
        ),
        body: child,
      ),
      _ => Scaffold(
        appBar: AppBar(title: Text(l10n.adminPanelTitle)),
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
