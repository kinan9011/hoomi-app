# Phase 140 Plan: Navigation Chrome Fix

**Phase goal:** Fix `routeChrome()`/`isFullscreen()` in `adaptive_shell.dart` so chrome resolves via most-specific manifest spec, parameterized `:id` segments match real URLs, primary fullscreen routes keep their drawer, and `_popOrGoParent` uses the corrected matcher.

**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04
**Files changed:** `lib/core/routing/adaptive_shell.dart` only — no codegen required.
**Depends on:** Nothing (first v7.6 phase).

---

## Execution waves

```
Wave 1: Task A — matcher helpers + rewrite isFullscreen/routeChrome (NAV-01, NAV-02)
Wave 2: Task B — fix AppBar/drawer logic + _popOrGoParent + verification (NAV-03, NAV-04)
```

Wave 2 depends on Wave 1 (the new helpers must exist before the logic fixes use them).

---

## Task A — Add `_specMatches` + `_bestMatch` helpers; rewrite `isFullscreen` + `routeChrome`

**Wave:** 1
**Requirements:** NAV-01, NAV-02

### Context

`adaptive_shell.dart:34-52` has two functions that iterate `routeManifest` with a broken predicate:

```dart
path == spec.path || path.startsWith('${spec.path}/')
```

This causes Bug A (first-prefix-match returns parent's spec) and Bug B (`:id` literal never matches a resolved UUID). Both functions must be replaced with a most-specific-match algorithm.

### What to do

**Step 1 — Add two private top-level helpers** immediately above `isFullscreen` (before line 34):

```dart
/// Returns true if [resolvedPath] matches [specPath],
/// treating spec segments that start with ':' as single-segment wildcards.
bool _specMatches(String resolvedPath, String specPath) {
  final urlSegs  = resolvedPath.split('/').where((s) => s.isNotEmpty).toList();
  final specSegs = specPath.split('/').where((s) => s.isNotEmpty).toList();
  if (urlSegs.length != specSegs.length) return false;
  for (int i = 0; i < specSegs.length; i++) {
    if (specSegs[i].startsWith(':')) continue; // wildcard — matches any segment
    if (specSegs[i] != urlSegs[i]) return false;
  }
  return true;
}

/// Returns the most-specific manifest spec for [resolvedPath], or null if none
/// match. "Most specific" = most literal (non-wildcard) segments.
RouteSpec? _bestMatch(String resolvedPath) {
  RouteSpec? best;
  int bestScore = -1;
  for (final spec in routeManifest) {
    if (!_specMatches(resolvedPath, spec.path)) continue;
    final score = spec.path
        .split('/')
        .where((s) => s.isNotEmpty && !s.startsWith(':'))
        .length;
    if (score > bestScore) {
      bestScore = score;
      best = spec;
    }
  }
  return best;
}
```

**Step 2 — Replace `isFullscreen` (lines 34-41):**

```dart
bool isFullscreen(String path) {
  return _bestMatch(path)?.fullscreen ?? false;
}
```

**Step 3 — Replace `routeChrome` (lines 43-52):**

```dart
/// Returns the chrome configuration for [path] from the manifest.
/// Falls back to "drawer + no back button" for unknown routes.
({bool showDrawer, bool showBackButton}) routeChrome(String path) {
  final spec = _bestMatch(path);
  if (spec == null) return (showDrawer: true, showBackButton: false);
  return (showDrawer: spec.showDrawer, showBackButton: spec.showBackButton);
}
```

### Done when

- `_specMatches('/tags/abc-123', '/tags/:id')` returns `true`
- `_specMatches('/tags/abc-123', '/tags')` returns `false` (different segment count)
- `_bestMatch('/pantry/food/barcode-scan')` returns the `foodBarcodeScan` spec (3 literals), not `pantryFoodDetail` (2 literals + 1 wildcard)
- `isFullscreen` and `routeChrome` compile with no errors (`flutter analyze` on the file passes)

---

## Task B — Fix AppBar/drawer visibility + `_popOrGoParent`; verify

**Wave:** 2
**Requirements:** NAV-03, NAV-04
**Depends on:** Task A (uses `_bestMatch`)

### Context

**NAV-03 bug (lines 93-96):**

```dart
final hasOwnHeader = isFullscreen(currentRoute);        // true for /items, /locations, /settings …
final chrome       = routeChrome(currentRoute);
final showDrawer   = chrome.showDrawer && !hasOwnHeader; // ← zeroed for fullscreen+drawer routes
final showBackButton = chrome.showBackButton && !hasOwnHeader;
```

Primary/landing routes declare `fullscreen:true, show_drawer:true`. The `&& !hasOwnHeader` suppresses `showDrawer`, so the module drawer becomes unreachable. The manifest data is correct; the shell logic is wrong.

**NAV-04 bug (lines 296-298):**

```dart
for (final spec in routeManifest) {
  if (currentRoute == spec.path && spec.parent != null) { // ← literal, never matches :id paths
```

Cold deep-link to `/tags/abc-123` → literal never matches `/tags/:id` → falls through to dashboard.

### What to do

**Step 1 — Fix the visibility block (lines 93-97).**

Remove `hasOwnHeader` / `isFullscreen` from the AppBar decision. Replace the 4-line block with:

```dart
final chrome = routeChrome(currentRoute);
final showDrawer     = chrome.showDrawer;
final showBackButton = chrome.showBackButton;
final showAppBar     = showDrawer || showBackButton;
```

The `hasOwnHeader` variable and the `isFullscreen(currentRoute)` call on line 93 are no longer needed here — delete them. (Note: `isFullscreen` is still used elsewhere in the file if at all — confirm. If the only call was this one, the function is still exported for tests; do not delete it.)

**Step 2 — Fix `_popOrGoParent` (lines 296-308).**

Replace the `currentRoute == spec.path` literal with `_specMatches`:

```dart
void _popOrGoParent(BuildContext context, String currentRoute) {
  final router = GoRouter.of(context);
  if (router.canPop()) {
    router.pop();
    return;
  }
  // No stack: find the parent route via the manifest using param-aware matching.
  final matched = _bestMatch(currentRoute);
  if (matched != null && matched.parent != null) {
    final parent = routeManifest.firstWhere(
      (s) => s.id == matched.parent,
      orElse: () => matched,
    );
    context.go(parent.path);
    return;
  }
  context.go(Routes.dashboard_);
}
```

**Step 3 — Run `flutter analyze`.**

```bash
flutter analyze --no-fatal-infos 2>&1 | tail -20
```

Confirm the error count has not increased from the pre-phase baseline (127 errors per STATE.md). Fix any new errors introduced by the edits before proceeding.

**Step 4 — Manual walkthrough verification.**

Run the app on a device/simulator. Navigate each route below and record the observed `leading` widget:

| Route | Expected leading | Pass? |
|---|---|---|
| `/dashboard` | Drawer button | |
| `/items` | Drawer button (NAV-03: fullscreen+drawer) | |
| `/locations` | Drawer button (NAV-03) | |
| `/settings` | Drawer button (NAV-03) | |
| `/items/<real-uuid>` | Back button (NAV-01, NAV-02) — tapping pops to `/items` | |
| `/pantry/food/barcode-scan` | No AppBar at all | |

If all rows pass, the phase is complete.

### Done when

- `flutter analyze` reports no new errors vs. baseline
- All 6 rows in the walkthrough table pass
- In particular: `/items` shows a drawer button (not a blank AppBar), and `/items/<uuid>` shows a back button (not a drawer button)
- `_popOrGoParent` on a cold deep-link to a detail route navigates to the parent list, not dashboard

---

## Acceptance criteria (phase level)

| SC | Criterion |
|---|---|
| SC1 | Navigating to `/tags/<real-uuid>` shows a back button; tapping pops to `/tags` |
| SC2 | `/items` (fullscreen+drawer) shows the drawer button — the shell's `Scaffold.drawer:` is non-null so `Scaffold.of(context).openDrawer()` works from inside the screen |
| SC3 | `/pantry/food/barcode-scan` is resolved by its own spec (fullscreen, no chrome), not absorbed by `/pantry/food/:id` |
| SC4 | Every primary route shows exactly one of {back button, drawer button}; every detail route shows back; fullscreen no-chrome routes show neither |

---

## Out of scope

- `manifest.yaml` and `generated/manifest.dart` — do not touch; the flags are correct
- Any screen or feature file — pure shell/routing change only
- Desktop expanded sidebar — does not use `isFullscreen`/`routeChrome`; leave untouched
- Code generation — not required (no `@freezed` or `@riverpod` edits)
