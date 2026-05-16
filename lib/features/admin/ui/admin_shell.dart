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
    final selectedIndex =
        currentRoute.startsWith(AppRoutes.adminUnblockRequests) ? 1 : 0;

    void onDestinationSelected(int i) => context.go(
      i == 0 ? AppRoutes.adminUsers : AppRoutes.adminUnblockRequests,
    );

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
