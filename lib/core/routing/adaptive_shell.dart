import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/_shared/module_definitions.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/preferences/data/preferences_controller.dart';
import '../../features/printing/data/printing_spool_event_listener.dart';
import '../../features/search/ui/global_search_overlay.dart';
import '../../features/shell/data/shell_layout_controller.dart';
import '../../features/shell/widgets/collection_switcher.dart';
import '../../features/shell/widgets/desk_sidebar.dart';
import '../../features/shell/widgets/glass_bottom_bar.dart';
import '../../features/shell/widgets/glass_drawer.dart';
import '../../features/shell/widgets/glass_top_bar.dart';
import '../../features/shell/widgets/keyboard_shortcuts_dialog.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../features/shell/widgets/quick_add_sheet.dart';
import '../../l10n/app_localizations.dart';
import '../network/connectivity_service.dart';
import '../offline/sync_engine_provider.dart';
import '../theme/breakpoints.dart';
import '../widgets/glass/glass.dart';
import 'app_router.dart';
import '../websocket/websocket_service.dart';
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
  return shellMenuButton(context);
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

/// Title for the shell's own top bar: none on Home (the design's Home bar
/// has only actions), otherwise the nearest menu/module label (e.g. "Money");
/// unknown routes show the collection switcher.
Widget? _shellTitle(String path, AppLocalizations l10n) {
  if (path == Routes.dashboard_) return null;
  RouteSpec? spec = _bestMatch(path);
  while (spec != null && !spec.showInDrawer && !spec.primary) {
    final parentId = spec.parent;
    spec = parentId == null
        ? null
        : routeManifest.where((r) => r.id == parentId).firstOrNull;
  }
  if (spec == null) return const CollectionSwitcherTitle();
  return Text(drawerLabel(spec.id, l10n));
}

/// True at a shell branch root or a module's own root route — the pages the
/// bottom bar, drawer and sidebar open.
bool isTabRoot(String path) =>
    isBranchRoot(path) || HoomiModule.values.any((m) => m.rootRoute == path);

