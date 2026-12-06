import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/routing/module_drawer.dart'
    show drawerEntries, drawerIcon, drawerLabel;
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';

/// A module sub-page shown under the drawer/sidebar expand chevron.
class ModuleNavChild {
  const ModuleNavChild({
    required this.route,
    required this.label,
    required this.icon,
    this.premium = false,
  });

  final String route;
  final String Function(AppLocalizations) label;
  final IconData icon;
  final bool premium;
}

/// A module row: tap opens [route], the chevron reveals [children].
class ModuleNavNode {
  const ModuleNavNode({
    required this.module,
    required this.route,
    this.children = const [],
  });

  final HoomiModule module;
  final String route;
  final List<ModuleNavChild> children;
}

/// One node per module in [usable] (and, when [permissions] is non-null,
/// whose [HoomiModule.requiredPermission] is in it), in [HoomiModule] order.
/// Children are the manifest `show_in_drawer` routes under the module's root
/// route, in manifest order (D3). A drawer root that is no listed module's
/// own root (`/pantry`, the Pantry screen, when food is off) becomes an
/// "Overview" child of the first module beneath it, so it stays reachable.
/// The scanner has no row.
List<ModuleNavNode> moduleNavTree({
  required Set<String> usable,
  required Set<String>? permissions,
}) {
  final entries = drawerEntries();
  final byId = {for (final e in entries) e.id: e};
  final byPath = {for (final r in routeManifest) r.path: r};
  final moduleRoots = {for (final m in HoomiModule.values) m.rootRoute};
  // Roots with their own row; another root (food's `/pantry` with food off)
  // is offered as an Overview instead.
  final listedRoots = {
    for (final m in HoomiModule.values)
      if (usable.contains(m.id)) m.rootRoute,
  };
  final claimed = <String>{};

  ModuleNavChild child(RouteSpec spec, {bool overview = false}) =>
      ModuleNavChild(
        route: spec.path,
        label: overview
            ? (l) => l.shellNavOverview
            : (l) => drawerLabel(spec.id, l),
        icon: overview ? Icons.space_dashboard_outlined : drawerIcon(spec.id),
        premium: spec.premium,
      );

  return [
    for (final m in HoomiModule.values)
      if (m.group != null &&
          usable.contains(m.id) &&
          (permissions == null ||
              m.requiredPermission == null ||
              permissions.contains(m.requiredPermission)))
        ModuleNavNode(
          module: m,
          route: m.rootRoute,
          children: () {
            final spec = byPath[m.rootRoute];
            if (spec == null || !byId.containsKey(spec.id)) {
              return const <ModuleNavChild>[];
            }
            var root = spec;
            for (var p = byId[root.parent]; p != null; p = byId[p.parent]) {
              root = p;
            }
            return [
              if (root.id != spec.id &&
                  !listedRoots.contains(root.path) &&
                  claimed.add(root.id))
                child(root, overview: true),
              for (final e in entries)
                if (e.parent == spec.id && !moduleRoots.contains(e.path))
                  child(e),
            ];
          }(),
        ),
  ];
}

/// Modules the shell navigation offers: enabled, allowed for the user's role
/// in this collection, and covered by the tier.
final shellModulesProvider = Provider<Set<String>>(
  (ref) => ref
      .watch(permittedModulesProvider)
      .intersection(ref.watch(usableModulesProvider)),
);

/// [moduleNavTree] for [shellModulesProvider] (permissions already applied).
final moduleNavTreeProvider = Provider<List<ModuleNavNode>>(
  (ref) =>
      moduleNavTree(usable: ref.watch(shellModulesProvider), permissions: null),
);
