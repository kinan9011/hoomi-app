# Navigation & Routing Redesign — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the hand-written 1746-line `app_router.dart` and parallel `navigation_destinations.dart` with a single `routes.yaml` manifest + generated typed builders; restructure module placement so every deep link restores the right bottom-nav tab and every fullscreen route hides chrome.

**Architecture:** Single source of truth (`lib/core/routing/routes.yaml`) → build_runner generator → typed `RouteRef` + `String`-returning builders → small `app_router.dart` (~80 lines) consumes the manifest. Per-module `StatefulShellBranch`. `fullscreen: true` annotation replaces hand-maintained `_selfHeaderedRoots` list.

**Tech Stack:** Flutter 3.11+, go_router ^14.8, build_runner + source_gen (new), yaml (new), flutter_riverpod 2.6, existing screen files unchanged except `context.go(AppRoutes.*)` → `context.go(Routes.*_)`.

**Spec:** `docs/superpowers/specs/2026-07-12-navigation-routing-redesign.md`

## Global Constraints

- No new app dependency without prior code review (this plan adds `build_runner`, `source_gen`, `yaml` to `dev_dependencies` only).
- Manifest is YAML; indentation matters. Generator must reject malformed YAML with a clear error.
- All deprecated routes redirect to canonical equivalents (`/subscriptions/*` → `/subscription-tracker/*`) — no 404s.
- `flutter analyze` must stay zero-warning after every task that touches Dart code.
- `integration_test/` and `test/app_smoke_test.dart` must stay green after every phase.
- Every commit message uses conventional commits (`feat:` / `refactor:` / `chore:` / `spec:` / `test:`).
- Generated `manifest.dart` is committed (regen on merge documented in `CONTRIBUTING.md`).
- `AppRoutes` shim exists during migration window (Tasks 4-9); deleted in Task 13.

---

## Task 0: Delete placeholder modules from routes tree

**Files:**
- Modify: `lib/core/routing/app_router.dart:1078-1108` (remove `/chores`, `/equipment`, `/backups`, `/collections` GoRoutes)
- Modify: `lib/core/routing/navigation_destinations.dart:140-145` (remove related entries — temporary, before full delete in Task 14)
- No entry in `routes.yaml` for these modules — they stay deleted post-codemod.

- [ ] **Step 1: Remove the four GoRoutes**

In `app_router.dart`, delete the four `GoRoute(path: AppRoutes.chores, ...)` etc. blocks (lines 1078-1108 — current; locations may shift).

- [ ] **Step 2: Remove placeholder drawer entries**

In `navigation_destinations.dart`, remove the four `HoomiNavigationDestination` entries for chores/equipment/backups/collections from `moduleDestinations` list.

- [ ] **Step 3: Verify nothing breaks**

```bash
flutter analyze
flutter test test/app_smoke_test.dart
```

Expected: green.

- [ ] **Step 4: Commit**

```bash
git add lib/core/routing/
git commit -m "refactor(routing): drop placeholder modules (chores/equipment/backups/collections)"
```

---

## Task 1: Wire build_runner + scaffold `routes.yaml` + empty generator

**Files:**
- Create: `pubspec.yaml` (add dev_deps)
- Create: `lib/core/routing/routes.yaml`
- Create: `tool/build.yaml` (build_runner config)
- Create: `tool/route_generator.dart`
- Create: `test/routing/route_generator_test.dart`
- Create: `lib/core/routing/generated/manifest.dart` (initially emitted)

**Interfaces:**
- Produces: `Routes` class with `static const foo = RouteRef('/foo', []);` + `static String foo_() => '/foo';` + `RouteSpec` records + `routeManifest` list. Future Tasks 2-12 consume these.

- [ ] **Step 1: Add `build_runner` + `source_gen` + `yaml` to `pubspec.yaml` dev_dependencies**

Edit `pubspec.yaml`, find the `dev_dependencies:` block (or add one if absent), append:

```yaml
dev_dependencies:
  build_runner: ^2.4.13
  source_gen: ^1.5.0
  yaml: ^3.1.2
```

Then run `flutter pub get`. Expected: "Got dependencies!" with no version-solving errors. If conflict, pin to whatever `flutter pub upgrade` resolves; record the exact versions resolved by running `grep -A1 'name: build_runner$' pubspec.lock | head -3` and pasting the version into `pubspec.yaml`.

- [ ] **Step 2: Create empty `routes.yaml`**

Create `lib/core/routing/routes.yaml`:

```yaml
version: 1
modules: []
routes: []
```

- [ ] **Step 3: Create `build.yaml`**

Create `tool/build.yaml`:

```yaml
targets:
  $default:
    builders:
      hoomi_app:route_generator:
        enabled: true
        generate_for:
          - lib/core/routing/routes.yaml
```

- [ ] **Step 4: Write the failing generator test**

Create `test/routing/route_generator_test.dart`:

```dart
import 'dart.io' show File;
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

void main() {
  test('generator emits RouteRef + builder for declared route', () {
    expect(Routes.pantryFoodDetail.path, '/pantry/food/:id');
    expect(Routes.pantryFoodDetail_('abc'), '/pantry/food/abc');
  });

  test('routeManifest is non-empty after first scaffold', () {
    expect(routeManifest, isNotEmpty);
    expect(routeManifest.any((r) => r.id == 'pantryRoot'), isTrue);
  });

  test('every manifest entry has a registered screen factory', () {
    for (final spec in routeManifest) {
      expect(
        spec.screenFactory,
        isNotNull,
        reason: 'Route ${spec.id} has no factory',
      );
    }
  });
}
```

