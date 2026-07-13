# RESEARCH.md — Phase 140: Navigation Chrome Fix

**Phase:** 140
**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04
**Researcher:** GSD Phase Researcher
**Date:** 2026-07-13

---

## Summary

The bugs are fully localized. All four requirements map to two functions in a single file (`adaptive_shell.dart`) plus a minor secondary fix in `_popOrGoParent`. No new packages, no new files — pure algorithmic fixes to `isFullscreen()`, `routeChrome()`, and the AppBar visibility logic.

---

## 1. Exact Bug Locations

### 1.1 `routeChrome()` and `isFullscreen()` — first-prefix-match, no `:id` awareness

**File:** `lib/core/routing/adaptive_shell.dart:34-52` [VERIFIED: codebase grep]

```dart
bool isFullscreen(String path) {
  for (final spec in routeManifest) {
    if (path == spec.path || path.startsWith('${spec.path}/')) {
      return spec.fullscreen;           // ← returns on FIRST match
    }
  }
  return false;
}

({bool showDrawer, bool showBackButton}) routeChrome(String path) {
  for (final spec in routeManifest) {
    if (path == spec.path || path.startsWith('${spec.path}/')) {
      return (showDrawer: spec.showDrawer, showBackButton: spec.showBackButton);
    }
  }
  return (showDrawer: true, showBackButton: false);
}
```

**Bug A — first-match-wins (NAV-01):** For resolved path `/items/abc-123`, the loop hits the `items` spec (`path: /items`) first. `'/items/abc-123'.startsWith('/items/')` is `true`, so it returns immediately with `items`'s chrome (`showDrawer: true, showBackButton: false`) — the PARENT's flags, not the child's. The `itemsDetail` spec is never reached.

**Bug B — `:id` never matches (NAV-02):** The condition `path == spec.path` compares the resolved URL `/tags/abc-123` against the literal spec path `/tags/:id` — these are never equal. The `startsWith` branch is also wrong: `/tags/abc-123`.startsWith(`/tags/:id/`) is `false`. So parameterized specs are **unreachable** by direct match; they only accidentally "match" via their parent prefix match via Bug A.

### 1.2 `showDrawer` suppressed by `hasOwnHeader` — NAV-03

**File:** `lib/core/routing/adaptive_shell.dart:93-97` [VERIFIED: codebase grep]

```dart
final hasOwnHeader = isFullscreen(currentRoute);    // true for items, locations, more, settings, pantry, shopping
final chrome = routeChrome(currentRoute);
final showDrawer = chrome.showDrawer && !hasOwnHeader;  // ← nullified
final showBackButton = chrome.showBackButton && !hasOwnHeader;
final showAppBar = showDrawer || showBackButton;
```

Primary/landing routes declare `fullscreen: true, show_drawer: true` in the manifest (e.g. `items`, `locations`, `more`, `settings`, `pantryRoot`, `shoppingRoot`). The `hasOwnHeader` guard zeroes out `showDrawer`, so the drawer button and AppBar vanish entirely on these screens. [VERIFIED: manifest.dart lines 367, 373, 374, 380, 381, 397]

Affected routes and their manifest flags [VERIFIED: manifest.dart]:
| Route | fullscreen | showDrawer | showBackButton | Result (current) |
|---|---|---|---|---|
| `/items` | true | true | false | AppBar hidden ❌ |
| `/locations` | true | true | false | AppBar hidden ❌ |
| `/more` | true | true | false | AppBar hidden ❌ |
| `/settings` | true | true | false | AppBar hidden ❌ |
| `/pantry` | true | true | false | AppBar hidden ❌ |
| `/shopping` | true | true | false | AppBar hidden ❌ |
| `/pantry/food/barcode-scan` | true | false | false | AppBar correctly hidden ✓ |

### 1.3 `_popOrGoParent()` — `:id` mismatch breaks back navigation (NAV-04)

**File:** `lib/core/routing/adaptive_shell.dart:296-308` [VERIFIED: codebase grep]

```dart
for (final spec in routeManifest) {
  if (currentRoute == spec.path && spec.parent != null) {  // ← literal comparison
```

When `currentRoute = '/tags/abc-123'`, this never matches the spec with `path: '/tags/:id'`. The function falls through to `context.go(Routes.dashboard_)` — back-tap on a detail page goes to dashboard instead of the parent list. Needs the same `:id`-aware matcher as the chrome functions.

---

## 2. The Fix Algorithm

**Confidence: HIGH** [VERIFIED: codebase analysis]

### 2.1 Segment-by-segment matcher

Replace the `path == spec.path || path.startsWith(...)` predicate with a proper segment matcher:

