import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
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
import 'module_drawer.dart';
import 'navigation_destinations.dart';

class AdaptiveShell extends ConsumerStatefulWidget {
  const AdaptiveShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AdaptiveShell> createState() => _AdaptiveShellState();
}

/// Routes whose inner screen provides its own AppBar/SliverAppBar.
/// AdaptiveShell hides its AppBar on these to avoid double chrome.
const _selfHeaderedRoots = <String>{
  '/items',
  '/locations',
  '/settings',
  '/profile',
  '/more',
  '/pantry',
  '/shopping',
  '/recipes',
  '/3d-printing',
  '/utilities',
  '/templates',
  '/notifications',
  '/calendar',
  '/maintenance',
  '/reports',
  '/appearance',
  '/subscription-tracker',
  '/subscriptions',
  '/expenses',
};

bool _hasOwnHeader(String path) =>
    _selfHeaderedRoots.any((r) => path == r || path.startsWith('$r/'));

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
    final isOnPrimaryDestination = primaryDestinations.any(
      (d) => d.route == currentRoute,
    );
    final hasOwnHeader = _hasOwnHeader(currentRoute);

    return _wrapWithShortcuts(
      context,
      isDesktop,
      switch (breakpoint) {
        LayoutBreakpoint.compact => Scaffold(
          appBar: hasOwnHeader
              ? null
              : AppBar(
                  leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
                  title: const CollectionSwitcherTitle(),
                  actions: [
                    _SearchButton(isDesktop: isDesktop),
                    const NotificationBell(),
                  ],
                ),
          drawer: hasOwnHeader
              ? null
              : ModuleDrawer(
                  selectedRoute: currentRoute,
                  onNavigate: (route) => _navigateFromDrawer(context, route),
                ),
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
          appBar: hasOwnHeader
              ? null
              : AppBar(
                  leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
                  title: const CollectionSwitcherTitle(),
                  actions: [
                    _SearchButton(isDesktop: isDesktop),
                    const NotificationBell(),
                  ],
                ),
          drawer: hasOwnHeader
              ? null
              : ModuleDrawer(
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

    // Dynamically split tabs to prevent RangeErrors if primaryDestinations changes
    final half = primaryDestinations.length ~/ 2;
    final leftTabs = <Widget>[];
    final rightTabs = <Widget>[];

    for (int i = 0; i < primaryDestinations.length; i++) {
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
                  onTap: () => context.push(AppRoutes.scan),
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
    final dest = primaryDestinations[index];
    final isSelected = selectedIndex == index;
    final color = isSelected ? hoomiColors.accent : colorScheme.onSurfaceVariant;

    return Expanded(
      child: Semantics(
        selected: isSelected,
        label: dest.labelBuilder(l10n),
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
                  dest.labelBuilder(l10n),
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