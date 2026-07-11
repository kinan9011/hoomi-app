# Phase 95: Recipe Feature Depth - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Depends on:** Phase 94

<domain>
## Phase Boundary

Bring the Recipe feature surface to full parity with the 28 backend endpoints exposed by the Hoomi Pantry module. Currently `recipe_detail_screen.dart` shows ingredients + steps read-only; gallery / step-photo / favorite / links / ingredients CRUD / two-step scrape→import are missing.

</domain>

<decisions>
## Implementation Decisions

### Recipe gallery
- New `RecipeGalleryManager` widget on detail screen: grid view + cover badge
- CRUD: upload (multipart), update caption (PUT /recipes/photos/{photoId}), delete, set-cover (PUT /photos/{photoId}/cover), reorder (PUT /recipes/{id}/photos/reorder)
- File serve: `GET /v1/recipes/photos/{photoId}/file` returns image bytes — resolve via Dio `responseType: ResponseType.bytes` + `currentBaseUrl` (divergence #12: relative path)
- First-upload auto-cover behavior handled server-side; client just calls and trusts the next GET response

### Steps + sub-steps + step photos
- New `RecipeStepList` widget with ordered list, add/edit/delete, drag-to-reorder (PUT /recipes/{id}/steps/reorder)
- Sub-steps rendered nested under parent step
- Step photo CRUD: POST/GET/DELETE /recipes/steps/{stepId}/photo (multipart upload, bytes serve)
- Reorder on the parent step level only (sub-step reorder not exposed by backend)

### Favorite toggle
- Add favorite icon button to detail screen header; calls PATCH /recipes/{id}/favorite
- Surface favorite state in `RecipeOut.isFavorite` (already in model)

### Bidirectional links
- New "Linked recipes" section on detail; add link opens item picker; remove link from card overflow menu
- Calls POST/DELETE /recipes/{id}/links/{targetId}
- Mirror appears on target recipe automatically (server-side bidirectional)

### Ingredient CRUD UI
- Inline edit row in detail: name, quantity, unit, optional, food/supplies link picker
- Auto-link by name when saved with no explicit link (server handles, divergence-tolerant client)
- Handle divergence #10: `requiredQuantity` is always equal to `quantity` — UI displays `quantity` only, ignores `requiredQuantity`

### Scrape → import two-step
- `recipe_scrape_preview.dart` already shows preview; add "Save recipe" button at bottom
- Save action calls `POST /v1/recipes/import` (not `POST /v1/recipes` directly — preserves source URL + image)
- Resolve `tags ?? []` defensively (divergence #11: tags field is `omitempty`)
- Show two-step state in UI: scrape preview → reviewing edits → saving → done

### Test additions
- `test/features/recipes/recipe_detail_controller_test.dart` (new): all CRUD operations + divergence handling
- `test/features/recipes/recipe_scrape_preview_test.dart` (new): partial flag, missing tags default
- `test/features/recipes/recipe_gallery_test.dart` (new): CRUD + cover set + reorder + file bytes

### Claude's Discretion
- Drag-reorder UX library choice (default: existing reorderable list patterns elsewhere in app)
- Whether to split step CRUD into a separate screen vs inline — default: inline

</decisions>

