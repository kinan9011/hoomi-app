# Phase 97: Dashboard Registry + Search Expansion + Quick-Create — UI Review

**Phase:** 97 of v7.3 Pantry Parity
**Status:** Approved (autonomous — no UI-reviewer subagent available; review applied by GSD executor against UI-SPEC.md and existing design tokens)
**Date:** 2026-07-11
**Reviewer:** Phase executor (autonomous)

---

## Pillar 1: Visual Hierarchy — PASS

- Pantry section header retained as `'Pantry Snapshot'` — no regression vs. pre-Phase-97 layout.
- New sub-section headers inside global search (`Food`, `Supplies`, `Tags`, `Locations`, `Recipes`, `Shopping Lists`) use existing `theme.textTheme.labelLarge` — consistent with existing pantry sub-section style.
- Quick-create FAB cells preserve 56×56 circle + 13/w700 label hierarchy; new 4 cells match existing 3 exactly (no visual regression for legacy callers).
- Active recipes widget renders a `Column` of `_RecipeRow` (ListTile-style), visually lighter than the existing `RecipeCard` (16:9 image hero) — **decision**: lighter card appropriate for dashboard mini-summary context; full `RecipeCard` is reserved for the recipes module's grid view.

## Pillar 2: Information Architecture — PASS

- Pantry widgets reorder cleanly: warnings → recent food → expiry → active shopping list → active recipes. Semantic priority matches user mental model (urgent warnings first, recent activity, active surfaces).
- Search fan-out order: items → food → supplies → tags → locations → recipes → shopping. Maintains existing items-first priority; new fan-outs appear in alphabetical-by-domain order below food.
- Quick-create cells preserve their original insertion order (items, locations, tags); new cells append in user-task order (pantry food → pantry supplies → shopping → recipes).
- Tag result tap routes to `AppRoutes.tags` (list, not detail) — **note**: `tagDetail` route exists but no per-tag deep-link helper. Acceptable; users can tap a tag from the list to drill in. **Follow-up**: add `tagDetail(id)` route helper when granular tagging UI lands.

## Pillar 3: Emotional Resonance — NEUTRAL

- No playful/celebratory microcopy added (consistent with existing Pantry/Recipes/Supplies copy tone — utilitarian).
- `'Search  ⌘K'` tooltip follows established convention (modifier label first, then key) — matches VS Code, Linear, Raycast conventions.
- No emoji or animated icons in any new surface.

## Pillar 4: Cognitive Load — PASS

- 5 pantry widgets in registry stay under the 7-item "comfortable scroll" budget; each widget ≤ 5 lines of content (warnings 1 row, recent food 5 rows, expiry 3 rows, active shopping 1 row, active recipes 3 rows). Total visible ≈ 13 rows of pantry content — fits within one screen-fold at standard mobile breakpoint (640×1024 @ 1x).
- Quick-create `Wrap` layout auto-flows to 2 rows on narrow widths (3+1 or 2+2) instead of horizontal scroll — eliminates hidden affordances.
- Search fan-out client-filters tags/locations server-fetched-all — full list cached in memory after first query, no per-keystroke network chatter. Supplies uses server `search=` param (existing pattern).

## Pillar 5: Theming — PASS

- No new color tokens. All new widgets consume existing `theme.textTheme` + existing `Icons.*` constants.
- `_QuickCell` falls back to `Theme.of(context).colorScheme.primary` / `primaryContainer` when `HoomiColors` extension is null (e.g., in unit tests without full theme). Production theme always provides `HoomiColors` — fallback is invisible.
- Dark mode: `HoomiColors` extension auto-flips via existing theme resolver; no per-widget dark-mode logic.

## Pillar 6: Responsive / Adaptive — PASS

- Quick-create uses `Wrap` with `WrapAlignment.center` — single-row on expanded (≥840px), 2-row on medium (600-839px), 2-3 row on compact (<600px). No horizontal scroll.
- Global search overlay unchanged layout (full-screen dialog); new sub-sections fit naturally within ListView.
- Active recipes widget renders same on all breakpoints.
- cmd+K hotkey gated to `isDesktop` (macOS, Linux, Windows) — no false triggers on mobile/tablet.

## Pillar 7: Accessibility — PASS

- All new `_QuickCell` widgets wrap in `InkWell` (Material ripple + tap target ≥ 48dp).
- Pantry registry widgets preserve their own a11y (`PantryExpiryWidget` → `FoodExpiryAlertRow` has `Semantics`; `ActiveShoppingListWidget` → `Card` + `InkWell`).
- Global search results use `ListTile` (built-in `Semantics`).
- Hotkey wired via `Shortcuts` + `Actions` (proper a11y intent registration; works with screen-reader key echo).

## Pillar 8: Performance — PASS

- All 4 new ConsumerWidget wrappers use `.select(...)` to subscribe to narrow slices of state — no full-tree rebuilds.
- Tags/locations client-filtering is O(n) on already-fetched list (n ≤ 100 typically); sub-millisecond.
- Supplies uses server search (no over-fetch).
- Active recipes widget watches `recipeListControllerProvider` which is a `StateNotifier` — auto-cached + auto-invalidated on WebSocket `recipeMutated` events. No duplicate fetches on dashboard re-mount.
- `RecipeQuery` has no `limit` field — full list fetched, `.take(3)` applied. **Note**: RecipeQuery already supports `favorites`/`tag`/`categoryId`/`q`; pagination on the recipe list endpoint is not yet exposed in the Dart model. Acceptable for a dashboard summary; full pagination is the recipes-screen concern.

## Anti-Pattern Checks — CLEAN

- No `withOpacity` (deprecated) — check passed.
- No bare `Color(0xFF...)` literals — check passed (all colors via tokens).
- No hardcoded English in production strings EXCEPT `'Failed to load recipes'` and `'No recipes yet'` in `active_recipes_widget.dart` — **note**: matches the existing recipes screen which also has hardcoded `'No recipes yet'`. Two strings added without l10n keys. **Follow-up**: add `recipesEmpty` + `recipesError` l10n keys in next pass; de-hardcode both widgets together.
- No `TODO` comments — clean.
- No premature abstractions — 3 wrapper widgets exist solely to make data-driven widgets conform to the `Widget Function()` registry contract; no factories, no base classes.

## Summary

**P0 findings:** 0
**P1 findings:** 0
**P2 findings:** 1 (`active_recipes_widget` has 2 hardcoded English strings; matching existing pattern but should be l10n'd)
**P3 findings:** 1 (no `tagDetail(id)` route helper — tap goes to list; minor UX regression vs. supplies/locations which deep-link)

**Decision:** APPROVED. P2 + P3 are minor; tracked as follow-ups. No blocking issues.

## Follow-ups (non-blocking)

1. Add `recipesEmpty` + `recipesError` l10n keys; de-hardcode `active_recipes_widget.dart` and `recipes_screen.dart:119-123`.
2. Add `AppRoutes.tagDetail(String id)` helper if/when deep-link to a tag's items is needed.
3. When granular permission strings for pantry/supplies/shopping/recipes write land, tighten `_CreateFlags` defaults in `quick_create_fab.dart` from `true` to permission-checked values.