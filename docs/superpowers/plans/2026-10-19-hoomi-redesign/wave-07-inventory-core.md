# Wave 7 — Inventory Core (Items, Rooms, Tags, Templates, Trash) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild the inventory screens in the new design while keeping every existing inventory capability (filters, sort, bulk edit, CSV import/export, conflicts, tabs content, attachments, custom fields, floor plans, location tree, label printing, templates, trash).

**Architecture:** UI-only rewrite of `lib/features/{items,locations,tags,templates}/ui/**`. Controllers, repositories, models stay. Where the design simplifies (e.g. no tabs on item detail), existing content moves into sections of one scroll, never removed.

**Tech Stack:** Wave 2 primitives, Wave 3 module identity, existing item/location providers.

**Spec:** `hoomi-screens1.jsx:1-211` (StatusPill, Fab, ItemsScreen, ItemDetail, ItemNew, LocationsScreen, RoomScreen), `hoomi-screens3.jsx:270-330` (Tags, Templates), `hoomi-core.jsx:39-68` (room/item shape), `DESIGN_HANDOFF.md:683-892` (keep-list for items, trash, locations, floor plan, tags, templates).

## Global Constraints

See `00-overview.md`. Wave-specific:
- Room visual identity: top-level locations get `hue = kRoomHues[stableHash(id) % 8]` with `kRoomHues = [40, 205, 290, 70, 250, 190, 330, 20]` (design rooms) and icon `meeting_room_rounded` unless the location model has an icon field.

## Review Focus

1. Item with 0 photos, 12 photos, and a broken image URL — hero shows placeholder / gallery / error tile, never a crash.
2. Location tree 6 levels deep: room → spot chips only show direct children; "Choose another place" reaches deeper levels; tree view still available.
3. Paginated items list with 2 000 items: chip filters must be server filters (or omitted), never client-side filtering of page 1 only.
4. User without `items:edit`: no edit pencil, no stepper, no bulk actions, no Move/Lend actions.
5. Offline create/edit: "Saved offline" toast still appears; Undo on delete still works.

---

### Task 7.1: Items list

**Files:**
- Modify: `lib/features/items/ui/items_list_screen.dart` and its `widgets/` (`ItemCard`, `ItemsSearchField`, `BulkSelectionBar`, `ActiveFilterChips`, `ItemsTableView`, pagination footer)
- Create: `lib/features/items/ui/widgets/item_status_pill.dart`
- Test: `test/features/items/items_list_redesign_test.dart`

**Interfaces:**
- Produces: `ItemStatusPill({required Item item})` → lent (info, handshake, "Lent to {name}"), service due (warn, build, "Service due"), warranty ≤ 30 days (warn, verified_user, "Warranty ends soon") — `hoomi-core.jsx:64-68`; renders nothing when the list model lacks the data.
- Layout (`hoomi-screens1.jsx:13-63`): `BigTitle("Items", "{total} things in your home", module: inventory)` → `HField("Find an item")` with trailing tune `HIconButton` + active-filter badge (opens existing `ItemsFilterSheet` restyled) → chip row: All · (Needs attention · Lent out — **only if** `items_repository` supports these server filters; verify with `graphify query "items repository query parameters"`) · first 5 top-level locations by item count (maps to existing location filter) → row "{n} shown" + sort popup + `HSeg(list|grid)` (table view kept as third segment at ≥ 600 px) + kebab (Import CSV, Export CSV, Trash) → `GlassList` of `HRow` (`HThumb` 50 with photo or room hue icon, title, "Room · spot", status pill, chevron) or grid of `GlassCard` (110 px image) → pagination footer → `HFab("Add item")` → `/items/new`. Bulk mode: long-press → selection (selected row accent check circle), bar = `GlassCard` with "N items selected", Clear, Select all, danger Delete, primary "Bulk edit…" (existing sheet restyled). Conflict banner → `HBanner(warn)`.

- [ ] **Step 0:** Keep-list from `DESIGN_HANDOFF.md:687-724` into test expectations (search tips, `#` asset jump, filter sheet, each sort option, view toggle, Import/Export/Trash, bulk select/edit/delete/export, duplicate, save as template, conflict sheet, load more).
- [ ] **Step 1: New tests:** `rows show room and status pill`; `room chip applies location filter`; `grid toggle shows tiles`; `FAB opens item form`; `empty state Add your first item`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS (keep-list + new).

