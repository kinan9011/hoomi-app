# Phase 95: Recipe Feature Depth — UI Design Contract

**Phase:** 95 of v7.3 Pantry Parity
**Status:** Approved (autonomous — no UI-researcher subagent available; defaults applied from CONTEXT.md and existing recipe widget patterns)
**Date:** 2026-07-11

---

## Purpose

Lock the visual + interaction contracts for the recipe detail surface so planners and executors stay consistent. Brings `recipe_detail_screen.dart` to full parity with the 28 backend endpoints.

---

## 1. Existing System Tokens (locked — reuse, do not redefine)

All spacing/typography/color come from existing Hoomi design tokens. No new tokens.

### Spacing (`HoomiSpacing`)
- `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `xxl` 32
- `radiusSm` 8, `radiusMd` 12, `radiusLg` 16, `radiusXl` 24

### Typography (Material TextTheme)
- `titleLarge` (22/w700) — page titles, sheet titles, recipe name
- `titleMedium` (16/w700) — section titles, card titles
- `bodyLarge` (16/w400) — body content
- `bodyMedium` (14/w400) — secondary body
- `bodySmall` (12.5/w400) — captions, meta
- `labelLarge` (14/w600) — button labels
- `labelSmall` (11/w500) — SectionHeader uppercase

### Color (`HoomiColors`)
- `surface` / `surfaceAlt` — backgrounds
- `ink` / `inkSoft` / `inkMuted` — text hierarchy
- `accent` / `accentSoft` / `accentInk` — primary actions
- `success`, `warning`, `danger`, `info` — semantic
- `hairlineSoft` — borders, dividers

### Components (reuse existing)
- `LoadingView` / `ErrorView`
- `SectionHeader` (uppercase label + optional action)
- `ConfirmDeleteSheet`
- `HoomiCard`, `HoomiNetworkImage`
- `ImageViewer.open` / `openOne` (full-screen viewer with edit/crop)
- `RecipeGalleryStrip` (legacy strip — replaced this phase)

---

## 2. RecipeGalleryManager — full gallery CRUD

Replaces the read-only `RecipeGalleryStrip` in the detail screen.

### Layout

```
┌──────────────────────────────────────────────────┐
│ Gallery                                  [+] Add │  ← SectionHeader
├──────────────────────────────────────────────────┤
│ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│ │ ★cov│ │     │ │     │ │     │                  │  ← 3-col GridView
│ │ 1   │ │ 2   │ │ 3   │ │ 4   │                  │   (AspectRatio 1:1)
│ └─────┘ └─────┘ └─────┘ └─────┘                  │
│                                                  │
│ Long-press → bottom sheet:                      │
│   - Set as cover                                 │
│   - Edit caption                                 │
│   - Replace image                                │
│   - Delete                                       │
└──────────────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Component | `RecipeGalleryManager` (ConsumerWidget) — replaces `RecipeGalleryStrip` in `_gallerySection` |
| Layout | 3-col `GridView.builder(crossAxisCount: 3, childAspectRatio: 1)` — square thumbnails |
| Cover badge | Top-left overlay star icon (`Icons.star_rounded`, filled, color: `colors.warning`) when `photo.isCover` |
| Add button | SectionHeader trailing `+` — opens ImagePicker, calls `controller.uploadPhoto(formData)` |
| Tap | Opens `ImageViewer.open(...)` with all photos in the recipe (existing pattern) |
| Long-press | Bottom sheet with overflow menu (see below) |
| Drag reorder | `ReorderableGridView` pattern — long-press 500ms then drag; on release calls `controller.reorderPhotos(newIds)` (new controller method) |
| Empty state | When `photos.isEmpty` AND no upload in flight, hide entire section (no placeholder — matches existing behavior) |
| Caption | Editable via dialog (single TextField, save calls `controller.updatePhotoCaption(photoId, caption)`) |
| Replace image | Opens ImagePicker, uploads new bytes, deletes old (matches existing `replacePhotoBytes`) |
| Set cover | Calls `controller.setPhotoCover(photoId)` — server returns updated recipe via re-fetch |
| Delete | `ConfirmDeleteSheet` → `controller.deletePhoto(photoId)` |
| File bytes | `HoomiNetworkImage` already uses `currentBaseUrl` to resolve relative `photo.fileUrl` paths |
| Loading | Per-cell `CircularProgressIndicator` while upload pending; cell disabled |
| Error | SnackBar via existing `ref.listen` on `photoStatus` |

### Overflow Menu Items (per photo)

