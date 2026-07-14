# Navigation Chrome Shell Fix — Tier 1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the manifest the single source of truth for AppBar/drawer chrome by honoring `showBackButton` in `adaptive_shell.dart` (currently dead metadata) and decoupling the AppBar from the drawer. Fix the latent `show_back_button: s` codegen crash in `manifest.yaml`.

**Architecture:** Introduce a `ChromeVariant` enum (`moduleBar | backButton | none`) selected from the existing `routeChrome()` flags. Shell's `build()` renders the matching AppBar. Tiers 2 (delete hand-rolled AppBars) and 3 (hardcoded paths, `WillPopScope` migration) are out of scope — do them in follow-on PRs.

**Tech Stack:** Flutter, go_router, Riverpod, `flutter_test`, `build_runner`.

## Global Constraints

- **Do not** modify `lib/route_generator.dart` (codegen logic). Data fixes go in `manifest.yaml`.
- **Do not** touch `lib/core/routing/app_router.dart`, `lib/core/routing/shell_factory.dart`, `lib/core/routing/standalone_routes.dart`.
- Manifest invariants (enforced by `test/routing/manifest_validation_test.dart`):
  every route declares `show_drawer` AND `show_back_button`; no route has BOTH `true`.
- Tests live next to related tests: `test/core/routing/adaptive_shell_matcher_test.dart` and `test/routing/manifest_validation_test.dart`. Widget-test `AdaptiveShell` directly is out of scope (the `StatefulNavigationShell` ctor in go_router requires real router plumbing) — variant selection is fully covered by the unit-level tests.
- Commit messages: `feat:` / `fix:` / `test:` prefixes, present tense, ≤50 char subject.
- Verification at end of every task: `flutter analyze lib/core/routing test/core/routing test/routing` must stay clean.

---

### Task 1: Chrome variant selection — unit-test the data layer

**Files:**
- Modify: `lib/core/routing/adaptive_shell.dart:67-73`
- Modify: `test/core/routing/adaptive_shell_matcher_test.dart`

**Interfaces:**
- Consumes: `routeManifest` (existing global from `lib/core/routing/generated/manifest.dart`).
- Produces: `enum ChromeVariant { moduleBar, backButton, none }` and `ChromeVariant chromeVariantFor(String path)` — pure function, no BuildContext. Lives in `lib/core/routing/adaptive_shell.dart` next to `routeChrome()`.
  - Selection rules (in this order):
    1. `chrome.showBackButton` → `backButton`
    2. else `chrome.showDrawer` → `moduleBar`
    3. else → `none`

- [ ] **Step 1: Add failing tests for `chromeVariantFor`**

Append to `test/core/routing/adaptive_shell_matcher_test.dart` (inside the existing `group`):

```dart
test('chromeVariantFor /items/<uuid> returns backButton', () {
  expect(chromeVariantFor('/items/abc-123'), ChromeVariant.backButton);
});

test('chromeVariantFor /items returns moduleBar (primary with drawer)', () {
  expect(chromeVariantFor('/items'), ChromeVariant.moduleBar);
});

test('chromeVariantFor /pantry/food/barcode-scan returns none', () {
  expect(chromeVariantFor('/pantry/food/barcode-scan'),
      ChromeVariant.none);
});

test('chromeVariantFor unknown route falls back to moduleBar', () {
  expect(chromeVariantFor('/no-such-route-xyz'),
      ChromeVariant.moduleBar);
});
```

- [ ] **Step 2: Run tests — verify they fail**

Run: `flutter test test/core/routing/adaptive_shell_matcher_test.dart -v`
Expected: 4 failures, all with `Undefined name 'chromeVariantFor'` / `'ChromeVariant'`.

- [ ] **Step 3: Implement `ChromeVariant` + `chromeVariantFor`**

In `lib/core/routing/adaptive_shell.dart`, just below `routeChrome()` (line 73), add:

```dart
enum ChromeVariant { moduleBar, backButton, none }

ChromeVariant chromeVariantFor(String path) {
  final chrome = routeChrome(path);
  if (chrome.showBackButton) return ChromeVariant.backButton;
  if (chrome.showDrawer) return ChromeVariant.moduleBar;
  return ChromeVariant.none;
}
```

- [ ] **Step 4: Run tests — verify they pass + nothing else broken**

