import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/routing/adaptive_shell.dart' show openModuleRoute;
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/ui/global_search_overlay.dart';
import '../data/module_nav_tree.dart';
import '../data/shell_layout_controller.dart';
import 'all_apps_sheet.dart';
import 'household_header.dart';
import 'nav_rows.dart';
import 'sidebar_editor_sheet.dart';

/// Phone drawer (`Drawer`, `hoomi-core.jsx:415-453`): 318 wide glass panel
/// with the household header, a search pill, Home / Items / Rooms, "Your
/// apps" (pins first, then the rest in the user's order, hidden ones left
/// out) and the footer rows. Slides from the right in RTL.
class GlassDrawer extends ConsumerWidget {
  const GlassDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  static const _fixed = [Routes.dashboard_, Routes.items_, Routes.locations_];
  static const _footer = [
    Routes.settingsModules_,
    Routes.appearance_,
    Routes.more_,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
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

    void go(String route) {
      Navigator.of(context).pop();
      openModuleRoute(context, route);
    }

    NavRow fixed(String route, IconData on, IconData off, String label) =>
        NavRow(
          leading: Icon(selected == route ? on : off),
          label: label,
          selected: selected == route,
          onTap: () => go(route),
        );

    final end = Radius.circular(g.radius + 6);
    final shape = BorderRadiusDirectional.horizontal(end: end);
    return Drawer(
      width: 318,
      backgroundColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: shape),
      child: GlassSurface(
        decoration: g.sheet.copyWith(
          borderRadius: shape.resolve(Directionality.of(context)),
        ),
        blur: g.sheetBlur,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            14,
            mq.padding.top + 14,
            14,
            mq.padding.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HouseholdHeader(),
              const SizedBox(height: 10),
              _SearchField(
                onTap: () {
                  Navigator.of(context).pop();
                  GlobalSearchOverlay.show(context);
                },
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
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
                    NavSectionLabel(l10n.shellYourApps),
                    for (final id in [...sections.pins, ...sections.rest])
                      if (childByPath[id] case final c?)
                        PromotedNavRow(
                          key: ValueKey('drawer.$id'),
                          child: c,
                          selectedPath: selected,
                          onNavigate: go,
                        )
                      else if (byId[id] case final node?)
                        ModuleNavRow(
                          key: ValueKey('drawer.${node.module.id}'),
                          node: ModuleNavNode(
                            module: node.module,
                            route: node.route,
                            children: visibleChildren(node, layout),
                          ),
                          selectedPath: selected,
                          onNavigate: go,
                        ),
                    const NavDivider(),
                    NavRow(
                      leading: const Icon(Icons.grid_view_rounded),
                      label: l10n.shellAllApps,
                      onTap: () {
                        final nav = Navigator.of(context);
                        nav.pop();
                        showAllApps(nav.context);
                      },
                    ),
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
                      leading: const Icon(Icons.edit_outlined),
                      label: l10n.shellEditMenu,
                      onTap: () {
                        final nav = Navigator.of(context);
                        nav.pop();
                        showSidebarEditor(nav.context);
                      },
                    ),
                    fixed(
                      Routes.more_,
                      Icons.settings_rounded,
                      Icons.settings_outlined,
                      l10n.settingsTitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Search anything" pill (`hoomi-core.jsx:431`).
class _SearchField extends StatelessWidget {
  const _SearchField({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final label = AppLocalizations.of(context)!.shellSearchAnything;
    final pill = BorderRadius.circular(999);
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        borderRadius: pill,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: g.field,
            borderRadius: pill,
            border: Border.all(color: g.hair),
          ),
          child: Row(
            children: [
              Icon(Icons.search_rounded, color: g.inkMuted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 15, color: g.inkMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
