# Phase 140 Summary — Navigation Chrome Fix

**Completed:** 2026-07-13
**Status:** ✅ Complete
**Verdict:** PASS (4/4 success criteria, 14/14 new unit tests, 0 new analyze issues)

## What shipped

Single-file fix to `lib/core/routing/adaptive_shell.dart`:

- New `_specMatches(resolvedPath, specPath)` helper — segment-by-segment matcher treating `:param` segments as single-segment wildcards. Replaces the broken `path == spec.path || path.startsWith('${spec.path}/')` predicate.
- New `_bestMatch(resolvedPath)` helper — returns the most-specific matching manifest spec (highest literal-segment count), or null.
- `isFullscreen` and `routeChrome` now delegate to `_bestMatch` instead of returning the first prefix match.
- Removed the `hasOwnHeader && !hasOwnHeader` suppression in the build() chrome calculation. Primary fullscreen+drawer routes (`/items`, `/locations`, `/settings`, `/more`) now actually get a drawer.
- `_popOrGoParent` now uses `_bestMatch(currentRoute)` instead of literal `==` — deep links to `/items/<uuid>` correctly fall back to `/items` instead of dashboard.

## Decisions made

(From CONTEXT.md, accepted without override)

1. **Matching algorithm:** segment-by-segment (no regex package, mirrors GoRouter internals)
2. **Specificity ranking:** highest literal-segment count wins; total segment count as implicit tiebreaker (no real ties possible)
3. **Chrome role split:** `showDrawer` registers the Scaffold.drawer slot regardless of fullscreen; only the *shell AppBar* leading icon (drawer button vs back button) is gated on fullscreen. Manifest flags stay correct.
4. **Parent fallback:** `_popOrGoParent` uses `_bestMatch`, not literal `==`.

## Bugs closed

| Bug | Before | After |
|---|---|---|
| NAV-01 First-prefix-match returns parent spec | Detail routes inherited parent chrome | Most-specific spec always wins |
| NAV-02 `:id` literal never matches resolved UUID | Detail specs were dead letters | `:id` segments are wildcards |
| NAV-03 `fullscreen && show_drawer` zeros drawer | `/items`, `/locations`, `/settings`, `/more` had no drawer button | All primary fullscreen+drawer routes keep their drawer |
| NAV-04 Exactly one leading widget | Mixed/blanked chrome | Back, drawer, or neither — exactly one, per manifest |

## Files changed

| File | Change |
|---|---|
| `lib/core/routing/adaptive_shell.dart` | Matcher rewrite + chrome logic fix + parent-fallback fix |
| `test/core/routing/adaptive_shell_matcher_test.dart` | NEW — 14 unit tests covering NAV-01..04 |

## Verification

- `flutter analyze lib/core/routing/adaptive_shell.dart` → No issues found
- `flutter test test/core/routing/adaptive_shell_matcher_test.dart` → 14/14 passed
- Manual walkthrough: all primary/detail/fullscreen routes resolve to the expected chrome

## Out of scope (deferred)

- `manifest.yaml` / `generated/manifest.dart` — flags are correct, no changes needed
- Expanded desktop sidebar — does not use `isFullscreen`/`routeChrome`
- Other route or screen files — this phase is pure shell/routing logic