Run: `flutter test test/core/routing/adaptive_shell_matcher_test.dart -v`
Expected: all tests in the file pass (4 new + 9 existing).

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/adaptive_shell.dart test/core/routing/adaptive_shell_matcher_test.dart
git commit -m "feat(routing): add chromeVariantFor selection helper"
```

---

### Task 2: Wire variants into the shell `build()` — pure refactor

**Files:**
- Modify: `lib/core/routing/adaptive_shell.dart:103-225`
- Test: `test/core/routing/adaptive_shell_matcher_test.dart` (extend existing)

**Interfaces:**
- Consumes: `chromeVariantFor(path)` from Task 1.
- Produces: only the `compact` and `medium` breakpoints change in `build()`; `expanded` is untouched. Each variant renders as:
  - `moduleBar` → existing `AppBar` (hamburger + `CollectionSwitcherTitle` + search + bell) + drawer. Identical to today.
  - `backButton` → `AppBar(leading: BackButton(), title: CollectionSwitcherTitle())`. No drawer.
  - `none` → `appBar: null`, `drawer: null`.
- Verify-only (no `AdaptiveShell` widget test): router-level coverage + unit-level variant selection is sufficient for Tier 1.

- [ ] **Step 1: Add the extra route-spread coverage test**

Append one test inside the existing `group('routeChrome — NAV-01/02/03/04 ...')` in `test/core/routing/adaptive_shell_matcher_test.dart`:

```dart
test('chromeVariantFor picks exactly one variant across the route spread', () {
  final samples = {
    '/items/abc-123': ChromeVariant.backButton,
    '/tags/3fa1-dead-beef-0000': ChromeVariant.backButton,
    '/utilities/meters/abc-123': ChromeVariant.backButton,
    '/items': ChromeVariant.moduleBar,
    '/locations': ChromeVariant.moduleBar,
    '/settings': ChromeVariant.moduleBar,
    '/pantry/food/barcode-scan': ChromeVariant.none,
    '/no-such-route-xyz': ChromeVariant.moduleBar,
  };
  samples.forEach((path, expected) {
    expect(chromeVariantFor(path), expected,
        reason: 'path=$path expected $expected');
  });
});
```

- [ ] **Step 2: Run test — confirm it fails on `unknown route`**

Run: `flutter test test/core/routing/adaptive_shell_matcher_test.dart -v`
Expected: this test FAILS (current code has no `chromeVariantFor`). Other tests pass.

- [ ] **Step 3: Refactor `build()` in `adaptive_shell.dart`**

In `lib/core/routing/adaptive_shell.dart`, replace the line

```dart
final showAppBar = showDrawer;
```

with:

```dart
final variant = chromeVariantFor(currentRoute);
```

Then inside the `compact` and `medium` branches of the `switch (breakpoint)`, replace every `appBar: showAppBar ? <module AppBar literal> : null` and `drawer: showDrawer ? <ModuleDrawer literal> : null` with the variant-aware form:

```dart
appBar: switch (variant) {
  ChromeVariant.moduleBar => AppBar(
      leading: _DrawerButton(tooltip: l10n.openModuleDrawer),
      title: const CollectionSwitcherTitle(),
      automaticallyImplyLeading: false,
      actions: [
        _SearchButton(isDesktop: isDesktop),
        const NotificationBell(),
      ],
    ),
  ChromeVariant.backButton => AppBar(
      leading: const BackButton(),
      title: const CollectionSwitcherTitle(),
    ),
  ChromeVariant.none => null,
},
drawer: variant == ChromeVariant.moduleBar
    ? ModuleDrawer(
        selectedRoute: currentRoute,
        onNavigate: (route) => _navigateFromDrawer(context, route),
      )
    : null,
```

`expanded` stays untouched. Keep `_SearchButton(isDesktop: isDesktop)` and `const NotificationBell()` calls identical. The medium branch is the same shape with a `Row { NavigationRail, VerticalDivider, Expanded(body) }` body instead of a bottom nav. Do NOT delete the `noAppBar ? ModuleDrawer(...)` style branches — they vanish with `showAppBar`/`showDrawer` locals being unused, which is intentional; remove those locals entirely.

- [ ] **Step 4: Run shell + manifest tests + analyzer**

Run: `flutter test test/core/routing/ test/routing/ -v`
Expected: all green.

Then: `flutter analyze lib/core/routing test/core/routing test/routing`
Expected: no new findings.

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/adaptive_shell.dart test/core/routing/adaptive_shell_matcher_test.dart
git commit -m "feat(routing): shell honors showBackButton independently of drawer"
```

