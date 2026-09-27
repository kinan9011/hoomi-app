import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/_shared/providers.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/printing/data/printing_spool_event_listener.dart';
import '../../features/search/ui/global_search_overlay.dart';
import '../../features/shell/widgets/collection_switcher.dart';
import '../../features/shell/widgets/hoomi_bottom_bar.dart';
import '../../features/shell/widgets/keyboard_shortcuts_dialog.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../features/shell/widgets/quick_create_fab.dart';
import '../../l10n/app_localizations.dart';
import '../offline/sync_engine_provider.dart';
import '../theme/appearance_notifier.dart';
import '../theme/breakpoints.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';
import 'app_router.dart';
import '../websocket/websocket_service.dart';
import 'bottom_nav_destinations.dart';
import 'module_drawer.dart';

class AdaptiveShell extends ConsumerStatefulWidget {
  const AdaptiveShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AdaptiveShell> createState() => _AdaptiveShellState();
}

/// Returns true if [resolvedPath] matches [specPath], treating spec segments
/// that start with ':' as single-segment wildcards.
bool _specMatches(String resolvedPath, String specPath) {
  final urlSegs = resolvedPath.split('/').where((s) => s.isNotEmpty).toList();
  final specSegs = specPath.split('/').where((s) => s.isNotEmpty).toList();
  if (urlSegs.length != specSegs.length) return false;
  for (int i = 0; i < specSegs.length; i++) {
    if (specSegs[i].startsWith(':')) continue;
    if (specSegs[i] != urlSegs[i]) return false;
  }
  return true;
}

/// Returns the most-specific manifest spec for [resolvedPath], or null if
/// none match. "Most specific" = the spec with the most literal
/// (non-wildcard) segments.
RouteSpec? _bestMatch(String resolvedPath) {
  RouteSpec? best;
  int bestScore = -1;
  for (final spec in routeManifest) {
    if (!_specMatches(resolvedPath, spec.path)) continue;
    final score = spec.path
        .split('/')
        .where((s) => s.isNotEmpty && !s.startsWith(':'))
        .length;
    if (score > bestScore) {
      bestScore = score;
      best = spec;
    }
  }
  return best;
}

/// Opens a module destination. Screens without drawer chrome live outside the
/// shell; push them so their own app bar gets a back button, not a dead end.
void openModuleRoute(BuildContext context, String route) {
  if (routeChrome(route).showDrawer) {
    context.go(route);
  } else {
    context.push(route);
  }
}

/// Returns the chrome configuration for [path] from the manifest.
/// Falls back to "drawer + no back button" for unknown routes.
({bool showDrawer, bool showBackButton}) routeChrome(String path) {
  final spec = _bestMatch(path);
  if (spec == null) return (showDrawer: true, showBackButton: false);
  return (showDrawer: spec.showDrawer, showBackButton: spec.showBackButton);
}

enum ChromeVariant { moduleBar, backButton, none }

