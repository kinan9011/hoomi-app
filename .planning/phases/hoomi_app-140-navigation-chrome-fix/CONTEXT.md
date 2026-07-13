# Phase 140 — Navigation Chrome Fix: Implementation Context

**Self-discuss mode.** Three concrete bugs, four gray areas, four decisions. No humans consulted.

---

## What is actually broken (confirmed from code)

### Bug A — First-prefix-match returns the wrong spec

`isFullscreen()` and `routeChrome()` in `adaptive_shell.dart:34-52` iterate `routeManifest` and return on the **first** spec where:

```dart
path == spec.path || path.startsWith('${spec.path}/')
```

`routeManifest` is ordered parent-before-child. So `/items/3fa1-abc` hits `/items` (index 1) via `startsWith('/items/')` and returns `fullscreen:true, showDrawer:true, showBackButton:false` — the **parent's** chrome, not the detail's.

### Bug B — `:id` placeholder never matches a resolved URL

`spec.path = '/tags/:id'` → `startsWith('/tags/:id/')` is checked against `/tags/3fa1-abc` → always false. No real URL ever equals `/tags/:id` literally. The spec is a dead letter: it never wins as the primary match.

### Bug C — `fullscreen && show_drawer` interaction suppresses the drawer widget

`adaptive_shell.dart:93-96`:

```dart
final hasOwnHeader = isFullscreen(currentRoute);   // true for /items, /locations, /settings, etc.
final chrome = routeChrome(currentRoute);
final showDrawer  = chrome.showDrawer  && !hasOwnHeader;  // ← always false for fullscreen+drawer routes
final showBackButton = chrome.showBackButton && !hasOwnHeader;
```

Primary routes (`/items`, `/locations`, `/more`, `/settings`, `/pantry`) all have `fullscreen:true, showDrawer:true`. The `&& !hasOwnHeader` zeros `showDrawer`, so `drawer: null` on the Scaffold. These screens cannot open the module drawer at all.

---

## Gray Area 1 — Matching algorithm for parameterized paths

**Question:** How should `/items/3fa1-abc` match against `/items/:id`?

**Options considered:**
- A: Convert `:param` → regex `[^/]+`, compile and match.
- B: Split path by `/`, compare segment-by-segment; `:param` segments are wildcards that match any non-empty, non-`/` string.

**Decision: segment-by-segment (Option B).**

Regex is overkill. The `:param` notation appears only in GoRouter-style path specs. Splitting on `/` mirrors GoRouter's own internal matching logic. No additional package dependency. Easier to unit-test inline.

Implementation sketch:

```dart
bool _specMatches(String specPath, String url) {
  final specSegs = specPath.split('/');
  final urlSegs  = url.split('/');
  if (specSegs.length != urlSegs.length) return false;
  for (var i = 0; i < specSegs.length; i++) {
    if (specSegs[i].startsWith(':')) continue;   // param wildcard
    if (specSegs[i] != urlSegs[i]) return false;
  }
  return true;
}
```

No prefix matching. A URL must have the exact same segment count as the spec.

---

## Gray Area 2 — Most-specific ranking when multiple specs match

**Question:** `/pantry/food/barcode-scan` matches both `/pantry/food/:id` (2 literal + 1 param) and `/pantry/food/barcode-scan` (3 literal). Which wins?

**Decision: highest literal-segment count wins; total segment count as tiebreaker.**

A literal segment is any spec segment that does not start with `:`. More literal segments = less ambiguous = more specific.

