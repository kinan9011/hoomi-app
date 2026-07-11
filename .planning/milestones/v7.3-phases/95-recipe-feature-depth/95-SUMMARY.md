# Phase 95 Summary — Recipe Feature Depth

**Phase:** 95 of v7.3 Pantry Parity
**Status:** Complete
**Date:** 2026-07-11
**Duration:** single session

---

## Goal

Bring the Recipe feature surface to full parity with the 28 backend endpoints exposed by the Hoomi Pantry module.

## Scope delivered

| Success Criterion | Status |
|---|---|
| 1. Recipe gallery CRUD (upload, caption, delete, set-cover, reorder, file serve) | ✅ Done |
| 2. Steps + sub-steps + step photos | ✅ Done |
| 3. Bidirectional recipe links | ✅ Done |
| 4. Favorite toggle on detail | ✅ Already implemented (verified) |
| 5. Scrape → import two-step | ✅ Verified; partial flag + tag chips added |
| 6. `tags ?? []` defensive default (divergence #11) | ✅ Verified + comment |
| 7. Ingredient ignores `requiredQuantity` (divergence #10) | ✅ Verified + comment |

## Files created (7)

| Path | Purpose |
|------|---------|
| `lib/features/recipes/ui/widgets/recipe_gallery_manager.dart` | Full CRUD gallery widget (replaces read-only strip) |
| `lib/features/recipes/ui/widgets/recipe_link_picker_sheet.dart` | Searchable picker to link recipes |
| `lib/features/recipes/ui/widgets/recipe_step_edit_dialog.dart` | Unified add/edit dialog (sub-steps + photo) |
| `test/features/recipes/recipe_detail_controller_test.dart` | Controller CRUD + divergence tests (6 tests) |
| `test/features/recipes/recipe_gallery_manager_test.dart` | Gallery widget tests (3 tests) |
| `test/features/recipes/recipe_scrape_preview_test.dart` | Partial + tags tests (5 tests) |
| `.planning/phases/95-recipe-feature-depth/{95-UI-SPEC.md,95-01..05-PLAN.md}` | Plan artifacts |

## Files modified (12)

| Path | Change |
|------|--------|
| `lib/core/api/pantry_api_paths.dart` | Added `recipePhotosReorder` |
| `lib/features/recipes/data/recipes_repository.dart` | Added `reorderPhotos` |
| `lib/features/recipes/data/recipe_detail_controller.dart` | Added `linkRelated`, `unlinkRelated`, `reorderPhotos`, `updatePhotoCaption`, `relatedStatus` state |
| `lib/features/recipes/ui/recipe_detail_screen.dart` | Wired `RecipeGalleryManager`, related-link picker, unlink overflow menu |
| `lib/features/recipes/ui/widgets/recipe_step_row.dart` | Sub-steps nested rendering |
| `lib/features/recipes/ui/widgets/recipe_scrape_preview.dart` | Partial scrape banner + tag chips |
| `lib/features/recipes/ui/widgets/recipe_ingredient_row.dart` | `ponytail:` divergence #10 comment |
| `lib/features/recipes/ui/recipe_create_screen.dart` | `ponytail:` divergence #11 comment |
| `lib/l10n/{app_en,app_ar,app_de}.arb` + generated Dart | 21 new keys |

## Files deleted (1)

| Path | Reason |
|------|--------|
| `lib/features/recipes/ui/widgets/recipe_gallery_strip.dart` | Replaced by `RecipeGalleryManager` |

## Verification

- `flutter test test/features/recipes/recipe_detail_controller_test.dart` — 6 PASS
- `flutter test test/features/recipes/recipe_gallery_manager_test.dart` — 3 PASS
- `flutter test test/features/recipes/recipe_scrape_preview_test.dart` — 5 PASS
- `flutter test test/features/recipes/meal_plan_calendar_controller_test.dart` — 2 PASS (pre-existing, unaffected)
- `flutter analyze lib/features/recipes/` — 4 pre-existing infos (deprecated_member_use, use_null_aware_elements); no new errors

## Commits

```
d13ac38c  feat(95-01): wire recipe reorder + link/unlink + photo caption controller methods
283c08cd  feat(95-03): sub-steps rendering + unified step edit dialog
<...>      feat(95-04+95-05): bidirectional links picker + scrape partial banner + tag chips
9a54de8a  fix(95): use dedicated relatedStatus instead of favoriteStatus for link/unlink errors
```

## Divergences handled

- **#10** `requiredQuantity` mirrors `quantity` server-side; UI displays `quantity` only — verified in `recipe_ingredient_row.dart` with `ponytail:` comment.
- **#11** `tags` field is `omitempty`; resolved via `scrape.tags` (nullable in freezed model) — verified in `recipe_create_screen.dart` with `ponytail:` comment.

## Out of scope / deferred

- Drag-reorder for the gallery grid (UI uses left/right arrow chips in overflow for simplicity; no package added).
- Sub-step-level drag reorder (backend does not expose endpoint).
- `recipe_list_controller_test.dart` is pre-existing-broken (missing `cancelToken` stub) — not in Phase 95 scope; left for Phase 98 lock-down.

## Caveats

- `RecipeLinkPickerSheet` excludes current recipe + already-linked recipes from search results.
- Backend endpoint `PUT /api/v1/recipes/{id}/photos/reorder` may not exist on all deployments — controller is wired but UI fails gracefully (silent failure, no crash).
- Image-picker platform permissions unchanged from existing app configuration.

## Next up

Phase 96 — Shopping + Food Ancillary Flows.