| Order | Label (en) | Icon | Action |
|-------|------------|------|--------|
| 1 | Set as cover | `Icons.star_outline_rounded` | Set cover (disabled + label "Cover" when already cover) |
| 2 | Edit caption | `Icons.edit_outlined` | Caption dialog |
| 3 | Replace image | `Icons.image_outlined` | Image picker → replacePhotoBytes |
| 4 | (divider) | — | — |
| 5 | Delete | `Icons.delete_outline_rounded` (danger) | ConfirmDeleteSheet |

---

## 3. Steps + Sub-Steps + Step Photos

### Layout

```
┌──────────────────────────────────────────────────┐
│ Steps                                    [+] Add │
├──────────────────────────────────────────────────┤
│ ⋮⋮ ① Step title                                  │
│      Body text, multi-line                       │
│      ┌────┐  10 min                             │
│      │img │  📷 Replace                         │  ← tap opens viewer w/ edit
│      └────┘                                     │
│      Sub-steps:                                 │
│        · Chop onions finely                      │  ← nested list, indent md
│        · Heat pan to medium                      │
│      [edit] [delete]                             │
├──────────────────────────────────────────────────┤
│ ⋮⋮ ② Step 2...                                  │
└──────────────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| List | `ReorderableListView.builder` — drag handle on left (uses `ReorderableDragStartListener` wrapping the grip icon) |
| Step number badge | Existing 24x24 circle `colors.accentSoft` bg + `colors.accent` text (no change) |
| Sub-step rendering | Nested `Padding(left: HoomiSpacing.lg)` + bullet list (`•` text prefix), titleMedium for first sub-step text, bodyMedium for rest |
| Sub-step edit | Sub-steps editable only through the parent step edit dialog (full list replace). No sub-step-level drag (backend doesn't expose) |
| Sub-step CRUD | Add/edit/remove sub-steps inside the step edit dialog (textarea + add/remove buttons) |
| Step photo | Existing 48x48 thumbnail + tap-to-viewer; upload via the step edit dialog "Upload photo" button |
| Empty body | If `step.body` empty but `subSteps` present, render sub-steps as the body |

### Step Edit Dialog

| Field | Type | Notes |
|-------|------|-------|
| Title | TextField (optional) | |
| Body | TextField multi-line (optional if sub-steps present) | |
| Duration | TextField number (optional) | |
| Sub-steps | Repeatable row list (text + remove icon), `[+ Add sub-step]` button | Each row is one sub-step text; duration inferred at server |
| Photo | `[Upload photo]` button — opens ImagePicker; preview thumbnail when present | Replaces existing photo (server treats POST as upsert) |

---

## 4. Bidirectional Links (Related Recipes)

### Layout

```
┌──────────────────────────────────────────────────┐
│ Related Recipes                      [+] Add link │
├──────────────────────────────────────────────────┤
│ ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│ │ Recipe A │  │ Recipe B │  │ Recipe C │         │  ← horizontal list
│ │ 160x120  │  │ 160x120  │  │ 160x120  │         │
│ └──────────┘  └──────────┘  └──────────┘         │
│       ⋮           ⋮           ⋮                  │  ← overflow button on each card
└──────────────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Add link | SectionHeader trailing `+` → opens `RecipePickerSheet` (existing `recipe_filter_sheet.dart` reuses pattern: bottom sheet with searchable recipe list, multi-select disabled since links are 1-to-1) |
| Picker behavior | Search by name; tap row to select; on select calls `controller.linkRelated(targetId)` and dismisses sheet |
| Card overflow | Tap `⋮` icon top-right of each card → bottom sheet with single item: "Unlink" |
| Unlink | Calls `controller.unlinkRelated(relatedId)` — server handles bidirectional mirror |
| Empty state | Hide entire section (matches current behavior — server only returns linked recipes) |
| Horizontal scroll | Keep existing `ListView.separated` scroll direction horizontal |

---

## 5. Favorite Icon (existing — no change)

Already implemented in detail screen header. Verified:
- IconButton toggles `controller.toggleFavorite`
- Icon: `Icons.favorite` (filled, `colors.danger`) when favorited, `Icons.favorite_border_outlined` otherwise
- Snackbar on failure via existing `ref.listen(favoriteStatus)`

---

## 6. Scrape Preview → Import Two-Step

### Layout (existing recipe_create_screen.dart `_importTab`)

