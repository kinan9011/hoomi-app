import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/preferences/data/preferences_controller.dart';
import '../../features/printing/data/printing_spool_event_listener.dart';
import '../../features/search/ui/global_search_overlay.dart';
import '../../features/shell/widgets/collection_switcher.dart';
import '../../features/shell/widgets/hoomi_bottom_bar.dart';
import '../../features/shell/widgets/keyboard_shortcuts_dialog.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../features/shell/widgets/quick_create_fab.dart';
import '../../l10n/app_localizations.dart';
import '../network/connectivity_service.dart';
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

RouteSpec _rootOf(RouteSpec spec) {
  var root = spec;
  while (root.parent != null) {
    final parent = routeManifest.where((r) => r.id == root.parent).firstOrNull;
    if (parent == null) break;
    root = parent;
  }
  return root;
}

/// True when [path] renders inside the adaptive shell (a branch root or one
/// of its descendants) rather than as a standalone root-navigator page.
bool isShellRoute(String path) {
  final spec = _bestMatch(path);
  return spec != null && _rootOf(spec).primary;
}

/// True when [path] is a shell branch root — the page a user lands on from
/// the drawer, with nothing below it to pop back to.
bool isBranchRoot(String path) => _bestMatch(path)?.primary ?? false;

/// Opens a module destination. Shell routes switch branch with `go` so the
/// drawer stays one tap away; standalone screens are pushed so their own app
/// bar gets a back button, not a dead end.
void openModuleRoute(BuildContext context, String route) {
  if (isShellRoute(route)) {
    context.go(route);
  } else {
    context.push(route);
  }
}

/// AppBar `leading` for screens that build their own AppBar inside the shell.
///
/// Returns null when the page can pop (the AppBar then implies Back) or when
/// no drawer is reachable (wide layouts keep the sidebar visible). Otherwise
/// returns a button that opens the shell's module drawer, so a branch root is
/// never a dead end.
Widget? shellLeading(BuildContext context) {
  if (ModalRoute.of(context)?.canPop ?? false) return null;
  var scaffold = Scaffold.maybeOf(context);
  while (scaffold != null && !scaffold.hasDrawer) {
    scaffold = scaffold.context.findAncestorStateOfType<ScaffoldState>();
  }
  if (scaffold == null) return null;
  final drawerScaffold = scaffold;
  return IconButton(
    icon: const Icon(Icons.menu),
    tooltip: AppLocalizations.of(context)?.openModuleDrawer,
    onPressed: drawerScaffold.openDrawer,
  );
}

/// Back action for the shell's own AppBar.
///
/// The default BackButton pops the nearest Navigator — from the shell that is
/// the root one, where the shell page is first, so it was a no-op. GoRouter
/// pops the deepest (branch) navigator instead; a deep link with nothing
/// beneath falls back to the branch root.
@visibleForTesting
void shellBack(BuildContext context, StatefulNavigationShell shell) {
  final router = GoRouter.of(context);
  if (router.canPop()) {
    router.pop();
  } else {
    shell.goBranch(shell.currentIndex, initialLocation: true);
  }
}

