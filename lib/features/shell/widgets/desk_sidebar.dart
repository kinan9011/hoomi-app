import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';

import '../../../core/routing/adaptive_shell.dart' show openModuleRoute;
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../data/module_nav_tree.dart';
import '../data/shell_layout_controller.dart';
import '../../search/ui/global_search_overlay.dart';
import 'household_header.dart';
import 'notification_bell.dart';
import 'nav_rows.dart';
import 'sidebar_editor_sheet.dart';

/// Desktop sidebar (`DeskSidebar`, `hoomi-app.jsx:10-48`): 264 wide glass
/// panel at a 12 px inset (content starts at 288). Home, Items, Rooms, Scan a
/// code; "Favourites" = the user's pins; "All apps" = the rest; footer Add or
/// remove apps / Look & feel / Edit menu / Settings.
///
/// [collapsed] is the 76 px medium-width rail (D7): icons with tooltips and
/// a menu button that opens the full drawer, where module sub-pages live.
/// Wide windows fold to the same rail by choice ([onToggleCollapsed]).
class DeskSidebar extends ConsumerWidget {
  const DeskSidebar({
    super.key,
    required this.currentRoute,
    this.collapsed = false,
    this.showActions = false,
    this.onToggleCollapsed,
  });

  final String currentRoute;
  final bool collapsed;

  /// Shows a row that folds the sidebar to the icon rail or unfolds it.
  final VoidCallback? onToggleCollapsed;

  /// Search and the bell, for screens whose own app bar has neither (the
  /// shell draws no top bar for them). Goes away as Waves 6–11 move screens
  /// to `shellTopBar`.
  final bool showActions;

  static const _fixed = [
    Routes.dashboard_,
    Routes.items_,
    Routes.locations_,
    Routes.scan_,
  ];
  static const _footer = [
    Routes.settingsModules_,
    Routes.appearance_,
    Routes.more_,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final tree = ref.watch(moduleNavTreeProvider);
    final byId = {for (final n in tree) n.module.id: n};
    final layout = ref.watch(shellLayoutControllerProvider);
    final childByPath = {
      for (final n in tree)
        for (final c in n.children) c.route: c,
    };
    final sections = sidebarSections(
      layout,
      ref.watch(shellModulesProvider),
      tree: tree,
    );
    final selected = navSelectedPath(
      currentRoute,
      navPaths(tree, [..._fixed, ..._footer]),
    );
    final density = collapsed ? NavDensity.rail : NavDensity.sidebar;

    void go(String route) => openModuleRoute(context, route);

    Widget fixed(String route, IconData on, IconData off, String label) =>
        NavRow(
          density: density,
          leading: Icon(selected == route ? on : off),
          label: label,
          selected: selected == route,
          onTap: () => go(route),
        );

    Widget module(String id) {
      if (childByPath[id] case final c?) {
        return PromotedNavRow(
          key: ValueKey('sidebar.$id'),
          child: c,
          selectedPath: selected,
          onNavigate: go,
          density: density,
        );
      }
      final node = byId[id];
      if (node == null) return const SizedBox.shrink();
      return ModuleNavRow(
        key: ValueKey('sidebar.$id'),
        node: ModuleNavNode(
          module: node.module,
          route: node.route,
          children: visibleChildren(node, layout),
        ),
        selectedPath: selected,
        onNavigate: go,
        density: density,
      );
    }

    Widget label(String text) =>
        collapsed ? const NavDivider() : NavSectionLabel(text, top: 18);

    final rows = <Widget>[
      if (onToggleCollapsed != null)
        NavRow(
          density: density,
          leading: Icon(
            collapsed ? Icons.menu_rounded : Icons.menu_open_rounded,
          ),
          label: collapsed ? l10n.shellExpandMenu : l10n.shellCollapseMenu,
          onTap: onToggleCollapsed!,
        )
      else if (collapsed && Scaffold.maybeOf(context)?.hasDrawer == true)
        NavRow(
          density: density,
          leading: const Icon(Icons.menu_rounded),
          label: l10n.shellOpenMenu,
          onTap: () => Scaffold.of(context).openDrawer(),
        ),
      if (showActions) ...[
        NavRow(
          density: density,
          leading: const Icon(Icons.search_rounded),
          label: l10n.globalSearchTooltip,
          onTap: () => GlobalSearchOverlay.show(context),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: collapsed
              ? const Center(child: NotificationBell())
              : const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: NotificationBell(),
                ),
        ),
      ],
      fixed(
        Routes.dashboard_,
        Icons.home_rounded,
        Icons.home_outlined,
        l10n.home,
      ),
      fixed(
        Routes.items_,
        Icons.inventory_2_rounded,
        Icons.inventory_2_outlined,
        l10n.moduleShortItems,
      ),
      fixed(
        Routes.locations_,
        Icons.meeting_room_rounded,
        Icons.meeting_room_outlined,
        l10n.moduleShortRooms,
      ),
      NavRow(
        density: density,
        leading: const Icon(Icons.qr_code_scanner_rounded),
        label: l10n.shellScanCode,
        selected: selected == Routes.scan_,
        onTap: () => context.push(Routes.scan_),
      ),
      if (sections.pins.isNotEmpty) ...[
        label(l10n.shellFavourites),
        for (final id in sections.pins) module(id),
      ],
      label(l10n.shellAllApps),
      for (final id in sections.rest) module(id),
    ];
    final footer = <Widget>[
      fixed(
        Routes.settingsModules_,
        Icons.apps_rounded,
        Icons.apps_rounded,
        l10n.shellAddRemoveApps,
      ),
      fixed(
        Routes.appearance_,
        Icons.palette_rounded,
        Icons.palette_outlined,
        l10n.shellLookAndFeel,
      ),
      NavRow(
        density: density,
        leading: const Icon(Icons.edit_outlined),
        label: l10n.shellEditMenu,
        onTap: () => showSidebarEditor(context),
      ),
      fixed(
        Routes.more_,
        Icons.settings_rounded,
        Icons.settings_outlined,
        l10n.settingsTitle,
      ),
    ];

