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
import '../../features/shell/widgets/keyboard_shortcuts_dialog.dart';
import '../../features/shell/widgets/notification_bell.dart';
import '../../features/shell/widgets/quick_create_fab.dart';
import '../../l10n/app_localizations.dart';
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

bool isFullscreen(String path) {
  return _bestMatch(path)?.fullscreen ?? false;
}

/// Returns the chrome configuration for [path] from the manifest.
/// Falls back to "drawer + no back button" for unknown routes.
({bool showDrawer, bool showBackButton}) routeChrome(String path) {
  final spec = _bestMatch(path);
  if (spec == null) return (showDrawer: true, showBackButton: false);
  return (showDrawer: spec.showDrawer, showBackButton: spec.showBackButton);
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

    final breakpoint = context.breakpoint;
    final l10n = AppLocalizations.of(context)!;
    final hoomiColors = Theme.of(context).extension<HoomiColors>()!;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isDesktop = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);
    final isOnPrimaryDestination = bottomNavDestinations.any(
      (d) => d.route == currentRoute,
    );
    final chrome = routeChrome(currentRoute);
    final showDrawer = chrome.showDrawer;
    final showBackButton = chrome.showBackButton;
    final showAppBar = showDrawer || showBackButton;

    return _wrapWithShortcuts(
      context,
      isDesktop,
      switch (breakpoint) {
        LayoutBreakpoint.compact => Scaffold(
          appBar: showAppBar
              ? AppBar(
                  leading: showBackButton
                      ? IconButton(
                          icon: const Icon(Icons.arrow_back),
                          tooltip: MaterialLocalizations.of(context)
                              .backButtonTooltip,
                          onPressed: () => _popOrGoParent(context, currentRoute),
                        )
                      : (showDrawer
                          ? _DrawerButton(tooltip: l10n.openModuleDrawer)
                          : null),
                  title: const CollectionSwitcherTitle(),
                  automaticallyImplyLeading: showBackButton,
                  actions: [
                    _SearchButton(isDesktop: isDesktop),
                    const NotificationBell(),
                  ],
                )
              : null,
          drawer: showDrawer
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
              ? _NotchedBottomBar(
                  selectedIndex: widget.navigationShell.currentIndex,
                  onBranchSelected: _goToBranch,
                  hoomiColors: hoomiColors,
                  l10n: l10n,
                )
              : null,
        ),
        LayoutBreakpoint.medium => Scaffold(
          appBar: showAppBar
              ? AppBar(
                  leading: showBackButton
                      ? IconButton(
                          icon: const Icon(Icons.arrow_back),
                          tooltip: MaterialLocalizations.of(context)
                              .backButtonTooltip,
                          onPressed: () => _popOrGoParent(context, currentRoute),
                        )
                      : (showDrawer
                          ? _DrawerButton(tooltip: l10n.openModuleDrawer)
                          : null),
                  title: const CollectionSwitcherTitle(),
                  automaticallyImplyLeading: showBackButton,
                  actions: [
                    _SearchButton(isDesktop: isDesktop),
                    const NotificationBell(),
                  ],
                )
              : null,
          drawer: showDrawer
              ? ModuleDrawer(
                  selectedRoute: currentRoute,
                  onNavigate: (route) => _navigateFromDrawer(context, route),
                )
              : null,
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
    context.go(route);
  }

  /// Pop the current route; if no parent in the stack, navigate to the
  /// declared parent route in the manifest. Prevents duplicate side-effects
  /// by relying on GoRouter's natural pop semantics.
  void _popOrGoParent(BuildContext context, String currentRoute) {
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
      return;
    }
    // No stack to pop: walk the manifest to find a parent route.
    final matched = _bestMatch(currentRoute);
    if (matched != null && matched.parent != null) {
      final parent = routeManifest.firstWhere(
        (s) => s.id == matched.parent,
        orElse: () => matched,
      );
      context.go(parent.path);
      return;
    }
    // Last resort: dashboard.
    context.go(Routes.dashboard_);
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

class _NotchedBottomBar extends StatelessWidget {
  const _NotchedBottomBar({
    required this.selectedIndex,
    required this.onBranchSelected,
    required this.hoomiColors,
    required this.l10n,
  });

  final int selectedIndex;
  final ValueChanged<int> onBranchSelected;
  final HoomiColors hoomiColors;
  final AppLocalizations l10n;

  static const double _barHeight = 68.0;
  static const double _buttonSize = 50.0;
  static const double _archWidth = 80.0;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final colorScheme = Theme.of(context).colorScheme;

    // Dynamically split tabs to prevent RangeErrors if bottomNavDestinations changes
    final half = bottomNavDestinations.length ~/ 2;
    final leftTabs = <Widget>[];
    final rightTabs = <Widget>[];

    for (int i = 0; i < bottomNavDestinations.length; i++) {
      final tabWidget = _buildTab(context, i, colorScheme);
      if (i < half) {
        leftTabs.add(tabWidget);
      } else {
        rightTabs.add(tabWidget);
      }
    }

    return SizedBox(
      height: _barHeight + bottomPadding,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _NotchedBarPainter(
                barColor: hoomiColors.bgRaised,
                borderColor: hoomiColors.hairlineSoft,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: bottomPadding,
            child: Material(
              type: MaterialType.transparency,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...leftTabs,
                  _buildArchSpacer(context),
                  ...rightTabs,
                ],
              ),
            ),
          ),
          Positioned(
            top: -2,
            left: 0,
            right: 0,
            child: Center(
              child: Semantics(
                button: true,
                label: 'Scan QR Code', // You can localize this string if needed
                child: GestureDetector(
                  onTap: () => context.push(Routes.scan_),
                  child: Container(
                    width: _buttonSize,
                    height: _buttonSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [hoomiColors.accent, hoomiColors.accentDeep],
                      ),
                      border: Border.all(color: hoomiColors.bg, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: hoomiColors.accent.withValues(alpha: 0.5),
                          blurRadius: 18,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.qr_code_scanner_outlined,
                      color: hoomiColors.accentInk,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index, ColorScheme colorScheme) {
    final dest = bottomNavDestinations[index];
    final isSelected = selectedIndex == index;
    final color = isSelected ? hoomiColors.accent : colorScheme.onSurfaceVariant;

    return Expanded(
      child: Semantics(
        selected: isSelected,
        label: dest.label(l10n),
        child: InkWell(
          onTap: () => onBranchSelected(index),
          // Keeps ink splash strictly inside the bounds of the tab
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Icon(dest.icon, color: color, size: 24),
              ),
              const SizedBox(height: 2),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: Theme.of(context).textTheme.labelSmall!.copyWith(color: color),
                child: Text(
                  dest.label(l10n),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArchSpacer(BuildContext context) {
    return SizedBox(
      width: _archWidth,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Scan', // You can localize this string if needed
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: hoomiColors.accent,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _NotchedBarPainter extends CustomPainter {
  _NotchedBarPainter({
    required this.barColor,
    required this.borderColor,
  })  : _fillPaint = Paint()..color = barColor,
        _borderPaint = Paint()
          ..color = borderColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.5;

  final Color barColor;
  final Color borderColor;

  // Cache Paint objects to avoid garbage collection overhead in the paint cycle
  final Paint _fillPaint;
  final Paint _borderPaint;

  static const double _archHalfWidth = 40.0;
  static const double _archDepth = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const hw = _archHalfWidth;
    const depth = _archDepth;

    final fillPath = Path()
      ..moveTo(0, 0)
      ..lineTo(cx - hw, 0)
      ..cubicTo(cx - hw + 16, 0, cx - 4, depth, cx, depth)
      ..cubicTo(cx + 4, depth, cx + hw - 16, 0, cx + hw, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, _fillPaint);

    final borderPath = Path()
      ..moveTo(0, 0)
      ..lineTo(cx - hw, 0)
      ..cubicTo(cx - hw + 16, 0, cx - 4, depth, cx, depth)
      ..cubicTo(cx + 4, depth, cx + hw - 16, 0, cx + hw, 0)
      ..lineTo(size.width, 0);

    canvas.drawPath(borderPath, _borderPaint);
  }

  @override
  bool shouldRepaint(_NotchedBarPainter old) =>
      old.barColor != barColor || old.borderColor != borderColor;
}