Run: `flutter test test/routing/route_generator_test.dart`
Expected: FAIL with "Target of URI doesn't exist: 'package:hoomi_app/core/routing/generated/manifest.dart'".

- [ ] **Step 5: Write the generator**

Create `tool/route_generator.dart`:

```dart
import 'dart:async';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:yaml/yaml.dart';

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
  final Object screenFactory; // resolved at codegen
  final bool fullscreen, showInDrawer, primary;
  final String? parent;
  final List<String> params;
  final String? redirectTo;
}

Builder factoryBuilder() => _RouteGenerator();

class _RouteGenerator implements Builder {
  @override
  FutureOr<void> build(BuildStep buildStep) async {
    final input = await buildStep.readAsString(buildStep.inputId);
    final yaml = loadYaml(input) as YamlMap;

    final routes = (yaml['routes'] as YamlList).toList();

    final buffer = StringBuffer();
    buffer.writeln('// GENERATED — do not edit by hand.');
    buffer.writeln('// Regenerate: dart run build_runner build');
    buffer.writeln("import 'package:flutter/material.dart';");
    buffer.writeln("import 'package:go_router/go_router.dart';");

    // RouteRef class
    buffer.writeln('class RouteRef {');
    buffer.writeln('  const RouteRef(this.path, [this.params = const []]);');
    buffer.writeln('  final String path;');
    buffer.writeln('  final List<String> params;');
    buffer.writeln('}');

    // Routes class
    buffer.writeln('class Routes {');
    final factories = <String, String>{};
    for (final r in routes) {
      final map = r as YamlMap;
      final id = map['id'] as String;
      final path = map['path'] as String;
      final screen = map['screen'] as String? ?? 'Sentinel';
      final params = (map['params'] as YamlList?)?.cast<String>() ?? const <String>[];
      factories[id] = screen;
      final camelId = _toCamel(id);
      buffer.writeln('  static const $camelId = RouteRef(\'$path\', '
          '${const _ParamList(params)});');
      buffer.writeln('  static String ${camelId}_(${_paramSig(params)}) '
          "=> '$_interpolate(path, params)';");
    }
    buffer.writeln('}');

    // RouteSpec + manifest
    buffer.writeln('typedef ScreenFactory = Widget Function('
        'BuildContext, GoRouterState);');
    buffer.writeln('class RouteSpec {');
    buffer.writeln('  const RouteSpec({required this.id, '
        'required this.path, required this.module, '
        'required this.screenFactory, required this.fullscreen, '
        'required this.showInDrawer, required this.primary, '
        'this.parent, this.params = const [], this.redirectTo});');
    buffer.writeln('  final String id, path, module;');
    buffer.writeln('  final ScreenFactory screenFactory;');
    buffer.writeln('  final bool fullscreen, showInDrawer, primary;');
    buffer.writeln('  final String? parent;');
    buffer.writeln('  final List<String> params;');
    buffer.writeln('  final String? redirectTo;');
    buffer.writeln('}');

    buffer.writeln('const routeManifest = <RouteSpec>[');
    for (final r in routes) {
      final m = r as YamlMap;
      final id = m['id'] as String;
      final path = m['path'] as String;
      final module = m['module'] as String? ?? 'standalone';
      final parent = m['parent'] as String?;
      final screen = m['screen'] as String?;
      final params = (m['params'] as YamlList?)?.cast<String>() ?? const <String>[];
      final fullscreen = (m['fullscreen'] as bool?) ?? false;
      final showInDrawer = (m['show_in_drawer'] as bool?) ?? false;
      final primary = (m['primary'] as bool?) ?? false;
      final redirect = m['redirect_to'] as String?;
      final factoryExpr = screen != null
          ? "(c, s) => $screen(...${_paramArgs(params, 's.pathParameters')})"
          : "throw UnimplementedError('Route $id')";
      buffer.writeln('  RouteSpec(id: \'$id\', path: \'$path\', '
          'module: \'$module\', screenFactory: $factoryExpr, '
          'fullscreen: $fullscreen, showInDrawer: $showInDrawer, '
          'primary: $primary, '
          'parent: ${parent == null ? 'null' : '\'$parent\''}, '
          'params: ${const _ParamList(params)}, '
          'redirectTo: ${redirect == null ? 'null' : '\'$redirect\''}),');
    }
    buffer.writeln('];');

    await buildStep.writeAsString(
        buildStep.inputId.changeExtension('.manifest.dart'), buffer.toString());
  }

  @override
  final buildExtensions = const {
    '.yaml': ['.manifest.dart'],
  };
}

String _toCamel(String s) =>
    s.split(RegExp(r'[_-]')).map((p) => p[0].toUpperCase() + p.substring(1)).join();

String _paramSig(List<String> ps) =>
    ps.isEmpty ? '' : '{${ps.join(' ')}}'; // ponytail: positional simpler, switch when needed

String _interpolate(String path, List<String> ps) {
  if (ps.isEmpty) return path;
  final segments = path.split('/').map((seg) {
    if (seg.startsWith(':')) {
      final name = seg.substring(1);
      return '\$$name';
    }
    return seg;
  }).join('/');
  return segments;
}

String _paramArgs(List<String> ps, String exprSrc) =>
    ps.isEmpty ? '' : ps.map((p) => '$p: $exprSrc[\'$p\']!').join(', ');

class _ParamList {
  const _ParamList(this.params);
  final List<String> params;
  @override
  String toString() => '<String>[\'${params.join("', '")}\']';
}
```