/// Title for the shell's own AppBar: the collection switcher on the bottom-nav
/// home tabs, otherwise the nearest drawer/module label (e.g. "Expenses").
Widget _shellTitle(String path, AppLocalizations l10n) {
  if (bottomNavDestinations.any((d) => d.route == path)) {
    return const CollectionSwitcherTitle();
  }
  RouteSpec? spec = _bestMatch(path);
  while (spec != null && !spec.showInDrawer && !spec.primary) {
    final parentId = spec.parent;
    spec = parentId == null
        ? null
        : routeManifest.where((r) => r.id == parentId).firstOrNull;
  }
  if (spec == null) return const CollectionSwitcherTitle();
  return Text(drawerLabel(spec.id, l10n), overflow: TextOverflow.ellipsis);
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
  /// Safety-net outbox flush. Connectivity flips alone miss "device says
  /// online but the server was unreachable" — a mutation queued then would
  /// otherwise wait for the next network change.
  Timer? _syncTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _syncTimer = Timer.periodic(
      const Duration(minutes: 2),
      (_) => _flushOutboxIfOnline(),
    );
  }

  @override
  void dispose() {
    _syncTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(notificationsControllerProvider.notifier).fetchUnreadCount();
      // Picks up a newer server shell layout (D5); load() never throws.
      unawaited(ref.read(preferencesControllerProvider.notifier).load());
      _flushOutboxIfOnline();
    }
  }

  void _flushOutboxIfOnline() {
    if (ref.read(onlineStatusProvider).valueOrNull != true) return;
    unawaited(ref.read(syncEngineProvider).flushOutbox());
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
    final atBranchRoot = isBranchRoot(currentRoute);

    // The shell draws an AppBar only for screens that don't build their own
    // (manifest show_drawer / show_back_button); everything else owns its
    // chrome and uses [shellLeading] to reach the drawer.
    final appBar = switch (variant) {
      ChromeVariant.moduleBar => AppBar(
        leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
        title: _shellTitle(currentRoute, l10n),
        automaticallyImplyLeading: false,
        actions: [
          _SearchButton(isDesktop: isDesktop),
          const NotificationBell(),
        ],
      ),
      ChromeVariant.backButton => AppBar(
        leading: BackButton(
          onPressed: () => shellBack(context, widget.navigationShell),
        ),
        title: _shellTitle(currentRoute, l10n),
      ),
      ChromeVariant.none => null,
    };
    // Always attached on compact/medium so every screen can open it; the edge
    // swipe is limited to branch roots so it never fights back-swipe.
    final drawer = ModuleDrawer(
      selectedRoute: currentRoute,
      onNavigate: (route) => _navigateFromDrawer(context, route),
    );

    // System back at a module root returns Home instead of closing the app.
    return PopScope(
      canPop: !atBranchRoot || currentRoute == Routes.dashboard_,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.dashboard_);
      },
      child: _wrapWithShortcuts(context, isDesktop, switch (breakpoint) {
        LayoutBreakpoint.compact => Scaffold(
          appBar: appBar,
          drawer: drawer,
          drawerEnableOpenDragGesture: atBranchRoot,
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
                  style: ref.watch(appearanceNotifierProvider).barStyle,
                )
              : null,
        ),
        LayoutBreakpoint.medium => Scaffold(
          appBar: appBar,
          drawer: drawer,
          drawerEnableOpenDragGesture: atBranchRoot,
          body: SafeArea(
            top: false,
            child: Row(
              children: [
                NavigationRail(
                  // Landscape phones land here with ~300dp of height.
                  scrollable: true,
                  selectedIndex: isOnPrimaryDestination
                      ? widget.navigationShell.currentIndex
                      : null,
                  labelType: NavigationRailLabelType.all,
                  destinations: _primaryRailDestinations(l10n),
                  onDestinationSelected: _goToBranch,
                  trailing: const _ScanButton(),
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
      }),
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

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.currentRoute,
    required this.selectedIndex,
    required this.onPrimarySelected,
    required this.onNavigate,
    required this.isDesktop,
  });

  final String currentRoute;
  final int selectedIndex;
  final ValueChanged<int> onPrimarySelected;
  final ValueChanged<String> onNavigate;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const tilePadding = EdgeInsets.symmetric(horizontal: HoomiSpacing.sm);
    final tileShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    );

    // One scroll view for everything: short landscape windows scroll instead
    // of overflowing the fixed header.
    return ModuleNavigationTree(
      selectedRoute: currentRoute,
      onNavigate: onNavigate,
      showHeader: false,
      skipRoutes: {for (final d in bottomNavDestinations) d.route},
      leading: [
        const ListTile(
          leading: Icon(Icons.home_work_outlined),
          title: CollectionSwitcherTitle(),
          contentPadding: tilePadding,
        ),
        Padding(
          padding: tilePadding,
          child: Row(
            children: [
              _SearchButton(isDesktop: isDesktop),
              const _ScanButton(),
              const Spacer(),
              const NotificationBell(),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        for (final (index, destination) in bottomNavDestinations.indexed)
          ListTile(
            contentPadding: tilePadding,
            shape: tileShape,
            leading: Icon(destination.icon),
            title: Text(destination.label(l10n)),
            selected: selectedIndex == index,
            onTap: () => onPrimarySelected(index),
          ),
        const Divider(height: HoomiSpacing.lg),
      ],
    );
  }
}

class _ScanButton extends StatelessWidget {
  const _ScanButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.qr_code_scanner_outlined),
      tooltip: AppLocalizations.of(context)!.scanTitle,
      onPressed: () => context.push(Routes.scan_),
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
    // Offline is already shown by the app-wide NetworkBanner; a perpetual
    // "Reconnecting..." on top of it is noise.
    if (ref.watch(onlineStatusProvider).valueOrNull == false) {
      return const SizedBox.shrink();
    }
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