/// Routes that never show the bottom bar (design: Scan, Notifications).
const _noBarRoutes = {Routes.scan_, Routes.notifications_};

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
  final _scaffoldKey = GlobalKey<ScaffoldState>();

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
    final ws = ref.read(webSocketServiceProvider);
    if (state == AppLifecycleState.hidden) ws.suspend();
    if (state == AppLifecycleState.resumed) {
      ws.resume();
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
    // The layout controller only sees module toggles while something
    // listens; listen (not watch) so layout edits don't rebuild the shell.
    ref.listen(shellLayoutControllerProvider, (_, _) {});

    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isDesktop =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);
    final variant = chromeVariantFor(currentRoute);
    // A module's own root (e.g. `/pantry/supplies`) is a bottom-bar tab even
    // when the manifest nests it under another branch root.
    final atBranchRoot = isTabRoot(currentRoute);
    final compact = breakpoint == LayoutBreakpoint.compact;

    // The shell draws a top bar only for screens that don't build their own
    // (manifest show_drawer / show_back_button); everything else owns its
    // chrome and uses [shellLeading] / [shellTopBar] to reach the drawer.
    final title = _shellTitle(currentRoute, l10n);
    final PreferredSizeWidget? topBar = switch (variant) {
      ChromeVariant.moduleBar => GlassTopBar(
        // Medium: the rail carries the menu button.
        leading: compact ? TopBarLeading.menu : TopBarLeading.none,
        title: title,
        // Desktop already carries the search pill, bell and Add.
        actions:
            currentRoute == Routes.dashboard_ &&
                breakpoint != LayoutBreakpoint.expanded
            ? const [ShellSearchButton(), NotificationBell(), ShellAddButton()]
            : null,
      ),
      ChromeVariant.backButton when atBranchRoot => GlassTopBar(
        leading: compact ? TopBarLeading.menu : TopBarLeading.none,
        title: title,
      ),
      ChromeVariant.backButton => GlassTopBar(
        leading: TopBarLeading.back,
        title: title,
        onLeading: () => shellBack(context, widget.navigationShell),
      ),
      ChromeVariant.none => null,
    };
    final content = Column(
      children: [
        const _WsReconnectionBanner(),
        Expanded(child: widget.navigationShell),
      ],
    );
    // Beside a sidebar the top bar heads the content column, not the window.
    Widget main() => Column(
      children: [
        ?topBar,
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: topBar != null,
            child: content,
          ),
        ),
      ],
    );

    // System back at a module root returns Home instead of closing the app;
    // an open drawer closes first (PopScope is asked before the drawer).
    return PopScope(
      canPop: !atBranchRoot || currentRoute == Routes.dashboard_,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        final scaffold = _scaffoldKey.currentState;
        if (scaffold?.isDrawerOpen ?? false) {
          scaffold!.closeDrawer();
        } else {
          context.go(Routes.dashboard_);
        }
      },
      child: _wrapWithShortcuts(context, isDesktop, switch (breakpoint) {
        // The drawer is attached on compact/medium so every screen can open
        // it; the edge swipe is limited to branch roots so it never fights
        // back-swipe.
        LayoutBreakpoint.compact => Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.transparent,
          appBar: topBar,
          drawer: GlassDrawer(currentRoute: currentRoute),
          drawerEnableOpenDragGesture: atBranchRoot,
          body: content,
          // The bar floats over the body so content shows through its
          // glass; the body's bottom padding grows by the bar's height, which
          // lists and FABs already respect.
          extendBody: true,
          bottomNavigationBar:
              atBranchRoot && !_noBarRoutes.contains(currentRoute)
              ? GlassBottomBar(currentRoute: currentRoute)
              : null,
        ),
        LayoutBreakpoint.medium => Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.transparent,
          drawer: GlassDrawer(currentRoute: currentRoute),
          drawerEnableOpenDragGesture: atBranchRoot,
          body: _withSidebar(
            DeskSidebar(
              currentRoute: currentRoute,
              collapsed: true,
              showActions: topBar == null,
            ),
            main(),
          ),
        ),
        LayoutBreakpoint.expanded => Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.transparent,
          body: _withSidebar(
            DeskSidebar(
              currentRoute: currentRoute,
              collapsed: ref.watch(sidebarCollapsedProvider),
              showActions: topBar == null,
              onToggleCollapsed: ref
                  .read(sidebarCollapsedProvider.notifier)
                  .toggle,
            ),
            main(),
          ),
        ),
      }),
    );
  }

  /// Side insets (notches) apply to the whole row, so RTL puts them on the
  /// right side; the sidebar alone also keeps clear of the status bar.
  static Widget _withSidebar(Widget sidebar, Widget main) => SafeArea(
    top: false,
    child: Row(
      children: [
        SafeArea(left: false, right: false, bottom: false, child: sidebar),
        Expanded(child: main),
      ],
    ),
  );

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
              showQuickAdd(context);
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

    return ValueListenableBuilder<WsConnectionState>(
      valueListenable: service.connectionState,
      builder: (context, state, _) {
        const margin = EdgeInsetsDirectional.fromSTEB(16, 8, 16, 4);
        final banner = switch (state) {
          WsConnectionState.reconnecting => _ShowAfter(
            // A quick reconnect (unlock, brief signal dip) is not news.
            delay: const Duration(seconds: 4),
            child: HBanner(
              icon: Icons.cloud_sync_rounded,
              title: l10n.wsReconnecting,
              margin: margin,
            ),
          ),
          WsConnectionState.disconnected when service.suspended =>
            const SizedBox.shrink(),
          WsConnectionState.disconnected => HBanner(
            tone: HTone.danger,
            icon: Icons.cloud_off_rounded,
            title: l10n.wsDisconnected,
            actionLabel: l10n.wsRetry,
            onAction: service.manualReconnect,
            margin: margin,
          ),
          WsConnectionState.connected ||
          WsConnectionState.connecting => const SizedBox.shrink(),
        };
        // AnimatedSize asserts with a zero duration; skip it under
        // reduce-motion.
        if (MediaQuery.disableAnimationsOf(context)) return banner;
        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          child: banner,
        );
      },
    );
  }
}

/// Renders [child] only once it has been mounted for [delay]. Leaving the
/// tree and coming back restarts the clock.
class _ShowAfter extends StatefulWidget {
  const _ShowAfter({required this.delay, required this.child});

  final Duration delay;
  final Widget child;

  @override
  State<_ShowAfter> createState() => _ShowAfterState();
}

class _ShowAfterState extends State<_ShowAfter> {
  Timer? _timer;
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.delay, () {
      if (mounted) setState(() => _shown = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _shown ? widget.child : const SizedBox.shrink();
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