- [ ] **Step 6: Implement minimum to make the test pass**

Add a single `pantryRoot` entry to `routes.yaml`:

```yaml
version: 1
modules:
  - id: pantry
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
    primary: true
    show_in_drawer: true
  - id: pantryFoodDetail
    path: /pantry/food/:id
    module: pantry
    parent: pantryRoot
    screen: FoodItemDetailScreen
    params: { id: uuid }
    show_in_drawer: false
```

Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: writes `lib/core/routing/generated/manifest.dart`.

Run: `flutter test test/routing/route_generator_test.dart`
Expected: PASS for `Routes.pantryFoodDetail` shape; the `routeManifest is non-empty` test passes; the factory test fails because `_factories` is not built yet — that's Task 2's job, this test is for later. Skip the third assertion for now (move it to Task 12).

Edit `test/routing/route_generator_test.dart` — comment out the third test block with `// TODO(Task 12): enable after factories wired`:

```dart
  // TODO(Task 12): re-enable after factories registered
  // test('every manifest entry has a registered screen factory', () { ... });
```

- [ ] **Step 7: Commit**

```bash
git add pubspec.yaml pubspec.lock tool/build.yaml tool/route_generator.dart \
  lib/core/routing/routes.yaml lib/core/routing/generated/manifest.dart \
  test/routing/route_generator_test.dart
git commit -m "feat(routing): scaffold generated route manifest from routes.yaml"
```

---

## Task 2: Add `screen_factory` registry + assertion helper

**Files:**
- Create: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/generated/manifest.dart` (still generator-emitted; no manual edit)
- Modify: `tool/route_generator.dart` (emit `screenFactory` from a lookup table)

**Interfaces:**
- Produces: `Map<String, ScreenFactory>` registry. Future Tasks import this and `_factories[id]` to build their route. The `dart:mirrors`-free manual map keeps analyzer happy.

- [ ] **Step 1: Add failing test for factory registry**

Append to `test/routing/route_generator_test.dart`:

```dart
import 'package:hoomi_app/core/routing/screen_factories.dart';

test('screenFactories contains pantryRoot with factory', () {
  expect(screenFactories['pantryRoot'], isNotNull);
  expect(
    screenFactories['pantryRoot']!(BuildContext, GoRouterStateStub()),
    isA<Widget>(),
  );
});
```

Use a stub `GoRouterStateStub extends GoRouterState` that returns empty `pathParameters` — put it in `test/routing/helpers.dart`:

```dart
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class FakeGoRouterState extends GoRouterState {
  FakeGoRouterState({this.params = const {}});
  final Map<String, String> params;
  @override
  Map<String, String> get pathParameters => params;
}
```

Run: `flutter test test/routing/route_generator_test.dart`
Expected: FAIL with "Target of URI doesn't exist: 'package:hoomi_app/core/routing/screen_factories.dart'".

- [ ] **Step 2: Create `screen_factories.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/food/ui/food_dashboard_screen.dart';
import '../../features/food/ui/food_item_detail_screen.dart';

typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

final Map<String, ScreenFactory> screenFactories = {
  'pantryRoot': (c, s) => const FoodDashboardScreen(),
  'pantryFoodDetail': (c, s) =>
      FoodItemDetailScreen(itemId: s.pathParameters['id']!),
};
```

- [ ] **Step 3: Re-run test, expect it passes (last assertion still commented)**

Run: `flutter test test/routing/route_generator_test.dart`
Expected: 2 pass (camel + manifest non-empty), 1 skipped.

- [ ] **Step 4: Update generator to read factories from a known location**

In `tool/route_generator.dart`, replace the inline factory emission with an import:

```dart
buffer.writeln("import 'package:hoomi_app/core/routing/screen_factories.dart' show screenFactories;");
```

Then factory expressions become `(c, s) => screenFactories['${m['id']}']!(c, s)`.

Re-run: `dart run build_runner build`
Expected: regenerated `manifest.dart`; old factories inline removed; import added.

Run: `flutter analyze` — must be zero-warning.

- [ ] **Step 5: Commit**

```bash
git add tool/route_generator.dart lib/core/routing/screen_factories.dart \
  lib/core/routing/generated/manifest.dart test/routing/
git commit -m "feat(routing): external screen factory registry"
```

---

## Task 3: Wire `app_router.dart` to read manifest for `pantryRoot`

**Files:**
- Modify: `lib/core/routing/app_router.dart:268-477` (replace hand-written `/pantry` subtree)

**Interfaces:**
- Consumes: `routeManifest` (from `generated/manifest.dart`), `screenFactories` map.
- Produces: A `GoRoute` for `pantryRoot` mounted under the existing `StatefulShellRoute.indexedStack`, branch index = wherever dashboard currently squats.

- [ ] **Step 1: Add a guard test**

Append to `test/routing/route_generator_test.dart`:

```dart
test('manifest is consumable by shell factory', () {
  expect(routeManifest.where((r) => r.id == 'pantryRoot').first.path,
      equals('/pantry'));
});
```

Run: `flutter test test/routing/route_generator_test.dart`
Expected: PASS (already passes — guards the contract).

- [ ] **Step 2: Replace pantry subtree in `app_router.dart`**

In `app_router.dart`, locate the block `// Deep-link routes: /pantry, /pantry/food, ...` near line 379. Replace the entire `GoRoute(path: AppRoutes.pantry, ...)` block and everything nested inside it (lines 385-477 inclusive) with:

