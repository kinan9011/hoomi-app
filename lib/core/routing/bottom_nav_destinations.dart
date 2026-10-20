import 'package:flutter/material.dart';

import '../../features/_shared/module_definitions.dart';
import '../../l10n/app_localizations.dart';
import 'generated/manifest.dart';

/// One bottom-bar tab (D2). Tabs navigate by [route] (`context.go`), not by
/// branch index, so the user's shortcuts can be any module root.
class BottomNavDestination {
  const BottomNavDestination({
    required this.route,
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final String route;
  final IconData icon;
  final IconData activeIcon;
  final String Function(AppLocalizations l10n) label;
}

/// Home, then the user's [visibleSlots] (module ids, already filtered to the
/// usable ones), then More (`hoomi-core.jsx:354`). Unknown ids are skipped.
List<BottomNavDestination> bottomNavFor(List<String> visibleSlots) => [
  BottomNavDestination(
    route: Routes.dashboard_,
    icon: Icons.home_outlined,
    activeIcon: Icons.home_rounded,
    label: (l) => l.home,
  ),
  for (final id in visibleSlots)
    if (HoomiModule.fromId(id) case final m?)
      BottomNavDestination(
        route: m.rootRoute,
        icon: m.icon,
        activeIcon: m.glyph,
        label: m.shortLabel,
      ),
  BottomNavDestination(
    route: Routes.more_,
    icon: Icons.more_horiz_rounded,
    activeIcon: Icons.more_horiz_rounded,
    label: (l) => l.more,
  ),
];

/// The destination owning [currentRoute]: the longest route that is
/// [currentRoute] or one of its ancestors (`/pantry/food/42` → Pantry).
BottomNavDestination? activeDestination(
  List<BottomNavDestination> destinations,
  String currentRoute,
) {
  BottomNavDestination? best;
  for (final d in destinations) {
    final under =
        currentRoute == d.route || currentRoute.startsWith('${d.route}/');
    if (under && (best == null || d.route.length > best.route.length)) {
      best = d;
    }
  }
  return best;
}
