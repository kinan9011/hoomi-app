import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../l10n/app_localizations.dart';
import '../theme/breakpoints.dart';
import '../theme/hoomi_spacing.dart';
import 'module_drawer.dart';
import 'navigation_destinations.dart';

class AdaptiveShell extends ConsumerWidget {
  const AdaptiveShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final currentRoute = GoRouterState.of(context).uri.path;

    return switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: AppBar(
          title: Text(l10n.appTitle),
          leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
        ),
        drawer: ModuleDrawer(
          selectedRoute: currentRoute,
          onNavigate: (route) => _navigateFromDrawer(context, route),
        ),
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          destinations: _primaryNavigationDestinations(l10n),
          onDestinationSelected: (index) => _goToBranch(index),
        ),
      ),
      LayoutBreakpoint.medium => Scaffold(
        appBar: AppBar(
          title: Text(l10n.appTitle),
          leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
        ),
        drawer: ModuleDrawer(
          selectedRoute: currentRoute,
          onNavigate: (route) => _navigateFromDrawer(context, route),
        ),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              labelType: NavigationRailLabelType.all,
              destinations: _primaryRailDestinations(l10n),
              onDestinationSelected: (index) => _goToBranch(index),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      ),
      LayoutBreakpoint.expanded => Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: 304,
              child: SafeArea(
                child: _DesktopSidebar(
                  currentRoute: currentRoute,
                  selectedIndex: navigationShell.currentIndex,
                  onPrimarySelected: _goToBranch,
                  onNavigate: (route) => context.go(route),
                  onSignOut: () {
                    ref.read(authControllerProvider.notifier).logout();
                  },
                ),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      ),
    };
  }

  void _goToBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  void _navigateFromDrawer(BuildContext context, String route) {
    Navigator.of(context).pop();
    context.go(route);
  }

  List<NavigationDestination> _primaryNavigationDestinations(
    AppLocalizations l10n,
  ) {
    return primaryDestinations
        .map(
          (destination) => NavigationDestination(
            icon: Icon(destination.icon),
            label: destination.labelBuilder(l10n),
          ),
        )
        .toList(growable: false);
  }

  List<NavigationRailDestination> _primaryRailDestinations(
    AppLocalizations l10n,
  ) {
    return primaryDestinations
        .map(
          (destination) => NavigationRailDestination(
            icon: Icon(destination.icon),
            label: Text(destination.labelBuilder(l10n)),
          ),
        )
        .toList(growable: false);
  }
}

class _DesktopSidebar extends ConsumerWidget {
  const _DesktopSidebar({
    required this.currentRoute,
    required this.selectedIndex,
    required this.onPrimarySelected,
    required this.onNavigate,
    required this.onSignOut,
  });

  final String currentRoute;
  final int selectedIndex;
  final ValueChanged<int> onPrimarySelected;
  final ValueChanged<String> onNavigate;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isSuperuser =
        ref.watch(authControllerProvider).user?.isSuperuser ?? false;

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
              vertical: HoomiSpacing.xs,
            ),
            child: Text(
              l10n.appTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          ...List.generate(primaryDestinations.length, (index) {
            final destination = primaryDestinations[index];
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.sm,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              leading: Icon(destination.icon),
              title: Text(destination.labelBuilder(l10n)),
              selected: selectedIndex == index,
              onTap: () => onPrimarySelected(index),
            );
          }),
          const SizedBox(height: HoomiSpacing.md),
          Expanded(
            child: ModuleNavigationSections(
              selectedRoute: currentRoute,
              onNavigate: onNavigate,
              onSignOut: onSignOut,
              showHeader: false,
              isSuperuser: isSuperuser,
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerButton extends StatelessWidget {
  const _DrawerButton({required this.tooltip});

  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => IconButton(
        tooltip: tooltip,
        onPressed: () => Scaffold.of(context).openDrawer(),
        icon: const Icon(Icons.menu),
      ),
    );
  }
}