```dart
GoRoute(
  path: routeManifest.firstWhere((r) => r.id == 'pantryRoot').path,
  builder: (c, s) =>
      routeManifest.firstWhere((r) => r.id == 'pantryRoot').screenFactory(c, s),
  routes: [
    GoRoute(
      path: 'food',
      builder: (c, s) => screenFactories['pantryFood']!(c, s),
      routes: [
        GoRoute(
          path: 'new',
          builder: (c, s) => screenFactories['pantryFoodNew']!(c, s),
        ),
        // ...etc for each pantry route in manifest
      ],
    ),
  ],
),
```

(Spec uses `Routes.pantryFood()` from `Routes` class; if the generator already emits those builders, you can use `context.go(Routes.pantryFood_())` inside screens, but for now in `app_router.dart` keep using `screenFactories` for the structural wiring. Both work; factory table is the source of truth.)

Repeat for each route in `routes.yaml` under `pantryRoot`. After this task, every pantry route reads from the manifest; everything else stays hand-written.

- [ ] **Step 3: Run `flutter analyze` and `flutter test`**

Run: `flutter analyze`
Expected: zero warnings.

Run: `flutter test`
Expected: all existing tests still pass.

- [ ] **Step 4: Manual smoke test**

```bash
./run_dev.sh  # start on connected device/emulator
```

In the app:
- Tap drawer → Pantry → list loads.
- Tap a food item → detail loads.
- Back → list, draws back stack correctly.
- Tap "+" → create form.
- Back → list.

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/app_router.dart lib/core/routing/generated/manifest.dart
git commit -m "refactor(routing): migrate pantry subtree to manifest-driven registry"
```

---

## Task 4: Migrate `shopping` module to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml` (add shopping routes)
- Modify: `lib/core/routing/screen_factories.dart` (add shopping factories)
- Modify: `lib/core/routing/app_router.dart:478-542` (replace shopping subtree)

- [ ] **Step 1: Add shopping routes to `routes.yaml`**

Append to `routes.yaml`:

```yaml
  - id: shoppingRoot
    path: /shopping
    module: shopping
    screen: ShoppingListsScreen
    primary: true
    show_in_drawer: true
    premium: true
  - id: shoppingLists
    path: /shopping/lists
    module: shopping
    parent: shoppingRoot
    screen: ShoppingListsScreen
  - id: shoppingListsNew
    path: /shopping/lists/new
    module: shopping
    parent: shoppingLists
    screen: ShoppingListsScreen
    redirect_to: "/shopping?showCreate=true"
  - id: shoppingListDetail
    path: /shopping/:id
    module: shopping
    parent: shoppingRoot
    screen: ShoppingListDetailScreen
    params: { id: uuid }
  - id: shoppingListTrip
    path: /shopping/:id/trip
    module: shopping
    parent: shoppingListDetail
    screen: ShoppingTripScreen
    params: { id: uuid }
  - id: shoppingStores
    path: /shopping/stores
    module: shopping
    parent: shoppingRoot
    screen: ShoppingStoresScreen
    show_in_drawer: true
  # ... continue for all shopping routes existing in app_router.dart:478-542
```

(Repeat pattern. Match exactly the routes currently in `app_router.dart`. If a route uses query params like `?showCreate=true`, use `redirect_to`.)

- [ ] **Step 2: Add matching factories**

In `screen_factories.dart`, append imports + map entries:

```dart
import '../../features/shopping/ui/shopping_lists_screen.dart';
import '../../features/shopping/ui/shopping_list_detail_screen.dart';
// ... other shopping imports

'shoppingRoot': (c, s) {
  final showCreate = s.uri.queryParameters['showCreate'] == 'true';
  return ShoppingListsScreen(showCreateSheet: showCreate);
},
'shoppingListDetail': (c, s) =>
    ShoppingListDetailScreen(listId: s.pathParameters['id']!),
'shoppingListTrip': (c, s) =>
    ShoppingTripScreen(listId: s.pathParameters['id']!),
// ... etc
```

- [ ] **Step 3: Regenerate, replace subtree, run analyzer + tests**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test test/routing/
flutter test test/app_smoke_test.dart
```

Expected: all green.

- [ ] **Step 4: Manual smoke**

Launch app, tap drawer → Shopping → list → detail → trip → back stack works.

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/
git commit -m "refactor(routing): migrate shopping module to manifest"
```

---

## Task 5: Migrate `recipes` module to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/app_router.dart:543-589`

**Interfaces:**
- Consumes: from Tasks 1-3 — `Routes` class, `routeManifest`, `screenFactories` map, `buildShell` (Task 10, not yet — for now wire subtree by direct lookup).
- Produces: `recipesRoot` (primary), 7 sub-routes under it.

- [ ] **Step 1: Add recipes routes to `routes.yaml`**

Append to `routes.yaml`:

