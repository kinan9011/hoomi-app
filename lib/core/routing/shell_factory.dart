import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'adaptive_shell.dart';
import 'generated/manifest.dart';
import 'screen_factories.dart';

const String _billingPath = '/billing';

/// Returns `null` (allow) when the spec is non-premium or the user has
/// premium access. Returns a billing redirect path otherwise.
typedef PremiumGate = bool Function();

String? _premiumRedirect(
  PremiumGate isPremiumLocked,
  GoRouterState s,
  RouteSpec spec,
) {
  if (!spec.premium) return null;
  if (isPremiumLocked()) return _billingPath;
  return null;
}

String _relativePath(String parentPath, String childPath) {
  if (childPath.startsWith('/') && childPath.startsWith('$parentPath/')) {
    final tail = childPath.substring(parentPath.length);
    return tail.startsWith('/') ? tail.substring(1) : tail;
  }
  return childPath;
}

List<RouteBase> _buildRoutes(
  PremiumGate isPremiumLocked,
  List<RouteSpec> manifest,
  String parentPath,
  String parentId,
) {
  final children = manifest.where((c) => c.parent == parentId).toList();
  return [
    for (final c in children)
      if (c.redirectTo != null)
        GoRoute(
          path: _relativePath(parentPath, c.path),
          redirect: (_, _) => c.redirectTo!,
        )
      else
        GoRoute(
          path: _relativePath(parentPath, c.path),
          redirect: (ctx, s) => _premiumRedirect(isPremiumLocked, s, c),
          builder: (ctx, s) {
            final factory = screenFactories[c.id];
            if (factory == null) {
              // ponytail: leaf entries with no factory delegate to parent.
              // Some sub-routes intentionally share a sibling screen and only
              // exist so the URL resolves somewhere navigable.
              return const SizedBox.shrink();
            }
            return factory(ctx, s);
          },
          routes: _buildRoutes(
            isPremiumLocked,
            manifest,
            '$parentPath/${_relativePath(parentPath, c.path)}',
            c.id,
          ),
        ),
  ];
}

StatefulShellRoute buildShell(
  PremiumGate isPremiumLocked,
  List<RouteSpec> manifest,
) {
  final primaryRoots = manifest.where((r) => r.primary).toList();
  final branches = <StatefulShellBranch>[
    for (final root in primaryRoots)
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: root.path,
            redirect: (ctx, s) => _premiumRedirect(isPremiumLocked, s, root),
            builder: (ctx, s) => root.screenFactory(ctx, s),
            routes: _buildRoutes(isPremiumLocked, manifest, root.path, root.id),
          ),
        ],
      ),
  ];

  return StatefulShellRoute.indexedStack(
    builder: (_, _, shell) => AdaptiveShell(navigationShell: shell),
    branches: branches,
  );
}
