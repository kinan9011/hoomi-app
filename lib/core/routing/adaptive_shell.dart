import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/search/ui/global_search_overlay.dart';
import '../../features/shell/widgets/collection_switcher.dart';
import '../../features/shell/widgets/keyboard_shortcuts_dialog.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../features/shell/widgets/quick_create_fab.dart';
import '../../l10n/app_localizations.dart';
import '../theme/breakpoints.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';
import 'app_router.dart';
import '../websocket/websocket_provider.dart';
import '../websocket/websocket_service.dart';
import 'module_drawer.dart';
import 'navigation_destinations.dart';

class AdaptiveShell extends ConsumerStatefulWidget {
  const AdaptiveShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends ConsumerState<AdaptiveShell>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(notificationsControllerProvider.notifier).fetchUnreadCount();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Keep WS event listener alive while shell is mounted.
    ref.watch(wsEventListenerProvider);

    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isDesktop = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);

    return _wrapWithShortcuts(
      context,
      isDesktop,
      switch (breakpoint) {
        LayoutBreakpoint.compact => Scaffold(
          appBar: AppBar(
            title: const CollectionSwitcherTitle(),
            leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
            actions: [
              _SearchButton(isDesktop: isDesktop),
              const NotificationBell(),
            ],
          ),
          drawer: ModuleDrawer(
            selectedRoute: currentRoute,
            onNavigate: (route) => _navigateFromDrawer(context, route),
          ),
          body: Column(
            children: [
              const _WsReconnectionBanner(),
              Expanded(child: widget.navigationShell),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            heroTag: 'scan-fab',
            backgroundColor: hoomiColors.accent,
            foregroundColor: hoomiColors.accentInk,
            elevation: 4,
            tooltip: 'Scan Item',
            onPressed: () => context.go(AppRoutes.scan),
            child: const Icon(Icons.qr_code_scanner_outlined, size: 26),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          bottomNavigationBar: DecoratedBox(
            decoration: BoxDecoration(
              color: hoomiColors.bgRaised,
              border: Border(
                top: BorderSide(color: hoomiColors.hairlineSoft, width: 0.5),
              ),
            ),
            child: NavigationBar(
              backgroundColor: Colors.transparent,
              selectedIndex: widget.navigationShell.currentIndex,
              destinations: _primaryNavigationDestinations(l10n),
              onDestinationSelected: _goToBranch,
            ),
          ),
        ),
        LayoutBreakpoint.medium => Scaffold(
          appBar: AppBar(
            title: const CollectionSwitcherTitle(),
            leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
            actions: [
              _SearchButton(isDesktop: isDesktop),
              const NotificationBell(),
            ],
          ),
          drawer: ModuleDrawer(
            selectedRoute: currentRoute,
            onNavigate: (route) => _navigateFromDrawer(context, route),
          ),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: widget.navigationShell.currentIndex,
                labelType: NavigationRailLabelType.all,
                destinations: _primaryRailDestinations(l10n),
                onDestinationSelected: (index) => _goToBranch(index),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                child: Column(
                  children: [
                    const _WsReconnectionBanner(),
                    Expanded(child: widget.navigationShell),
                  ],
                ),
              ),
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
                    selectedIndex: widget.navigationShell.currentIndex,
                    onPrimarySelected: _goToBranch,
                    onNavigate: (route) => context.go(route),
                    onSignOut: () {
                      ref.read(authControllerProvider.notifier).logout();
                    },
                    isDesktop: isDesktop,
                  ),
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                child: Column(
                  children: [
                    const _WsReconnectionBanner(),
                    Expanded(child: widget.navigationShell),
                  ],
                ),
              ),
            ],
          ),
        ),
      },
    );
  }

  Widget _wrapWithShortcuts(
    BuildContext context,
    bool isDesktop,
    Widget child,
  ) {
    if (!isDesktop) return child;

    final modifier = defaultTargetPlatform == TargetPlatform.macOS
        ? LogicalKeyboardKey.meta
        : LogicalKeyboardKey.control;

    return Shortcuts(
      shortcuts: {
        LogicalKeySet(modifier, LogicalKeyboardKey.keyN):
            const _QuickCreateIntent(),
        LogicalKeySet(modifier, LogicalKeyboardKey.keyF):
            const _OpenSearchIntent(),
        LogicalKeySet(modifier, LogicalKeyboardKey.slash):
            const _ShowShortcutsIntent(),
      },
      child: Actions(
        actions: {
          _QuickCreateIntent: CallbackAction<_QuickCreateIntent>(
            onInvoke: (_) {
              QuickCreateFab.show(context, ref);
              return null;
            },
          ),
          _OpenSearchIntent: CallbackAction<_OpenSearchIntent>(
            onInvoke: (_) {
              GlobalSearchOverlay.show(context);
              return null;
            },
          ),
          _ShowShortcutsIntent: CallbackAction<_ShowShortcutsIntent>(
            onInvoke: (_) {
              KeyboardShortcutsDialog.show(context);
              return null;
            },
          ),
        },
        child: Focus(autofocus: true, child: child),
      ),
    );
  }

  void _goToBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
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
    required this.isDesktop,
  });

  final String currentRoute;
  final int selectedIndex;
  final ValueChanged<int> onPrimarySelected;
  final ValueChanged<String> onNavigate;
  final VoidCallback onSignOut;
  final bool isDesktop;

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
          ListTile(
            leading: const Icon(Icons.home_work_outlined),
            title: const CollectionSwitcherTitle(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Row(
              children: [
                _SearchButton(isDesktop: isDesktop),
                const Spacer(),
                const NotificationBell(),
              ],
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

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tooltip = isDesktop
        ? '${l10n.globalSearchTooltip} (${defaultTargetPlatform == TargetPlatform.macOS ? 'Cmd' : 'Ctrl'}+F)'
        : l10n.globalSearchTooltip;

    return IconButton(
      icon: const Icon(Icons.search),
      tooltip: tooltip,
      onPressed: () => GlobalSearchOverlay.show(context),
    );
  }
}

class _WsReconnectionBanner extends ConsumerWidget {
  const _WsReconnectionBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(webSocketServiceProvider);
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ValueListenableBuilder<WsConnectionState>(
      valueListenable: service.connectionState,
      builder: (context, state, _) {
        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          child: switch (state) {
            WsConnectionState.reconnecting => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              color: colorScheme.surfaceContainerHighest,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_off,
                    size: 20,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(
                    l10n.wsReconnecting,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            WsConnectionState.disconnected => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              color: colorScheme.errorContainer,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_off,
                    size: 20,
                    color: colorScheme.onErrorContainer,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Flexible(
                    child: Text(
                      l10n.wsDisconnected,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onErrorContainer,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  TextButton(
                    onPressed: () => service.manualReconnect(),
                    child: Text(l10n.wsRetry),
                  ),
                ],
              ),
            ),
            WsConnectionState.connected ||
            WsConnectionState.connecting => const SizedBox.shrink(),
          },
        );
      },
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

class _QuickCreateIntent extends Intent {
  const _QuickCreateIntent();
}

class _OpenSearchIntent extends Intent {
  const _OpenSearchIntent();
}

class _ShowShortcutsIntent extends Intent {
  const _ShowShortcutsIntent();
}