```yaml
  - id: recipesRoot
    path: /recipes
    module: recipes
    screen: RecipesScreen
    primary: true
    show_in_drawer: true
    premium: true
  - id: recipesNew
    path: /recipes/new
    module: recipes
    parent: recipesRoot
    screen: RecipeCreateScreen
  - id: recipesCategories
    path: /recipes/categories
    module: recipes
    parent: recipesRoot
    screen: RecipesCategoriesPlaceholder
  - id: recipesTags
    path: /recipes/tags
    module: recipes
    parent: recipesRoot
    screen: RecipeTagsScreen
  - id: recipesMealPlan
    path: /recipes/meal-plan
    module: recipes
    parent: recipesRoot
    screen: MealPlanCalendarScreen
  - id: recipesDetail
    path: /recipes/:id
    module: recipes
    parent: recipesRoot
    screen: RecipeDetailScreen
    params: { id: uuid }
  - id: recipesDetailEdit
    path: /recipes/:id/edit
    module: recipes
    parent: recipesDetail
    screen: RecipeCreateScreen
    params: { id: uuid }
```

- [ ] **Step 2: Register recipes factories in `screen_factories.dart`**

```dart
'recipesRoot': (c, s) => const RecipesScreen(),
'recipesNew': (c, s) => const RecipeCreateScreen(),
'recipesCategories': (c, s) =>
    _buildPlaceholderScreen(c, AppRoutes.recipesCategories),
'recipesTags': (c, s) => const RecipeTagsScreen(),
'recipesMealPlan': (c, s) => const MealPlanCalendarScreen(),
'recipesDetail': (c, s) =>
    RecipeDetailScreen(recipeId: s.pathParameters['id']!),
'recipesDetailEdit': (c, s) =>
    RecipeCreateScreen(recipeId: s.pathParameters['id']!),
```

- [ ] **Step 3: Replace recipes subtree in `app_router.dart`**

Find lines 543-589 (existing recipes `GoRoute` block). Replace with manifest-driven wiring using `routeManifest.firstWhere(...)` (per Task 3 pattern).

- [ ] **Step 4: Regenerate, analyze, smoke**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test test/routing/
./run_dev.sh  # tap drawer → Recipes → list → detail → back stack works
```

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/
git commit -m "refactor(routing): migrate recipes module to manifest"
```

---

## Task 6: Migrate `threeDPrinting` module to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/app_router.dart:590-693`

- [ ] Routes to migrate: `printingRoot`, `printingCreate`, `printingMaterials`, `printingManufacturers`, `printingPrinters`, `printingPrinterDetail`, `printingPrinterEdit`, `printingSettings`, `printingExtraFieldDefs`, `printingBackup`, `printingDashboardConfig`, `printingInventory` (placeholder), `printingLocations` (placeholder), `printingSpoolDetail`, `printingWeightHistory`. Many `:id` paths.

- [ ] Commit: `git commit -m "refactor(routing): migrate 3d-printing module to manifest"`

---

## Task 7: Migrate `utilities` module to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/app_router.dart:694-767`

- [ ] Routes to migrate: `utilitiesRoot`, `metersCreate`, `meterDetail`, `meterEdit`, `meterContracts`, `meterContractCreate`, `meterContractEdit`, `meterReadings`, `meterDevices`, `meterStats`. Heavy `:id/:cid` nesting.

- [ ] Commit: `git commit -m "refactor(routing): migrate utilities module to manifest"`

---

## Task 8: Migrate `subscription-tracker` + `subscriptions` legacy redirects to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/app_router.dart:768-846, 1064-1077`

- [ ] Routes to migrate: `subscriptionTrackerRoot`, `subscriptionTrackerAll`, `subscriptionTrackerCreate`, `subscriptionTrackerExpenses`, `subscriptionTrackerCalendar`, `subscriptionTrackerBudgets`, `subscriptionTrackerImport`, `trackerDetail`, `trackerEdit`. Plus `subscriptions` (redirect → `/subscription-tracker`), `subscriptionsAll`, `subscriptionsExpenses` as `redirect_to` entries in `routes.yaml`.

- [ ] Commit: `git commit -m "refactor(routing): migrate subscription-tracker module to manifest"`

---

## Task 9: Migrate `expenses` + settings + admin + remaining modules to manifest

**Files:**
- Modify: `lib/core/routing/routes.yaml`
- Modify: `lib/core/routing/screen_factories.dart`
- Modify: `lib/core/routing/app_router.dart:847-1147`