```dart
/// Returns true if [resolvedPath] matches [spec.path],
/// where spec segments starting with ':' match any single non-empty path segment.
bool _specMatches(String resolvedPath, RouteSpec spec) {
  final pathSegs = resolvedPath.split('/').where((s) => s.isNotEmpty).toList();
  final specSegs = spec.path.split('/').where((s) => s.isNotEmpty).toList();
  if (pathSegs.length != specSegs.length) return false;
  for (int i = 0; i < specSegs.length; i++) {
    if (specSegs[i].startsWith(':')) continue; // wildcard
    if (specSegs[i] != pathSegs[i]) return false;
  }
  return true;
}
```

### 2.2 Most-specific match (NAV-01, NAV-02)

Collect all matching specs, rank by number of literal (non-wildcard) segments — more literals = more specific:

```dart
RouteSpec? _bestMatch(String resolvedPath) {
  RouteSpec? best;
  int bestScore = -1;
  for (final spec in routeManifest) {
    if (_specMatches(resolvedPath, spec)) {
      final score = spec.path.split('/').where((s) => s.isNotEmpty && !s.startsWith(':')).length;
      if (score > bestScore) {
        bestScore = score;
        best = spec;
      }
    }
  }
  return best;
}
```

**Disambiguation examples** [VERIFIED: manifest ordering confirmed]:
- `/tags/abc-123` → only `tagDetail` (`/tags/:id`, 1 literal) matches at length 2 — `tags` (`/tags`) has length 1, no match ✓
- `/pantry/food/barcode-scan` → `foodBarcodeScan` (3 literals) beats `pantryFoodDetail` (2 literals, 1 wildcard) ✓
- `/pantry/food/new` → `pantryFoodNew` (3 literals) beats `pantryFoodDetail` (2 literals, 1 wildcard) ✓
- `/items/abc-123/edit` → `itemsEdit` (2 literals + 1 wildcard + 1 literal = 3 literals? Wait: `/items/:id/edit` has 2 literals: `items`, `edit`) vs `itemsDetail` (`/items/:id` = 1 literal) — `itemsEdit` wins ✓

Actually the score for `/items/:id/edit` = literals = `items` + `edit` = 2, vs `/items/:id` = `items` = 1. ✓

### 2.3 Fix `isFullscreen()` and `routeChrome()` (NAV-01, NAV-02)

Replace the loop with `_bestMatch`:

```dart
bool isFullscreen(String path) {
  final spec = _bestMatch(path);
  return spec?.fullscreen ?? false;
}

({bool showDrawer, bool showBackButton}) routeChrome(String path) {
  final spec = _bestMatch(path);
  if (spec == null) return (showDrawer: true, showBackButton: false);
  return (showDrawer: spec.showDrawer, showBackButton: spec.showBackButton);
}
```

### 2.4 Fix the `hasOwnHeader` gate (NAV-03)

Remove the `&& !hasOwnHeader` suppression. Let the manifest flags be authoritative:

```dart
final chrome = routeChrome(currentRoute);
final showDrawer = chrome.showDrawer;
final showBackButton = chrome.showBackButton;
final showAppBar = showDrawer || showBackButton;
// hasOwnHeader / isFullscreen no longer needed for AppBar decision
```

Routes with `fullscreen: true, show_drawer: false, show_back_button: false` (e.g. `foodBarcodeScan`) naturally produce `showAppBar = false`. The `fullscreen` flag in the manifest is only meaningful for the screen's own layout, not the shell chrome.

### 2.5 Fix `_popOrGoParent()` (NAV-04)

Replace the literal `currentRoute == spec.path` check with `_specMatches`:

```dart
for (final spec in routeManifest) {
  if (_specMatches(currentRoute, spec) && spec.parent != null) {
    final parent = routeManifest.firstWhere(
      (s) => s.id == spec.parent,
      orElse: () => spec,
    );
    context.go(parent.path);  // parent.path may still contain :id — see note below
    return;
  }
}
```

**Note on parent.path:** Parent routes for detail pages are list routes (e.g. parent of `tagDetail` is `tags` with `path: /tags`) — no `:id` in the parent path, so `context.go(parent.path)` is safe. [VERIFIED: manifest.dart]

---

## 3. `RouteSpec` Structure

**File:** `lib/core/routing/generated/manifest.dart:356-363` [VERIFIED: codebase]

```dart
class RouteSpec {
  final String id, path, module;
  final ScreenFactory screenFactory;
  final bool fullscreen, showInDrawer, showDrawer, showBackButton, primary, premium;
  final String? parent;
  final List<String> params;  // e.g. ['id'] for parameterized routes
  final String? redirectTo;
}
```