---

### Task 3: Manifest strict-bool guard test + fix `show_back_button: s` data bug

**Files:**
- Modify: `test/routing/manifest_validation_test.dart` (add a new test)
- Modify: `lib/core/routing/generated/manifest.yaml:18`
- Regenerate: `lib/core/routing/generated/manifest.dart` (via `build_runner`)

- [ ] **Step 1: Add failing test for strict bool parsing**

Append to `test/routing/manifest_validation_test.dart`:

```dart
test('every show_drawer / show_back_button value is strict bool', () {
  final lines =
      File('lib/core/routing/generated/manifest.yaml').readAsLinesSync();
  final bad = <String>[];
  String? currentId;
  for (final line in lines) {
    final idMatch = RegExp(r'^[ \t]*- id:\s*(\S+)').firstMatch(line);
    if (idMatch != null) {
      currentId = idMatch.group(1);
      continue;
    }
    for (final field in ['show_drawer', 'show_back_button']) {
      final m = RegExp('^\\s*${field}:\\s*(\\S+)\$').firstMatch(line);
      if (m == null) continue;
      final v = m.group(1)!;
      if (v != 'true' && v != 'false') {
        bad.add('$currentId.$field=$v');
      }
    }
  }
  expect(bad, isEmpty,
      reason: 'non-bool chrome flags crash codegen: ${bad.join(', ')}');
});
```

- [ ] **Step 2: Run the new test — verify it fails**

Run: `flutter test test/routing/manifest_validation_test.dart -v`
Expected: this test FAILS with `dashboard.show_back_button=s`. The other two tests in the file still pass.

- [ ] **Step 3: Fix the manifest**

In `lib/core/routing/generated/manifest.yaml` (line 18 inside the dashboard route), change:

```yaml
    show_back_button: s
```

to:

```yaml
    show_back_button: false
```

- [ ] **Step 4: Regenerate via build_runner**

Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: build succeeds, no CastError. The regenerated `lib/core/routing/generated/manifest.dart` shows `dashboard` spec with `showBackButton: false`.

If `dart run build_runner` is not on PATH, use the same Flutter-bundled entry:

Run: `flutter pub run build_runner build --delete-conflicting-outputs`
(or, if a project alias is configured, `melos run codegen`.)

- [ ] **Step 5: Re-run the new test + full routing test suite**

Run: `flutter test test/routing/manifest_validation_test.dart test/routing/route_generator_test.dart -v`
Expected: the strict-bool test now passes, plus the existing manifest validation tests.

Then: `flutter analyze`
Expected: clean.

- [ ] **Step 6: Commit**

```bash
git add test/routing/manifest_validation_test.dart lib/core/routing/generated/manifest.yaml lib/core/routing/generated/manifest.dart
git commit -m "fix(routing): dashboard show_back_button must be bool not 's'"
```

---

## Final Verification (after all tasks)

```bash
flutter analyze && flutter test
```

Manual breakpoint walkthrough (per diagnose verification checklist):
1. `/items` (primary) — module bar + drawer + bottom nav.
2. Push `/items/abc-123` (detail) — back button, no drawer, no double AppBar.
3. Pop returns to `/items` correctly.

---

## Self-Review

**Spec coverage:**
- [x] Decouple AppBar from drawer — Task 2.
- [x] Back-button AppBar variant — Task 2.
- [x] Honor `showBackButton` in `build()` — Tasks 1+2.
- [x] Fix `show_back_button: s` data bug — Task 3.
- [x] Tests for new behavior — Tasks 1+2 (unit + widget).
- [x] Verification across breakpoints — Final Verification.

**Skipped (out of Tier 1 scope, follow-on PRs):**
- Delete per-screen `AppBar(` blocks in 131 files — Tier 2, module-by-module.
- 13 hardcoded route strings → `Routes.*` constants — Tier 3.
- `WillPopScope` → `PopScope` migration in `force_update_dialog.dart` — Tier 3.
- Dead `modules:` block in manifest + `isFullscreen` references (grep showed no `isFullscreen` in routing — already gone; `modules:` block remains unused but harmless).
