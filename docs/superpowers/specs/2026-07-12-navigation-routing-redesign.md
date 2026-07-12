# Navigation & Routing Redesign — Design

**Date:** 2026-07-12
**Status:** Approved (brainstorming complete, awaiting user spec review)
**Scope:** Navigation/routing layer only. API call fixes explicitly out of scope.

## Problem

Three sources of truth for navigation have drifted apart:

- `lib/core/routing/app_router.dart` — 1746 lines, hand-written `GoRoute` tree.
- `lib/core/routing/navigation_destinations.dart` — 459 lines, drawer destinations + labels.
- `lib/core/routing/adaptive_shell.dart:35-55` — hardcoded `_selfHeaderedRoots` list, 21 entries.

Symptoms the user reports:

- Many routes exist as files but the router registers them under the wrong `StatefulShellBranch`, so deep links do not restore the correct bottom-nav tab on back.
- AppBar back button missing on routes registered as siblings instead of children.
- Side menu (`ModuleDrawer`) hidden on routes that should show it (and shown on routes that should not).
- API failures (separate problem, deferred).

## Goals (success bar)

1. Every drawer item lands on a real screen (no placeholder fallback for non-premium modules).
2. Every deep route (`:id`, `:id/edit`, `:id/batches`) has correct back stack — pop lands on the right parent.
3. Drawer + AppBar + bottom-nav hidden on fullscreen routes (`/scan`, `/food-barcode-scan`, `/shared/:token`, `/admin/*`).
4. `flutter analyze` clean. `dart run build_runner build` clean. No behavior regressions in `integration_test/`.
5. Each module gets its own `StatefulShellBranch` (not dumped in dashboard branch).

## Out of scope (next project)

- API call fixes (404s, schema mismatches).
- UI redesign inside screens.
- go_router major-version upgrade.
- Removing or merging premium-only placeholders.

## Approach

Option A (chosen): generated route manifest via build_runner. Single source of truth in `routes.yaml`. Generator emits typed `RouteRef` + `String` builder helpers. App becomes data-driven — adding a route is a YAML edit + `dart run build_runner build`, not a 50-line tree edit.

## Architecture

```
routes.yaml                    ← single source of truth
        │
        ▼  dart run build_runner build
        │
generated/manifest.dart        ← RouteSpec + RouteRef<T> for every entry
        │
        ▼
app_router.dart (new, small)   ← consumes manifest, builds GoRouter
        │
        ▼
shell / drawer / bottom-nav     ← read ONLY from manifest
```

`lib/core/routing/navigation_destinations.dart` is deleted in Phase 8.

## Manifest schema (`lib/core/routing/routes.yaml`)

```yaml
version: 1
modules:
  - id: pantry
    primary: false
    premium: true
    drawer: { order: 40, icon: kitchen_outlined, label: pantryModule }

routes:
  - id: pantryRoot
    path: /pantry
    module: pantry
    screen: FoodDashboardScreen
    primary: true                # own StatefulShellBranch
    premium: true
  - id: pantryFoodDetail
    path: /pantry/food/:id
    module: pantry
    parent: pantryRoot
    screen: FoodItemDetailScreen
    params: { id: uuid }
  - id: pantryFoodBatches
    path: /pantry/food/:id/batches
    module: pantry
    parent: pantryFoodDetail
    screen: FoodBatchesScreen
    params: { id: uuid }
  - id: scan                     # standalone, root-level, no shell
    path: /scan
    module: standalone
    screen: ScannerScreen
    fullscreen: true
```

`fullscreen: true` is the new replacement for the hand-maintained `_selfHeaderedRoots` list — the manifest carries the annotation, the shell reads it.

## Generated output (`lib/core/routing/generated/manifest.dart`)

```dart
// GENERATED — do not edit by hand.
typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

class RouteSpec {
  const RouteSpec({
    required this.id,
    required this.path,
    required this.module,
    required this.screenFactory,
    required this.fullscreen,
    required this.showInDrawer,
    required this.primary,
    this.parent,
    this.params = const [],
    this.redirectTo,
  });
  final String id, path, module;
  final ScreenFactory screenFactory;
  final bool fullscreen, showInDrawer, primary;
  final String? parent;
  final List<String> params;
  final String? redirectTo;
}

class Routes {
  // type-safe refs (IDE autocomplete)
  static const pantryFoodDetail = RouteRef('/pantry/food/:id', ['id']);
  // runtime builders (used by context.go)
  static String pantryFoodDetail_(String id) => '/pantry/food/$id';
  // ... ~130 entries
}

const routeManifest = <RouteSpec>[
  RouteSpec(id: 'pantryRoot', ...),
  // ...
];

const _factories = <String, ScreenFactory>{
  'pantryRoot': (c, s) => const FoodDashboardScreen(),
  'pantryFoodDetail': (c, s) =>
      FoodItemDetailScreen(itemId: s.pathParameters['id']!),
  // ...
};

class _UnassertedRouteError extends StateError {
  _UnassertedRouteError(String id) : super('Route $id missing factory');
}
```