Tie example: `/pantry/food/:id/edit` vs `/pantry/food/:id/batches` for URL `/pantry/food/abc/edit` — only one of them matches (the other's last literal segment differs), so no real tie is possible in practice.

Ranking is computed over the full set of matches, then the top-ranked spec is returned. This replaces the "first match wins" early return.

```dart
RouteSpec? _bestMatch(String url) {
  RouteSpec? best;
  int bestLiterals = -1;
  for (final spec in routeManifest) {
    if (!_specMatches(spec.path, url)) continue;
    final literals = spec.path.split('/')
        .where((s) => !s.startsWith(':')).length;
    if (literals > bestLiterals) {
      best = spec;
      bestLiterals = literals;
    }
  }
  return best;
}
```

---

## Gray Area 3 — `fullscreen` semantics and the drawer widget

**Question:** `fullscreen:true` means the screen provides its own AppBar. But primary fullscreen routes also want a drawer. Should we change the manifest flags or the shell logic?

**Analysis:**

`fullscreen` screens (`ItemsListScreen`, `LocationsScreen`, `MoreMenuScreen`, `SettingsScreen`, `FoodDashboardScreen`) render their own AppBar internally. The shell must not add a second AppBar on top. But these screens need to call `Scaffold.of(context).openDrawer()` for the hamburger — and the `drawer:` slot on the shell Scaffold must be non-null for that call to succeed.

The manifest data is **correct**: `fullscreen:true, showDrawer:true` is a valid combination meaning "this screen has its own AppBar AND wants the drawer widget registered." The code is wrong to suppress the drawer based on `fullscreen`.

**Decision: split `showDrawer` into two roles.**

| Variable | Formula | Purpose |
|---|---|---|
| `provideDrawer` | `chrome.showDrawer` | Set `Scaffold.drawer:` regardless of fullscreen |
| `showDrawerButton` | `chrome.showDrawer && !hasOwnHeader` | Shell AppBar leading icon (only when shell owns AppBar) |
| `showBackButton` | `chrome.showBackButton && !hasOwnHeader` | Shell AppBar back icon (unchanged) |
| `showAppBar` | `showDrawerButton \|\| showBackButton` | Whether to render shell AppBar |

No manifest changes needed.

---

## Gray Area 4 — `_popOrGoParent` parent lookup for parameterized routes

**Question:** `_popOrGoParent` at line 296 uses `currentRoute == spec.path` to find the spec (exact string match). For `/items/3fa1-abc` this never matches `/items/:id`. Does this need fixing?

**Analysis:** `GoRouter.canPop()` is checked first. For any detail route that was navigated to, the GoRouter stack should have a parent entry → `canPop()` returns true → `router.pop()` is called → we never reach the manifest fallback. The manifest fallback is a last-resort for cases where the stack is empty (e.g., deep link entry point with no prior navigation).

Still, the fallback is logically incorrect for parameterized routes and could cause subtle bugs (e.g., on cold deep-link to `/items/3fa1-abc` tapping back does nothing — falls through to dashboard instead of `/items`).

**Decision: fix `_popOrGoParent` to use `_bestMatch` for the lookup.**

Replace `currentRoute == spec.path` with `_bestMatch(currentRoute)?.id == spec.id` (or simply call `_bestMatch` and use its `parent` field directly). The `canPop()` fast-path is kept.

---

## What NOT to change

- `manifest.yaml` and `generated/manifest.dart` — the flags are correct. Do not touch.
- The `_popOrGoParent` GoRouter `canPop()` fast path — keep it as the primary branch.
- The expanded (desktop) sidebar layout — it does not use `isFullscreen`/`routeChrome` at all; it renders its own chrome unconditionally.
- Any route or screen file — this phase is pure shell/routing logic.

---

## File change scope

| File | Change |
|---|---|
| `lib/core/routing/adaptive_shell.dart` | Add `_specMatches` + `_bestMatch` helpers; rewrite `isFullscreen` + `routeChrome` to use them; split `showDrawer` into `provideDrawer` + `showDrawerButton`; fix `_popOrGoParent` |

One file changed. No codegen required (no `@freezed` or `@riverpod` edits).

---

## Success check (maps to phase SCs)

| SC | What to verify |
|---|---|
| SC1 | `/tags/3fa1-abc` shows back button; tapping pops to `/tags` |
| SC2 | `/items` (fullscreen+drawer) shows drawer button inside the screen's own AppBar — the shell registers `drawer:` so `Scaffold.of(context).openDrawer()` works |
| SC3 | `/pantry/food/barcode-scan` is not swallowed by `/pantry/food/:id` |
| SC4 | Every primary route shows exactly one of {back, drawer}; every detail route shows back |