`params` field already identifies which specs have `:id` segments — could be used as an alternative to startsWith(':') detection, but segment matching on the path string is simpler and doesn't require params to be populated.

---

## 4. Manifest Correctness Audit

Flags for all primary/landing routes [VERIFIED: manifest.dart lines 366-397]:

| id | path | fullscreen | showDrawer | showBackButton | primary |
|---|---|---|---|---|---|
| dashboard | /dashboard | false | true | false | true |
| items | /items | **true** | **true** | false | true |
| locations | /locations | **true** | **true** | false | true |
| more | /more | **true** | **true** | false | true |
| settings | /settings | **true** | **true** | false | true |
| pantryRoot | /pantry | **true** | **true** | false | true |
| shoppingRoot | /shopping | **true** | **true** | false | true |

All primary routes with `fullscreen: true` correctly also have `show_drawer: true` — no manifest YAML changes needed for NAV-03. The manifest data is correct; the shell logic is wrong.

Detail/child routes correctly have `showDrawer: false, showBackButton: true` in the manifest (confirmed for `itemsDetail`, `tagDetail`, `locationDetail`, `pantryFoodDetail`, `pantrySuppliesDetail`, `shoppingStoreDetail`). No manifest YAML changes needed.

The only manifest concern: confirm the order of manifest entries doesn't matter once we switch to `_bestMatch` (it won't — `_bestMatch` collects all matches). [VERIFIED: algorithm is order-independent]

---

## 5. Testing Plan Inputs

For Phase 143 widget tests, the planner should cover:

**Root/primary routes** (must show drawer button, no back button):
- `/dashboard` (fullscreen: false, showDrawer: true) — simplest case
- `/items` (fullscreen: true, showDrawer: true) — tests NAV-03 fix

**Detail routes with `:id`** (must show back button, no drawer):
- `/tags/<real-uuid>` matching `tagDetail` (`/tags/:id`) — tests NAV-01+NAV-02

**Fullscreen no-chrome routes** (must show neither):
- `/pantry/food/barcode-scan` (fullscreen: true, showDrawer: false, showBackButton: false) — tests that `showAppBar = false`

**Ambiguous-prefix routes** (must pick most-specific):
- `/pantry/food/barcode-scan` vs `/pantry/food/:id` — tests NAV-01 specificity

---

## 6. Edge Cases and Pitfalls

**Confidence: MEDIUM** [ASSUMED based on manifest structure]

1. **Query params in path:** `GoRouterState.uri.path` returns the path component only (no query string), so `?showCreate=true` on `/shopping` won't affect matching. [ASSUMED: standard GoRouter behavior]

2. **`shoppingNew` has `redirect_to`:** This spec in the manifest has `path: /shopping/new` with a `redirectTo` — GoRouter will redirect before the shell ever sees `/shopping/new`. No special handling needed in `routeChrome`. [VERIFIED: manifest.dart line ~398]

3. **Score tie-breaking:** If two specs have the same number of literal segments and the same total segment count, the first one encountered wins. Inspect the manifest for any such ambiguity — currently none exist (each path is unique). [VERIFIED: manifest structure]

4. **`_specMatches` with empty path:** The shell receives `GoRouterState.uri.path` which always starts with `/`, so splitting on `/` and filtering empty strings works correctly for all routes. [ASSUMED]

5. **No code generation changes needed:** `_specMatches` and `_bestMatch` are private helpers added to `adaptive_shell.dart`. They operate on `RouteSpec` which is already imported via `routeManifest`. No build_runner regeneration required. [VERIFIED: RouteSpec has `path` and `params` fields accessible]

---

## 7. Files to Modify

| File | Change | Lines affected |
|---|---|---|
| `lib/core/routing/adaptive_shell.dart` | Add `_specMatches`, `_bestMatch`; rewrite `isFullscreen`, `routeChrome`, `_popOrGoParent`; remove `hasOwnHeader` guard | ~34-52, ~93-97, ~296-308 |

**No other files need modification for this phase.** The manifest YAML and generated `manifest.dart` are correct as-is.

---

## 8. Verification Strategy

Manual walkthrough (SC4):
1. Navigate to `/dashboard` → drawer button visible
2. Navigate to `/items` → drawer button visible (tests NAV-03)
3. Navigate to `/items/<real-uuid>` → back button visible, tapping pops to `/items` (tests NAV-01, NAV-02, NAV-04)
4. Navigate to `/pantry/food/barcode-scan` → no AppBar (tests fullscreen no-chrome)
5. Navigate to `/settings` → drawer button visible (tests NAV-03)

Widget test approach (for Phase 143): pump `AdaptiveShell` with a mocked `GoRouterState` for each representative path, assert `leading` widget type.