`ScreenFactory` stores parameter parsers in one map. No more repeated `s.pathParameters['id']!` sprinkled across the tree.

## Shell restructure (`lib/core/routing/shell_factory.dart`, new ~60 lines)

```dart
StatefulShellRoute buildShell(List<RouteSpec> manifest) {
  final primaryRoots = manifest.where((r) => r.primary).toList();
  final branches = primaryRoots.map((root) {
    final children = manifest.where((c) => c.parent == root.id).toList();
    return StatefulShellBranch(routes: [
      GoRoute(
        path: root.path,
        builder: (c, s) => root.screenFactory(c, s),
        routes: children.map(_buildSubRoute).toList(),
      ),
    ]);
  }).toList();

  return StatefulShellRoute.indexedStack(
    builder: (c, s, shell) => AdaptiveShell(shell),
    branches: branches,
  );
}
```

Modules that become their own branch (the redesign win):

- `/dashboard` (primary)
- `/items` (primary)
- `/locations` (primary)
- `/more` (primary — current `StatefulShellBranch` index 3)
- `/pantry` (promoted out of dashboard branch)
- `/shopping`
- `/recipes`
- `/3d-printing`
- `/utilities`
- `/subscription-tracker`
- `/settings`

Standalone routes (root-level, outside shell):

- `/scan`
- `/food-barcode-scan`
- `/shared/:token`
- `/admin/*` (already root-level via `ShellRoute` + `AdminShell`, behavior preserved)
- `/billing` (push-only modal, no tab state)
- `/appearance`
- `/onboarding`, `/login`, `/register`, `/verify-2fa`, `/forgot-password`, `/blocked`, `/loading` (auth flow, no shell)

## Back stack semantics

Encoded by `parent:` chain:

| Pattern | Example | Back pop lands on |
|---|---|---|
| Standalone | `/scan`, `/admin/users` | exit screen (no appbar) |
| Module root | `/pantry` | last primary branch (dashboard/items/locations/more) |
| Module child | `/pantry/food/abc` | `/pantry` |
| Sub-child | `/pantry/food/abc/batches` | `/pantry/food/abc` |
| Sub-child of detail | `/items/abc/edit` | `/items/abc` |

Today `/recipes/new` is registered as a sibling of `/recipes` — schema forces `parent:` declaration, the codemod cannot emit routes without it. This single rule fixes the "tap +, back goes nowhere" class of bug across every module.

## Drawer + bottom-nav

- `ModuleDrawer` reads `manifest.where((r) => r.showInDrawer)`. Module children derive from `parent` chain.
- Bottom-nav bar reads `manifest.where((r) => r.primary)`. The notched FAB scanner button stays as today (`context.push(AppRoutes.scan)` in `adaptive_shell.dart:558`).
- AppBar hides via `routeManifest.firstWhere((r) => r.matches(currentPath)).fullscreen` — replaces `_hasOwnHeader` boolean.

`navigation_destinations.dart` is deleted in Phase 8.

## Codemod

~100 screens call `context.go(AppRoutes.foo)` or `AppRoutes.foo('id')`. Mechanical substitution:

| Before | After |
|---|---|
| `AppRoutes.foo` | `Routes.foo_` |
| `AppRoutes.foo(id)` | `Routes.foo_(id)` |
| `AppRoutes.expensesBudgetList()` | `Routes.expensesBudgetList_()` |

Tool: `tool/migrate_app_routes.dart`, one-shot script, deleted after Phase 5.

## Phases (8 shippable steps)

1. **Scaffold generator.** `routes.yaml` parses, emits empty `manifest.dart`. `app_router.dart` still hand-written. *Verify:* generator runs, generated file in tree.
2. **First module end-to-end** (pantry). Manifest declares ~12 pantry routes. Generator emits builders. Router reads manifest for pantry only, falls back to old tree otherwise. *Verify:* tap drawer → list → detail → back stack correct via manual QA.
3. **Migrate remaining modules** (shopping, recipes, 3d-printing, utilities, subscription-tracker, expenses, settings, etc.). 6-8 sub-modules, one per step. *Verify:* manual QA per module.
4. **Per-module branches.** Move `/pantry`, `/shopping`, `/3d-printing`, `/utilities`, `/subscription-tracker` out of dashboard branch into their own `StatefulShellBranch`. *Verify:* deep-link `/pantry/food/abc/batches`, back → pantry list, bottom-nav highlights Pantry tab.
5. **Codemod `AppRoutes.*` → `Routes.*_`.** Delete `AppRoutes` class. *Verify:* `flutter analyze` clean, `integration_test/` smoke passes.
6. **Fullscreen annotation.** Replace `_selfHeaderedRoots` list with manifest-driven check. *Verify:* `/scan`, `/food-barcode-scan`, `/shared/:token` hide all chrome.
7. **Audit `/admin` panel.** Each admin screen has correct back behavior; AdminShell stays. *Verify:* tap each drawer entry, observe back stack.
8. **Cleanup.** Delete `navigation_destinations.dart` (459 lines). `adaptive_shell.dart` shrinks from 700 to ~200. `app_router.dart` from 1746 to ~80. One PR or split per phase.