    final inset = collapsed ? 8.0 : 12.0;
    final width = collapsed ? 76 - inset * 2 : 264.0;
    return Padding(
      padding: EdgeInsets.all(inset),
      child: GlassSurface(
        decoration: g.bar.copyWith(
          borderRadius: BorderRadius.circular(g.radius + 4),
        ),
        blur: g.barBlur,
        child: SizedBox(
          width: width,
          child: Padding(
            padding: collapsed
                ? const EdgeInsets.fromLTRB(4, 12, 4, 8)
                : const EdgeInsets.fromLTRB(12, 18, 12, 12),
            // Short windows (landscape phones at medium width, ~300 px)
            // scroll everything instead of pinning the footer.
            child: LayoutBuilder(
              builder: (context, c) {
                final header = HouseholdHeader(
                  compact: true,
                  iconOnly: collapsed,
                );
                final pinFooter = c.maxHeight >= 520;
                final divider = Container(
                  height: 1,
                  margin: const EdgeInsets.only(top: 8, bottom: 8),
                  color: g.hair,
                );
                if (!pinFooter) {
                  return ListView(
                    padding: EdgeInsets.zero,
                    children: [header, ...rows, divider, ...footer],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    header,
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView(padding: EdgeInsets.zero, children: rows),
                    ),
                    divider,
                    ...footer,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Whether the wide-window sidebar is folded to the icon rail. Device-local
/// (SharedPreferences), like the appearance settings.
final sidebarCollapsedProvider =
    NotifierProvider<SidebarCollapsedNotifier, bool>(
      SidebarCollapsedNotifier.new,
    );

class SidebarCollapsedNotifier extends Notifier<bool> {
  /// Null where main.dart's override is missing (widget tests).
  SharedPreferences? get _prefs {
    try {
      return ref.read(sharedPreferencesProvider);
    } catch (_) {
      return null;
    }
  }

  @override
  bool build() => _prefs?.getBool(Env.keySidebarCollapsed) ?? false;

  void toggle() {
    state = !state;
    _prefs?.setBool(Env.keySidebarCollapsed, state);
  }
}