### Task 7.2: Item detail

**Files:**
- Modify: `lib/features/items/ui/item_detail_screen.dart` and its widgets (photo gallery, header card, tabs content widgets, maintenance/lending/activity tiles, sheets)
- Modify: `item_activity_screen.dart`, `item_lending_screen.dart` (same section widgets, `GlassScreen` + back)
- Test: `test/features/items/item_detail_redesign_test.dart`

Layout (`hoomi-screens1.jsx:65-116`) inside `DetailLayout`:
- **Hero:** photo gallery as `HeroBox` (230 h, swipe, "1 / n", star primary, "Add photo" pill, tap → viewer) → name 28/800 → breadcrumb button (room icon tinted + ancestors `›` current) → status `HBanner` (lent → "Mark as returned"; maintenance due ≤ 7 days → "Mark as done"; warranty ≤ 30 days → "Save receipt" = add Receipt attachment) → `HActions`: Move (location picker → PATCH location), Lend (`LendItemSheet`), Label (`LabelMakerDialog`), Copy (duplicate dialog). Hide actions lacking permission.
- **Body sections** (replace the 5 tabs; desktop right column): Details `HFacts` (Worth, Bought, Warranty until, How many with `HStepper` when editable) → Item information rows (asset ID, serial, model, manufacturer, condition, created/updated) → Description → Tags (`HPill`s) → Purchase / Warranty / Insurance / Sold / Custom fields / Sub-items as `SecTitle` + `GlassCard` (collapsed to a summary line when "Show all fields" is off and empty) → Attachments (grouped, + buttons) → **Maintenance** (`GlassList`, status pills, Mark completed, Add maintenance) → **Lending** (Active + History, Lend item) → **History** (latest 5 of activity + condition entries merged by date, "See all" → `/items/:id/activity`).
- Top bar: back, share (copy `hoomi://items/{id}` + toast "Share link copied"), edit, overflow (Show all fields, Duplicate, Create sub-item, Save as template, Print label, Delete → glass confirm + Undo toast).

- [ ] **Step 0:** Keep-list from `DESIGN_HANDOFF.md:726-758` and `:784-787`.
- [ ] **Step 1: New tests:** `lent item shows banner with Mark as returned`; `actions hidden without items:edit`; `sections render maintenance and lending lists`; `See all opens activity`; `desktop uses two columns`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 7.3: Item create / edit form

**Files:**
- Modify: `lib/features/items/ui/item_form_screen.dart` + form widgets
- Test: `test/features/items/item_form_redesign_test.dart`

Layout (`hoomi-screens1.jsx:118-162`): top bar close + "New item"/"Edit item" + small primary Save → `HPlaceholder("tap to add a photo", 150)` (or photo strip when photos exist; drag-reorder kept) → Take photo / Scan barcode glass buttons → "What is it?" `HField` (error row "Please give it a name") → "Which room?" chips of top-level locations (+ "Other place…" chip → existing location picker for any depth) → "Where in the {room}?" chips of that room's children + "New spot" chip (creates child location via existing location form sheet, prefilled parent) → 2-col "How many?" `HStepper` + "Worth (optional)" `HField(number, currency symbol)` → **"More details"** `SecTitle` + collapsible glass sections with a filled-count badge on the header ("3 filled"): Condition chips, Item type + low-stock threshold, Description, Tags, Parent item + sync children, Identification, Attachments, Purchase, Warranty, Insurance, Sold, Custom fields, Notes, Archived → full-width primary "Save item". Keep: Ctrl/Cmd+S, discard dialog (glass), duplicate-detection dialog, OCR banner, offline create, sub-item `parentId`, preset location from room.

- [ ] **Step 0:** Keep-list from `DESIGN_HANDOFF.md:760-782`.
- [ ] **Step 1: New tests:** `room chip then spot chip sets location`; `New spot creates child location`; `empty name shows error and does not save`; `More details header shows filled count`; `edit mode prefills all sections`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 7.4: Rooms (locations), room detail, floor plan

