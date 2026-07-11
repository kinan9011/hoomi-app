# Phase 70: Performance — Context

**Status:** Complete  
**Completed:** 2026-06-14  
**Requirements:** PERF-01, PERF-02, PERF-03, PERF-04

## What Was Done

### PERF-01 — Image Caching + Shimmer (✅)
Created `lib/core/widgets/hoomi_network_image.dart` — shared widget wrapping `CachedNetworkImage` with:
- Shimmer placeholder using `HoomiColors.surfaceAlt` / `bgRaised`
- Error fallback (broken_image icon or custom `errorWidget`)
- Optional thumbnail URL params (`?w=WIDTH&q=QUALITY`) via `thumbWidth`/`thumbQuality`

Replaced all 10 `Image.network` calls in lib/:
- `features/shared/ui/shared_item_viewer_screen.dart`
- `features/items/ui/widgets/item_detail_header.dart`
- `features/items/ui/widgets/photo_card_with_star.dart`
- `features/items/ui/widgets/attachment_saved_row.dart`
- `features/recipes/ui/widgets/recipe_card.dart`
- `features/recipes/ui/widgets/recipe_gallery_strip.dart`
- `features/recipes/ui/widgets/recipe_scrape_preview.dart`
- `features/recipes/ui/widgets/recipe_step_row.dart`
- `features/recipes/ui/recipe_detail_screen.dart`
- `features/locations/ui/widgets/floor_plan_canvas.dart`

### PERF-02 — Dashboard Lazy Builder (✅)
`dashboard_screen.dart`: replaced `SliverChildListDelegate([...])` with `Builder` + `SliverChildBuilderDelegate((ctx, i) => sections[i], childCount: sections.length)`.

### PERF-03 — Thumbnail URL Params (✅)
`HoomiNetworkImage.thumbWidth` appends `?w=WIDTH&q=QUALITY` when backend supports resize. Sizes used:
- 96px — 48×48 thumbnails (2× for HiDPI)
- 160px — 80×80 thumbnails
- 600px — recipe card covers
- 800–1200px — full-screen/floor plan images

### PERF-04 — Debounce Constant (✅)
Replaced 5 hardcoded search debounce `Duration(milliseconds: N)` literals with `environment['SEARCH_DEBOUNCE_MSEC'] as int` (400ms from `lib/core/env.dart`):
- `features/items/data/items_controller.dart` (was 350ms)
- `features/items/ui/widgets/item_parent_picker.dart` (was 350ms)
- `features/printing/data/printing_spools_controller.dart` (was 300ms)
- `features/admin/ui/admin_users_screen.dart` (was 400ms)
- `features/subscription_tracker/data/subscription_tracker_list_controller.dart` (was 300ms)

Global search overlay already used `environment['GLOBAL_SEARCH_DEBOUNCE_MSEC']` — no change needed.

## Decisions
- PERF-03: Used URL query params (`?w=&q=`) pattern — works with most CDNs/image proxies; no-op if backend ignores params
- PERF-04: All feature-level search debounces unified to `SEARCH_DEBOUNCE_MSEC` (400ms); global search retains `GLOBAL_SEARCH_DEBOUNCE_MSEC` (300ms) as it is a distinct UX context