ChromeVariant chromeVariantFor(String path) {
  final chrome = routeChrome(path);
  if (chrome.showBackButton) return ChromeVariant.backButton;
  if (chrome.showDrawer) return ChromeVariant.moduleBar;
  return ChromeVariant.none;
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
    // Keep the printing spool event listener alive for the lifetime of
    // the shell. Watching it here (rather than inside a leaf widget)
    // ensures the subscription outlives any single route push.
    ref.watch(printingSpoolEventListenerProvider);
    // Keep the non-autoDispose SyncEngine alive for the shell's lifetime,
    // the same way the printing listener above is kept alive.
    ref.watch(syncEngineProvider);

    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isDesktop =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);
    final isOnPrimaryDestination = bottomNavDestinations.any(
      (d) => d.route == currentRoute,
    );
    final variant = chromeVariantFor(currentRoute);

    return _wrapWithShortcuts(context, isDesktop, switch (breakpoint) {
      LayoutBreakpoint.compact => Scaffold(
        appBar: switch (variant) {
          ChromeVariant.moduleBar => AppBar(
            leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
            title: const CollectionSwitcherTitle(),
            automaticallyImplyLeading: false,
            actions: [
              _SearchButton(isDesktop: isDesktop),
              const NotificationBell(),
            ],
          ),
          ChromeVariant.backButton => AppBar(
            leading: const BackButton(),
            title: const CollectionSwitcherTitle(),
          ),
          ChromeVariant.none => null,
        },
        drawer: variant == ChromeVariant.moduleBar
            ? ModuleDrawer(
                selectedRoute: currentRoute,
                onNavigate: (route) => _navigateFromDrawer(context, route),
              )
            : null,
        body: Column(
          children: [
            const _WsReconnectionBanner(),
            Expanded(child: widget.navigationShell),
          ],
        ),
        bottomNavigationBar: isOnPrimaryDestination
            ? HoomiBottomBar(
                selectedIndex: widget.navigationShell.currentIndex,
                onBranchSelected: _goToBranch,
                hoomiColors: hoomiColors,
                l10n: l10n,
                style: ref.watch(appearanceNotifierProvider).bottomBarStyle,
              )
            : null,
      ),
      LayoutBreakpoint.medium => Scaffold(
        appBar: switch (variant) {
          ChromeVariant.moduleBar => AppBar(
            leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
            title: const CollectionSwitcherTitle(),
            automaticallyImplyLeading: false,
            actions: [
              _SearchButton(isDesktop: isDesktop),
              const NotificationBell(),
            ],
          ),
          ChromeVariant.backButton => AppBar(
            leading: const BackButton(),
            title: const CollectionSwitcherTitle(),
          ),
          ChromeVariant.none => null,
        },
        drawer: variant == ChromeVariant.moduleBar
            ? ModuleDrawer(
                selectedRoute: currentRoute,
                onNavigate: (route) => _navigateFromDrawer(context, route),
              )
            : null,
        body: SafeArea(
          top: false,
          child: Row(
            children: [
              NavigationRail(
                selectedIndex: isOnPrimaryDestination
                    ? widget.navigationShell.currentIndex
                    : null,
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
      ),
      LayoutBreakpoint.expanded => Scaffold(
        body: SafeArea(
          top: false,
          child: Row(
            children: [
              SizedBox(
                width: 304,
                child: SafeArea(
                  child: _DesktopSidebar(
                    currentRoute: currentRoute,
                    selectedIndex: widget.navigationShell.currentIndex,
                    onPrimarySelected: _goToBranch,
                    onNavigate: (route) => openModuleRoute(context, route),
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
      ),
    });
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
        LogicalKeySet(modifier, LogicalKeyboardKey.keyK):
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
    openModuleRoute(context, route);
  }

  List<NavigationRailDestination> _primaryRailDestinations(
    AppLocalizations l10n,
  ) {
    return bottomNavDestinations
        .map(
          (destination) => NavigationRailDestination(
            icon: Icon(destination.icon),
            label: Text(destination.label(l10n)),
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
    final enabledModules = ref.watch(enabledModulesProvider);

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
          ...List.generate(bottomNavDestinations.length, (index) {
            final destination = bottomNavDestinations[index];
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.sm,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              leading: Icon(destination.icon),
              title: Text(destination.label(l10n)),
              selected: selectedIndex == index,
              onTap: () => onPrimarySelected(index),
            );
          }),
          const SizedBox(height: HoomiSpacing.md),
          Expanded(
            child: ModuleNavigationTree(
              selectedRoute: currentRoute,
              onNavigate: onNavigate,
              onSignOut: onSignOut,
              showHeader: false,
              isSuperuser: isSuperuser,
              enabledModules: enabledModules,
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
        ? '${l10n.globalSearchTooltip}  ${defaultTargetPlatform == TargetPlatform.macOS ? '⌘K' : 'Ctrl+K'}'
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
                  Text(l10n.wsReconnecting, style: textTheme.bodySmall),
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