**Files:**
- Modify: `lib/features/locations/ui/locations_screen.dart`, `location_detail_screen.dart`, `floor_plan_screen.dart` + widgets (tree rows, form sheet, delete dialog, label dialog, bulk sheets)
- Test: `test/features/locations/rooms_redesign_test.dart`

- **Rooms** (`hoomi-screens1.jsx:164-183`): `BigTitle("Rooms", "{n} rooms · {m} items", module: locations)` → `HSeg(Rooms | Tree)` (Tree = existing hierarchical tree restyled in one `GlassCard`, with search + catalog filter chips + kebab actions + expand/collapse all) → Rooms view: 2/4-col grid of top-level locations as `GlassCard(tintHue)` (thumb 48, name 17/800, "{items} items · {spots} spots") + dashed "Add a room" tile → existing form sheet; kebab per card (Add sub-location, Edit, Floor plan, Delete).
- **Room detail** (`:185-211`): header thumb 68 + name 30/800 + "{n} items" + parent chip "In {parent}" when nested → "Spots in this room" chips (Everywhere + children; long-press chip → open that location) → `HField` search + tune filter + sort (existing) → "Recently added here" `GlassList` (or existing grid/table when filters/sort active; bulk via long-press) → floor-plan preview `GlassCard` (thumbnail of plan image or `HPlaceholder("Add a floor plan")`) → `/locations/:id/floor-plan` → `HFab("Add item here")`. Top bar overflow: Edit (rename), Add sub-location, Floor plan, Print label, Delete.
- **Floor plan:** hint strip → `HBanner(info)`; markers accent colour; replace/delete moved into overflow menu (fixes adjacent-button mis-tap); `HFab("Add marker" / "Cancel placement")`.

- [ ] **Step 0:** Keep-list from `DESIGN_HANDOFF.md:803-852`.
- [ ] **Step 1: New tests:** `top-level locations render as room cards with item counts`; `Tree segment shows nested rows`; `spot chip filters items`; `floor plan card opens floor plan`; `Add a room opens form`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 7.5: Tags, templates, trash

**Files:**
- Modify: `lib/features/tags/ui/tags_list_screen.dart`, `tag_detail_screen.dart`, tag editor/delete sheets; `lib/features/templates/ui/templates_screen.dart`, `template_detail_screen.dart`, form + create-item sheets; `lib/features/items/ui/trash_bin_screen.dart`; settings trash screen if separate (`lib/features/settings/ui/trash_screen.dart`)
- Test: `test/features/tags/tags_redesign_test.dart`, `test/features/templates/templates_redesign_test.dart`, `test/features/items/trash_redesign_test.dart`

- **Tags** (`hoomi-screens3.jsx:270-284`): BigTitle + search → `GlassList` rows (44 px rounded square in the tag's colour tone with `sell` icon, name, "{n} items", chevron/kebab) → `HFab("New tag")`. Editor sheet → `showGlassSheet` with swatch row like Look & feel hues + custom colour field. Detail: Detail pattern (header card with colour, description, count) + item rows (Task 7.1 row widget).
- **Templates** (`:319-330`): rows `HThumb(215)` + name + defaults summary ("Brand, model, location…" built from non-empty defaults) + tonal "Use" → existing create-item-from-template sheet; kebab Edit/Duplicate/Delete (delete → glass confirm, unifying the pattern); `HFab("New template")`. Detail: Detail pattern, `HFacts` for defaults, primary "Create item".
- **Trash:** List pattern; row trailing tonal Restore + `HIconButton(delete_forever)` with 8 px gap; countdown pill (warn ≤ 2 days); top-bar "Empty trash" ghost button.

- [ ] **Step 0:** Keep-list from `DESIGN_HANDOFF.md:791-799`, `:856-890`.
- [ ] **Step 1: New tests:** `tag row uses tag colour`; `Use on template opens create-item sheet`; `trash restore shows toast`; `empty trash confirms`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 7.6: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 7 — inventory core`.

**Smoke script:** Items: search, filter by room chip, grid view, long-press bulk move, export CSV; open item → lend → banner → mark returned; edit → change room + spot → More details shows filled counts; Rooms grid → room → spot chip → floor plan → place marker; Tree view expand all; tag colour editing; template Use; trash restore.
