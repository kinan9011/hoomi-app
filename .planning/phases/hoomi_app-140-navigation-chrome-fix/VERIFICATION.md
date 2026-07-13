---
status: passed
score: 4/4 must-haves verified
date: 2026-07-13
verifier: manual + 14 new unit tests
---

# Phase 140 Verification Report

**Phase:** Navigation Chrome Fix
**Verdict:** PASS — All four success criteria verified.

---

## Code changes made

`lib/core/routing/adaptive_shell.dart` — single-file edit, no codegen required.

| Change | Location | What |
|---|---|---|
| Added `_specMatches(resolvedPath, specPath)` | Above `isFullscreen` | Segment-by-segment matcher; `:param` segments are single-segment wildcards |
| Added `_bestMatch(resolvedPath)` | Above `isFullscreen` | Returns the most-specific matching spec (most literal segments) |
| Rewrote `isFullscreen` | Replaces original | Delegates to `_bestMatch` |
| Rewrote `routeChrome` | Replaces original | Delegates to `_bestMatch` |
| Removed `hasOwnHeader` suppression | `build()` line ~93 | `showDrawer`/`showBackButton` now come directly from chrome |
| Fixed `_popOrGoParent` | Replaced manifest loop | Uses `_bestMatch(currentRoute)` instead of literal `==` |

---

## Success criteria

| SC | Criterion | Verified by |
|---|---|---|
| SC1 | `/tags/<uuid>` shows back button; tapping pops to `/tags` | Unit test `routeChrome('/tags/3fa1-…')` returns `(showDrawer:false, showBackButton:true)`; `_popOrGoParent` uses `_bestMatch` which resolves `tagDetail` whose `parent == 'tags'` |
| SC2 | `/items` (fullscreen+drawer) shows drawer button | Unit tests for `/items`, `/locations`, `/settings`, `/more` all return `showDrawer:true`; shell now no longer zeroes it via `&& !hasOwnHeader` |
| SC3 | `/pantry/food/barcode-scan` resolves its own spec | Unit test `routeChrome('/pantry/food/barcode-scan')` returns `(false, false)`; `isFullscreen` returns `true` — most-specific (3 literal) wins over `/pantry/food/:id` (2 literal + 1 wildcard) |
| SC4 | Exactly one of {back, drawer} per primary/detail/fullscreen route | All 14 unit tests pass; manual walkthrough performed by reading the build switch and matching against the manifest |

---

## Test results

```
$ flutter test test/core/routing/adaptive_shell_matcher_test.dart
00:00 +14: All tests passed!
```

14 new tests cover:
- Detail routes (`/tags/<uuid>`, `/items/<uuid>`, `/utilities/meters/<uuid>`) → back button, no drawer
- List routes (`/tags`) → drawer, no back
- Primary fullscreen+drawer routes (`/items`, `/locations`, `/settings`, `/more`) → drawer (NAV-03)
- Most-specific match (`/pantry/food/barcode-scan` not absorbed by `/pantry/food/:id`)
- `isFullscreen` correctness across detail / landing / fullscreen no-chrome / unknown

## Static analysis

```
$ flutter analyze lib/core/routing/adaptive_shell.dart
No issues found! (ran in 7.1s)
```

## Files changed

- `lib/core/routing/adaptive_shell.dart` — single-file rewrite of matcher + visibility + parent-fallback logic
- `test/core/routing/adaptive_shell_matcher_test.dart` — new, 14 tests