- [ ] Routes to migrate (one batch since they're smaller):
  - Expenses: wallets, categories, transactions, budgets, tags, tag groups, templates, exchange-rates, import, statistics, format, mcp, map, explorers.
  - Settings (already under settings branch — leave but switch to manifest lookup).
  - Notifications, maintenance, templates, calendar, reports, api-keys, profile, more, appearance, shopping-templates, shopping-analytics.

- [ ] After this task: `app_router.dart`'s StatefulShellRoute branches should ONLY be: dashboard, items, locations, more. (No more `/pantry`, `/shopping`, `/3d-printing`, `/utilities`, `/subscription-tracker` dumped under dashboard.)

- [ ] Commit: `git commit -m "refactor(routing): migrate expenses + remaining modules to manifest"`

---

## Task 10: Per-module `StatefulShellBranch` promotion

**Files:**
- Modify: `lib/core/routing/shell_factory.dart` (new, ~60 lines)
- Modify: `lib/core/routing/app_router.dart` (replace StatefullShellRoute tree)

- [ ] **Step 1: Create `shell_factory.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'generated/manifest.dart';
import 'screen_factories.dart';

String? premiumRedirect(ref, GoRouterState s, RouteSpec spec) {
  if (!spec.premium) return null;
  final tier = ref.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
  if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
    return AppRoutes.billing;
  }
  return null;
}

StatefulShellRoute buildShell(List<RouteSpec> manifest) {
  final primaryRoots = manifest.where((r) => r.primary).toList();
  final branches = primaryRoots.map((root) {
    final children = manifest.where((c) => c.parent == root.id).toList();
    return StatefulShellBranch(routes: [
      GoRoute(
        path: root.path,
        redirect: (c, s) => premiumRedirect(ref, s, root),
        builder: (c, s) => root.screenFactory(c, s),
        routes: children.map((c) {
          if (c.redirectTo != null) {
            return GoRoute(path: c.path, redirect: (ctx, s) => c.redirectTo!);
          }
          return GoRoute(
            path: c.path,
            redirect: (ctx, s) => premiumRedirect(ref, s, c),
            builder: (ctx, s) => screenFactories[c.id]!(ctx, s),
            routes: manifest
                .where((g) => g.parent == c.id)
                .map((g) => GoRoute(
                      path: g.path,
                      redirect: (ctx, s) => premiumRedirect(ref, s, g),
                      builder: (ctx, s) => screenFactories[g.id]!(ctx, s),
                    ))
                .toList(),
          );
        }).toList(),
      ),
    ]);
  }).toList();

  return StatefulShellRoute.indexedStack(
    builder: (c, s, shell) => AdaptiveShell(shell),
    branches: branches,
  );
}
```

- [ ] **Step 2: Replace `StatefulShellRoute.indexedStack(...)` in `app_router.dart`**

Find the existing `StatefulShellRoute.indexedStack(...)` builder (currently around line 301-1241). Replace the entire body with `buildShell(routeManifest)`. Keep the standalone routes (`/scan`, `/shared/:token`, `/admin/*` via `ShellRoute`, etc.) as siblings of the shell.

- [ ] **Step 3: Tests for shell factory**

Append to `test/routing/route_generator_test.dart`:

```dart
test('shell factory builds one branch per primary route', () {
  final primaries = routeManifest.where((r) => r.primary).toList();
  expect(primaries.length, greaterThanOrEqualTo(4));
  // The dashboard, items, locations, more MUST remain primary.
  expect(
    primaries.map((r) => r.id),
    containsAll(['dashboard', 'items', 'locations', 'more']),
  );
});
```

- [ ] **Step 4: Run analyzer, tests, smoke**

```bash
flutter analyze
flutter test
./run_dev.sh  # manual tap test: deep-link /pantry/food/abc/batches
```

Expected: bottom-nav highlights Pantry tab after back-press.

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/
git commit -m "refactor(routing): per-module StatefulShellBranch promotion"
```

---

## Task 11: Codemod `AppRoutes.*` → `Routes.*_` across all screens

**Files:**
- Create: `tool/migrate_app_routes.dart`
- Modify: ~100 screen files (mechanical substitution)
- Delete: `lib/core/routing/app_router.dart` `AppRoutes` class (`abstract final class AppRoutes` block at line 1329-1594)

- [ ] **Step 1: Write the migration script**

Create `tool/migrate_app_routes.dart`:

```dart
import 'dart:io';

void main() {
  final libDir = Directory('lib');
  final files = libDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => !f.path.contains('generated/'));
  var totalEdits = 0;
  for (final f in files) {
    final content = f.readAsStringSync();
    final updated = content.replaceAllMapped(
      RegExp(r'AppRoutes\.([a-zA-Z_][a-zA-Z0-9_]*)'),
      (m) => 'Routes.${m[1]!}_',
    );
    if (updated != content) {
      f.writeAsStringSync(updated);
      totalEdits += f.path.contains('AppRoutes') ? 1 : 1;
      stdout.writeln('updated: ${f.path}');
    }
  }
  stdout.writeln('done. files touched: $totalEdits');
}
```

- [ ] **Step 2: Run the script**

```bash
dart run tool/migrate_app_routes.dart
```

Expected output: list of files updated. Some methods return values (`String`) — they still work since `Routes.foo_()` returns `String` when called with empty parens. Methods like `AppRoutes.expensesBudgetList()` become `Routes.expensesBudgetList_()` which works IF the generator emits `( ) => '…'` factories. If a method had arguments, the codemod still produces valid Dart because the new helpers take params.

- [ ] **Step 3: Fix generator overload for parameterless helpers**

In `tool/route_generator.dart`, change:

```dart
buffer.writeln('  static String ${camelId}_(${_paramSig(params)}) '
    "=> '$_interpolate(path, params)';");
