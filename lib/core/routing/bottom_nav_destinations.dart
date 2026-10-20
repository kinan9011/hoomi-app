import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'generated/manifest.dart';

/// UI metadata for the 4 bottom-nav tabs. Order MUST match the
/// StatefulShellBranch indices produced by [buildShell] — the shell
/// factory assigns primary routes to branches in manifest order, and
/// the bottom-nav's `selectedIndex` indexes directly into that array.
class BottomNavDestination {
  const BottomNavDestination({
    required this.route,
    required this.icon,
    required this.label,
  });

  final String route;
  final IconData icon;
  final String Function(AppLocalizations l10n) label;
}

const _bottomNavIds = <String>{'dashboard', 'items', 'locations', 'more'};

final List<BottomNavDestination> bottomNavDestinations = routeManifest
    .where((r) => r.primary && _bottomNavIds.contains(r.id))
    .map(
      (r) => BottomNavDestination(
        route: r.path,
        icon: _iconFor(r.id),
        label: _labelFor(r.id),
      ),
    )
    .toList(growable: false);

IconData _iconFor(String id) {
  switch (id) {
    case 'dashboard':
      return Icons.home_outlined;
    case 'items':
      return Icons.inventory_2_outlined;
    case 'locations':
      return Icons.account_tree_outlined;
    case 'more':
      return Icons.more_horiz_outlined;
    default:
      return Icons.circle_outlined;
  }
}

String Function(AppLocalizations) _labelFor(String id) {
  switch (id) {
    case 'dashboard':
      return (l) => l.home;
    case 'items':
      return (l) => l.moduleShortItems;
    case 'locations':
      return (l) => l.moduleShortRooms;
    case 'more':
      return (l) => l.more;
    default:
      return (l) => id;
  }
}