## Risks

| Risk | Mitigation |
|---|---|
| Generated file merge conflicts on parallel branches | Commit generated file at end of each phase; document rerun-after-merge in CONTRIBUTING |
| Codemod typo in dead-code path | `flutter analyze` per phase; smoke `integration_test/` after Phase 5 |
| StatefulShellBranch index shift breaks last-branch persistence | Audit auth/shared-prefs for branch indices; regen key after Phase 4 |
| `_selfHeaderedRoots` deletion breaks untested screens | Phases 3 + 6 before Phase 8 cleanup; manual smoke per module |
| Generator reflects only YAML, silent typos | Generator emits `assertAllRoutesRegistered(GoRouter)` boot assertion; throws if manifest disagrees with actual `GoRoute` tree |
| Premium redirect guards scattered across routes | Centralize: `premium: true` on RouteSpec → generator emits standard `redirect:` that reads `subscriptionStatusNotifierProvider`; today 6 hand-rolled copies collapse to one codegen pattern |

## Verification (manual QA, per user choice)

Per phase:

- Tap each drawer item → reach its feature without `FeaturePlaceholderView` (for non-premium-marked modules).
- Deep-link via `adb shell am start` or test page → back through the stack, observe each pop target.
- Toggle drawer on `/scan`, `/shared/:token`, `/admin/users` → drawer not present.
- `flutter analyze` zero warnings. `dart run build_runner build --delete-conflicting-outputs` clean.

Existing `integration_test/*.dart` and `test/app_smoke_test.dart` must still pass — these are the regression floor.

## Files touched

| File | Phase | Action |
|---|---|---|
| `lib/core/routing/routes.yaml` | 1 | create |
| `tool/route_generator.dart` | 1 | create |
| `lib/core/routing/generated/manifest.dart` | 1 | generated |
| `lib/core/routing/build.yaml` | 1 | create (build_runner config) |
| `pubspec.yaml` | 1 | add `build_runner`, `source_gen`, `yaml` to dev_deps |
| `lib/core/routing/app_router.dart` | 2-8 | shrink 1746 → ~80 lines |
| `lib/core/routing/adaptive_shell.dart` | 3,6,8 | 700 → ~200 lines |
| `lib/core/routing/navigation_destinations.dart` | 8 | delete |
| `lib/core/routing/module_drawer.dart` | 3 | refactor to read manifest |
| `lib/core/routing/shell_factory.dart` | 3 | create |
| `tool/migrate_app_routes.dart` | 5 | create, run, delete |
| ~100 screens | 5 | sed-level `AppRoutes.*` → `Routes.*_` |

## Decisions made

- **Why a YAML manifest instead of a typed Dart registry:** matches user's explicit pick (Option A). Single file = single source of truth. Adding routes is a YAML edit + codegen, not a 50-line tree edit. Drift risk between manifest and tree is caught at boot via `assertAllRoutesRegistered`.
- **Why `_` suffix on builder helpers:** distinguishes them from typed `RouteRef` lookups; trivial `sed` codemod; same naming survives Dart analyzer.
- **Why per-module `StatefulShellBranch`:** deep links must restore the correct bottom-nav tab. Today every non-primary route sits in the dashboard branch, which is why back navigation misbehaves on pantry/recipes/3d-printing/utilities.
- **Why delete `AppRoutes`:** two parallel route-constant classes would drift. Codemod is one-shot, takes 15 min, removes a class that's already inflated.

## Deferred placeholder routes

The four `/chores`, `/equipment`, `/backups`, `/collections` routes are deleted from `routes.yaml` entirely. The corresponding `FeaturePlaceholderView` builders and their `AppRoutes.*` constants are removed in Phase 8 cleanup. Drawer entries for these four modules (currently in `navigation_destinations.dart`) are dropped — they come back later as real routes, not placeholders. No dashboard still-creates these via state restoration because the manifest boot assertion throws on missing factories.