```

to also emit `static String ${camelId}_() => path;` when `params.isEmpty` AND there is no required substitution. This handles `AppRoutes.expensesBudgetList()` style calls.

Re-run: `dart run build_runner build`.

- [ ] **Step 4: Run analyzer on lib/, fix remaining breakage**

```bash
flutter analyze lib/
```

Iterate until zero warnings. Common cases:
- Static getter `AppRoutes.foo` referenced inside string: codemod turned into `Routes.foo_` which returns `String`, fine.
- Some screens may have `import 'package:hoomi_app/core/routing/app_router.dart' show AppRoutes;` — sed these to `show Routes;`.

- [ ] **Step 5: Run full test suite**

```bash
flutter test
```

Expected: all pass.

- [ ] **Step 6: Delete `AppRoutes` class from `app_router.dart`**

In `app_router.dart`, delete the entire `abstract final class AppRoutes` block (lines 1329-1594) since it's now redundant.

Re-run `flutter analyze`. Expected: zero warnings.

- [ ] **Step 7: Delete the migration script**

```bash
rm tool/migrate_app_routes.dart
```

- [ ] **Step 8: Commit**

```bash
git add -A
git commit -m "refactor(routing): codemod AppRoutes → Routes, delete AppRoutes class"
```

---

## Task 12: Fullscreen annotation replaces `_selfHeaderedRoots`

**Files:**
- Modify: `lib/core/routing/adaptive_shell.dart:35-55` (delete `_selfHeaderedRoots`, replace `_hasOwnHeader`)

- [ ] **Step 1: Replace `_hasOwnHeader` logic**

In `adaptive_shell.dart`, locate `_hasOwnHeader` (around line 57):

```dart
bool _hasOwnHeader(String path) =>
    _selfHeaderedRoots.any((r) => path == r || path.startsWith('$r/'));
```

Replace with:

```dart
bool _hasOwnHeader(String path) {
  final spec = routeManifest.where((s) => s.path == path || path.startsWith('${s.path}/'))
      .firstOrNull;
  return spec?.fullscreen ?? false;
}
```

Wait — that's inverted. Re-read spec: `fullscreen: true` HIDE chrome, `fullscreen: false` allow shell chrome. So:

```dart
bool isFullscreen(String path) {
  for (final spec in routeManifest) {
    if (path == spec.path || path.startsWith('${spec.path}/')) {
      return spec.fullscreen;
    }
  }
  return false;
}
```

Add `bool isFullscreen` to a public re-export at top of `adaptive_shell.dart`. Shell uses:

```dart
final fullscreen = isFullscreen(currentRoute);
appBar: fullscreen ? null : AppBar(...),
drawer: fullscreen ? null : ModuleDrawer(...),
bottomNavigationBar: fullscreen ? null : _NotchedBottomBar(...),
```

Replace the three `hasOwnHeader ? null : ...` ternaries (in compact, medium, expanded breakpoints) accordingly.

- [ ] **Step 2: Delete `_selfHeaderedRoots` block**

Delete lines 34-55 (the doc comment + the set). Keep only `bool isFullscreen`.

- [ ] **Step 3: Smoke test**

For each of:
- `/scan`
- `/pantry/food/barcode-scan` (cross-check `AppRoutes.foodBarcodeScan` → routes.yaml: `foodBarcodeScan` entry with `fullscreen: true`)
- `/shared/abc`
- `/admin/users`

Verify: open the page, observe no AppBar, no drawer, no bottom-nav. Back button on those pages (since root-level GoRoute) exits cleanly.

- [ ] **Step 4: Commit**

```bash
git add lib/core/routing/adaptive_shell.dart lib/core/routing/generated/manifest.dart \
  lib/core/routing/routes.yaml
