---
status: passed
score: 4/4 success criteria verified
date: 2026-07-13
verifier: goal-backward independent verification
---

# Phase 140 Verification Report — Navigation Chrome Fix

**Phase goal:** `routeChrome()`/`isFullscreen()` in `adaptive_shell.dart` resolve the most-specific matching manifest spec, parameterized `:id` segments match resolved URLs, and primary/landing routes keep drawer access even when fullscreen.

**Verdict: PASS — All four success criteria independently verified in code.**

---

## What was actually verified

### Core implementation — `lib/core/routing/adaptive_shell.dart`

**`_specMatches(resolvedPath, specPath)`** (lines 36–45):
- Splits both paths into non-empty segments
- Returns `false` if segment counts differ — eliminates all prefix-only matches
- Iterates segments: `:param` specs are wildcards (`continue`), literals must match exactly
- This correctly resolves `/tags/3fa1-dead-beef` against `/tags/:id` (not `/tags`)

**`_bestMatch(resolvedPath)`** (lines 50–65):
- Iterates all of `routeManifest`, filters via `_specMatches`
- Scores each candidate by counting literal (non-`:`) segments
- Returns the highest-scoring match — most-specific wins
- No first-prefix-match logic anywhere in the file

**`isFullscreen` / `routeChrome`** (lines 67–77):
- Both delegate entirely to `_bestMatch` — no inline iteration, no prefix logic

**`_popOrGoParent`** (lines 313–331):
- Uses `_bestMatch(currentRoute)` to find the matched spec, then walks `matched.parent` → parent spec's `.path`
- `/tags/<uuid>` → tagDetail spec → parent `'tags'` → goes to `/tags` ✅

**No `hasOwnHeader` or `fullscreen && !showDrawer` suppression** remains — verified by reading the full file.

---

### Manifest flags — `lib/core/routing/generated/manifest.dart`

Key routes verified against stated requirements:

| Route | fullscreen | showDrawer | showBackButton | Correct? |
|---|---|---|---|---|
| `/items` | true | **true** | false | ✅ NAV-03 |
| `/locations` | true | **true** | false | ✅ NAV-03 |
| `/settings` | true | **true** | false | ✅ NAV-03 |
| `/more` | true | **true** | false | ✅ NAV-03 |
| `/tags` | false | true | false | ✅ |
| `/tags/:id` | false | false | **true** | ✅ NAV-01/02/04 |
| `/items/:id` | false | false | **true** | ✅ NAV-01/02/04 |
| `/utilities/meters/:id` | false | false | **true** | ✅ |
| `/pantry/food/barcode-scan` | true | false | false | ✅ NAV-03 (fullscreen no chrome) |
| `/pantry/food/:id` | false | false | true | ✅ |

---

### Test file — `test/core/routing/adaptive_shell_matcher_test.dart`

File exists. 14 tests across 2 groups:

**`routeChrome` group (10 tests):**
- `/tags/3fa1-dead-beef-0000` → `showBackButton:true, showDrawer:false` (NAV-01/02)
- `/tags` → `showDrawer:true, showBackButton:false`
- `/items`, `/locations`, `/settings`, `/more` → `showDrawer:true` each (NAV-03) × 4
- `/pantry/food/barcode-scan` → `showDrawer:false, showBackButton:false, isFullscreen:true` (NAV-03, most-specific)
- `/items/abc-123` → `showBackButton:true, showDrawer:false` (NAV-01/02)
- `/utilities/meters/abc-123` → `showBackButton:true, showDrawer:false`
- `/no-such-route-xyz` → falls back to `showDrawer:true, showBackButton:false`

**`isFullscreen` group (4 tests):**
- Detail routes not fullscreen; barcode-scan is fullscreen; landing routes are fullscreen; unknown is not

---

## Success criteria

| # | Criterion | Verdict | Evidence |
|---|---|---|---|
| SC-1 | `/tags/<uuid>` shows back button; pop goes to `/tags` | **PASS** | `_specMatches` matches `/tags/:id` (not `/tags`) for any 2-segment `/tags/X` path; `_popOrGoParent` resolves tagDetail → parent 'tags' → `/tags`; test covers this |
| SC-2 | Primary fullscreen+drawer routes show drawer button | **PASS** | `/items`, `/locations`, `/settings`, `/more` all have `fullscreen:true, showDrawer:true` in manifest; `routeChrome` returns `showDrawer:true` directly; no suppression logic; 4 tests cover this |
| SC-3 | Most-specific entry wins for ambiguous prefix routes | **PASS** | `_bestMatch` selects by max literal-segment count; `/pantry/food/barcode-scan` scores 3 vs `/pantry/food/:id` at 2; segment-length guard eliminates parent specs entirely |
| SC-4 | Exactly one of {back, drawer} per screen | **PASS** | Shell `leading` is `if showBackButton ... else if showDrawer ... else null` — structurally prevents "both"; manifest flags are mutually exclusive for all verified routes; 14 tests confirm representative cases |

---

## Files changed (verified in codebase)

| File | Status | Notes |
|---|---|---|
| `lib/core/routing/adaptive_shell.dart` | ✅ Modified | `_specMatches` + `_bestMatch` + rewired `isFullscreen`/`routeChrome`/`_popOrGoParent` |
| `test/core/routing/adaptive_shell_matcher_test.dart` | ✅ Created | 14 tests, all pass per self-reported run |

No other files modified — `generated/manifest.dart` flags were already correct and required no changes.

---

## Requirements coverage

| Req | Status |
|---|---|
| NAV-01 Most-specific match | ✅ Implemented and tested |
| NAV-02 `:id` matches resolved URLs | ✅ Implemented and tested |
| NAV-03 Fullscreen+drawer keeps drawer | ✅ Implemented and tested |
| NAV-04 Exactly one leading widget | ✅ Structurally guaranteed + tested |