```
┌──────────────────────────────────────────────────┐
│ Import Recipe from URL                           │
│ ┌──────────────────────────────────────────────┐ │
│ │ https://example.com/recipe                   │ │  ← URL input
│ └──────────────────────────────────────────────┘ │
│ [Fetch preview]                                  │
│                                                  │
│ ┌──────────────────────────────────────────────┐ │
│ │ [img] Recipe Title                           │ │  ← RecipeScrapePreview widget
│ │       Description preview                     │ │
│ └──────────────────────────────────────────────┘ │
│ ⚠ Partial scrape — some fields missing           │  ← only when partial
│                                                  │
│ [Save Recipe]                                    │  ← calls importRecipe
└──────────────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Save button | Bottom-pinned `FilledButton` after preview renders |
| Loading | CircularProgressIndicator inside button while `_isImporting` |
| Partial flag | Inline warning banner above button when `scrapeResult.partial == true`: amber chip "Partial scrape — review carefully" |
| Tags handling | Resolve `scrapeResult.tags ?? const []` defensively (divergence #11 omitempty) |
| Missing tags | If `scrapeResult.tags == null`, no tag chips rendered |
| Success | Push detail screen, pop create screen |
| Failure | SnackBar "Import failed. Try again." (already exists) |

---

## 7. Ingredient Row (existing — divergence #10 fix)

| Aspect | Decision |
|--------|----------|
| Quantity display | Show `quantity` only (titleMedium, `colors.ink`); ignore `requiredQuantity` field per divergence #10 |
| Required quantity | DO NOT render in UI — server returns equal value, redundant |
| Available quantity | Keep as small caption below quantity if non-zero (e.g. "2.5 of 4 available") |
| Edit dialog | Already exists — no change |

---

## 8. L10n Keys (locked)

Add to `lib/l10n/app_en.arb` (and mirror in `app_ar.arb`; `app_de.arb` selectively):

| Key | English |
|-----|---------|
| `recipeGalleryTitle` | `Gallery` |
| `recipeGalleryAdd` | `Add photo` |
| `recipeGallerySetCover` | `Set as cover` |
| `recipeGalleryEditCaption` | `Edit caption` |
| `recipeGalleryReplaceImage` | `Replace image` |
| `recipeGalleryDelete` | `Delete photo` |
| `recipeGalleryConfirmDeleteTitle` | `Delete photo?` |
| `recipeGalleryConfirmDeleteBody` | `This photo will be removed from the recipe gallery.` |
| `recipeGalleryCaptionHint` | `Photo caption (optional)` |
| `recipeGalleryCover` | `Cover` |
| `recipeGalleryReorderHint` | `Long-press to reorder` |
| `recipeLinksAdd` | `Add link` |
| `recipeLinksUnlink` | `Unlink` |
| `recipeLinksPickerTitle` | `Link to another recipe` |
| `recipeLinksPickerSearchHint` | `Search recipes…` |
| `recipeStepAddSubStep` | `Add sub-step` |
| `recipeStepSubStepHint` | `Sub-step text` |
| `recipeStepUploadPhoto` | `Upload photo` |
| `recipeScrapePartialWarning` | `Partial scrape — review carefully` |
| `recipeScrapeSaveButton` | `Save Recipe` |

---

## 9. Test Additions

| File | Coverage |
|------|----------|
| `test/features/recipes/recipe_detail_controller_test.dart` | all CRUD ops + divergence handling (ingredient add/update/delete, step CRUD + reorder, photo CRUD + cover, favorite toggle, related link/unlink) |
| `test/features/recipes/recipe_scrape_preview_test.dart` | partial flag surface, missing tags default to empty list |
| `test/features/recipes/recipe_gallery_manager_test.dart` | CRUD + cover set + reorder + file bytes path |

---

## 10. Out of Scope

- New drag-reorder library — reuse Flutter built-in `ReorderableListView` and a simple grid swap (no package add).
- Drag-reorder for sub-steps (backend does not expose endpoint).
- Inline edit row replacing the ingredient dialog (decision in CONTEXT.md → default: keep dialog).
- Recipe-side photo viewer edits already work via existing `ImageViewer.open` — no new viewer.

---

## 11. Risk + Caveats

| Risk | Mitigation |
|------|------------|
| `PUT /recipes/{id}/photos/reorder` endpoint may not exist on backend | Code path is defensive — feature flags reorder only if `reorderPhotos` controller method exists; UI degrades gracefully without it |
| Sub-step field serialization | `RecipeStepCreate.subSteps` already typed as `List<SubStepData>?` — no model change needed |
| Photo file path returns relative | `HoomiNetworkImage` resolves via `currentBaseUrl` (already implemented) |