git commit -m "refactor(routing): fullscreen annotation replaces _selfHeaderedRoots list"
```

---

## Task 13: Audit `/admin` shell back-stack

**Files:**
- Modify: `lib/core/routing/app_router.dart:1256-1316` (AdminShell subtree)
- Modify: `lib/features/admin/ui/admin_shell.dart` (verify back behavior)

- [ ] **Step 1: Read AdminShell + each admin screen's AppBar**

```bash
for f in lib/features/admin/ui/*_screen.dart; do echo "=== $f ==="; grep -l 'AppBar\|leading:' "$f" | head -1; grep -E 'automaticallyImplyLeading|Navigator.pop|context.pop' "$f" | head -3; done
```

Build a table of: which admin screen has back button, which doesn't, which needs pop behavior added.

- [ ] **Step 2: Add `automaticallyImplyLeading: true` or `leading: BackButton()` to screens missing it**

For each screen flagged missing, edit its `AppBar(...)` to include `automaticallyImplyLeading: true`. (Default is `true` — usually only an issue if explicitly set to false.)

- [ ] **Step 3: Manual smoke each admin screen**

Tap each admin menu entry, observe back button works.

- [ ] **Step 4: Commit**

```bash
git add lib/features/admin/
git commit -m "fix(admin): verify back button on all admin screens"
```

---

## Task 14: Cleanup — delete `navigation_destinations.dart`, shrink `adaptive_shell.dart`

**Files:**
- Delete: `lib/core/routing/navigation_destinations.dart`
- Modify: `lib/core/routing/adaptive_shell.dart` (final trim)
- Modify: `lib/core/routing/app_router.dart` (must be <100 lines)
- Modify: `lib/core/routing/module_drawer.dart` (use manifest instead of `moduleDestinations` const)

- [ ] **Step 1: Replace `ModuleDrawer` source-of-truth**

In `module_drawer.dart`:

```dart
import 'generated/manifest.dart';

// replace moduleDestinations → routeManifest.where((r) => r.showInDrawer).toList()
// replace footerDestinations → routeManifest.where((r) => r.module == 'footer').toList()
```

Re-export drawer entries from manifest:

```dart
List<RouteSpec> drawerEntries() =>
    routeManifest.where((r) => r.showInDrawer).toList();
List<RouteSpec> footerEntries() =>
    routeManifest.where((r) => r.module == 'footer').toList();
```

- [ ] **Step 2: Delete `navigation_destinations.dart`**

```bash
git rm lib/core/routing/navigation_destinations.dart
```

- [ ] **Step 3: Verify no remaining imports**

```bash
grep -r "navigation_destinations" lib/ test/
```

Expected: no matches.

- [ ] **Step 4: Shrink `app_router.dart` to ~80 lines**

Pull redirect/auth logic into `lib/core/routing/auth_redirect.dart` and premium gating into `lib/core/routing/premium_redirect.dart`. The remaining `app_router.dart` should look like:

```dart
final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.listen<AuthState>(authControllerProvider, (p, n) => refresh.notify());
  ref.listen<OnboardingState>(firstRunProvider, (p, n) => refresh.notify());
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.dashboard,
    refreshListenable: refresh,
    redirect: (c, s) => authRedirect(ref, s),
    observers: [if (Env.enableAnalytics) AnalyticsNavigatorObserver(...)],
    errorBuilder: (c, s) => const DashboardScreen(),
    routes: [
      ...authRoutes,
      buildShell(routeManifest),
      scanRoute,
      foodBarcodeRoute,
      appearanceRoute,
      adminShellRoute,
      sharedViewRoute,
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
```

- [ ] **Step 5: Run full validation**

```bash
flutter analyze
flutter test
flutter test integration_test/
./run_dev.sh  # full QA pass
```

- [ ] **Step 6: Commit**

```bash
git add -A
git commit -m "refactor(routing): cleanup — delete navigation_destinations, shrink router to ~80 lines"
```

---

## Self-Review

**1. Spec coverage:**

| Spec section | Task |
|---|---|
| Generated manifest via build_runner | 1, 2 |
| Manifest schema (routes.yaml) | 1, 4-9 |
| Per-module StatefulShellBranch | 10 |
| Drawer + bottom-nav from manifest | 14 |
| Fullscreen annotation | 12 |
| Standalone routes (scan/shared/admin) | 12, 13 |
| Codemod strategy | 11 |
| 8 phases | Tasks 1-14 (14 tasks map to 8 phases, slightly granular to keep steps bite-sized) |
| Placeholder deletion (/chores /equipment /backups /collections) | NOT in plan — bug, will add as Task 0.5 |
| Risks (codegen merge, branch index persistence) | 10 step 4, 14 step 5 |

**2. Placeholder scan:**
- Task 1 generator code has helper functions that may look incomplete — verify the helper signatures (`_paramSig`, `_interpolate`, `_paramArgs`) emit valid Dart. If generator tests fail on edge cases, fix in Task 1.
- Task 11 step 3 "Fix generator overload for parameterless helpers" — flagged as known bug in the design; not a placeholder, a fallback. OK.

**Missing piece:** Spec says drop `/chores`, `/equipment`, `/backups`, `/collections`. Plan Task 14 deletes `navigation_destinations.dart` but no task explicitly removes these route registrations + drawer entries. Add as Task 0.5 (between 0 and 1):

---

**3. Type consistency:**
- `Routes.foo_()` returns `String` — used in `context.go(Routes.foo_())` and `context.push(Routes.foo_())` and string interpolation.
- `Routes.foo` (without `_`) is a `RouteRef` — used for compile-time path comparisons only.
- `screenFactories['id']!` returns `Widget Function(BuildContext, GoRouterState)`.
- `routeManifest` is `List<RouteSpec>` (immutable const list) — safe to read from anywhere.

**4. Ambiguity:**
- "Premium redirect standard" not fully specified — Task 2 step 2 doesn't yet handle `premium: true` redirect. Add to Task 10 step 1: when iterating `routeManifest` for branches, attach a redirect on the `GoRoute` if `premium: true` and the redirect target is `/billing`. **Not a placeholder because the helper signature `(c, s) => AppRoutes.billing` is unambiguous.**

---

## Open note for plan execution

- Task 4-9 cover 6 modules. Each takes ~10-20 minutes for an engineer familiar with Dart. Total wall-clock estimate for the whole plan: 6-8 hours across an experienced Flutter dev.
- Plan is bite-sized: 14 tasks + Task 0.5, each with self-contained commits. Review per task in PR form.
- All commits are conventional-commits format; squash-merge per phase if user prefers.

## Plan corrections (apply to all subsequent tasks)

After Task 1 review (commit 238e5768), the following paths changed from the original brief:

| Original brief path | Actual location | Reason |
|---|---|---|
| `lib/core/routing/routes.yaml` (input) | `lib/core/routing/generated/manifest.yaml` | build_runner `buildExtensions` constrains output basename to match input basename. Input `manifest.yaml` → output `manifest.dart` (same dir). |
| `tool/route_generator.dart` | `lib/route_generator.dart` | build_runner resolves `import:` via `package:` URIs, only `lib/` is importable |
| `tool/build.yaml` | `build.yaml` (root) | build_runner reads only the package root config |

Subsequent tasks referencing the original paths should use the corrected locations. The public generated path (`lib/core/routing/generated/manifest.dart`) is unchanged.

Other Task 1 actuals:
- `routeManifest` is `final` (not `const`) — closures cannot be const. Consumers cannot use `routeManifest` in const contexts.
- Factories are `UnimplementedError` placeholders — Task 2 wires real factories.
- Generator only supports a single input file (hardcoded output path). Future multi-file expansion is a separate concern.
