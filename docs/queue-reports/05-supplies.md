# 05 — Supplies module audit (`lib/features/supplies`)

Date: 2026-10-13. All changes are uncommitted. Backend (`/home/kinan/Other/Develope/Hoomi-Test/hoomi`) was only read. Backend gaps are filed as tasks SUP1–SUP9 in `.planning/BACKEND-HANDOFF-realtime.md`.

## Bugs found and fixed

### Contract drift with the backend (`models/supplies_models.dart`)
1. **Restock always failed.** `PATCH /supplies/items/{id}/restock` strictly decodes `{"quantity": int}`. The app also sent `notes` (and sometimes `purchaseDate`), so the backend refused every restock, from both the list and the detail screen. Restock and consume now send `{"quantity"}` only.
2. **Prices were off by 100×.** The backend stores prices as int64 cents. The batch form sent typed values like `12.5` (rejected by the int64 decoder) or `12` (stored as 12 cents, shown as €0.12), and prefilled edits with the raw cents. Prices are now converted at the JSON boundary (cents ⇄ currency units, `0` means "no price"), like the food module. Display no longer divides by 100.
3. **Fractional quantities were sent.** Quantities are Go `int`, and `2.0` or `2.5` was rejected. Whole values now go out as ints, and every supplies quantity input (batch sheet, restock sheet, consume stepper, list restock) accepts whole numbers only.
4. **Every edit cleared the item's category.** The edit form read `categoryId`, which the API never returns (it returns a `category` object only). The PUT then sent `categoryId: null`, which clears the category. The form now uses `category.id`.
5. **Every edit wiped the barcode.** The item PUT replaces all fields and the app never sent `barcode`. The stored barcode is now sent back.
6. **Search hid matches.** The query sent both `name` and `search`; the backend ANDs them, so description and category matches were dropped. Only `search` is sent now. Search also runs on the server (debounced 350 ms) instead of filtering only the 25 loaded rows.
7. **Batches had no expiry date.** The backend supports `expiryDate` per batch, and the list sorts and badges by expiry, but the app had no way to set it. The batch models now carry `expiryDate` (and `consumedAt`), and the shared batch sheet shows the expiry field for supplies.

### State and sync
8. **Stale data after every write.** The read cache was cache-first and nothing ever refreshed it. Examples: a new category did not appear, a batch edit showed the old values, and a restocked detail showed old stock. The cache also keyed list rows by the cancel token's hash, so it wrote a new row on every call and never read any of them back. The cache is now **network-first**: it is served when offline or when the server is unreachable or returns 5xx, and 404, auth and validation errors still surface. List keys are stable.
9. **Screens did not update each other.** Changing stock or deleting on the detail screen left the list stale. Category changes did not reach item labels. A household (group) switch kept the old household's supplies. New `data/supplies_sync.dart` (`suppliesDataRevisionProvider` + `watchSuppliesDataChanges`) reloads the list, detail and categories on: a local write, a `supplies.mutation` WebSocket event, or a group switch. The list keeps its search, filters and sort while it reloads.
10. **"Clear filters", "All categories" and the filter sheet's Reset did nothing.** `applyFilters` treated `null` as "keep current", so a category or location filter could never be removed. Filters are now replaced exactly.
11. **Load more duplicated rows** after a delete, because the offset window shifted. Rows already shown are now skipped.
12. **Restock, consume or batch writes were reported as failed when only the reload failed.** A retry then restocked or consumed twice. The write's result is now reported on its own.

### Screens
13. **Detail screen was blank on phones (< 420 dp).** The stacked Restock/Consume bar used a max-height `Column` inside `bottomNavigationBar`, which took the whole screen and left the body 0 dp tall. The old test file even noted this as a "pre-existing quirk". Fixed with `mainAxisSize.min`. A regression test fails without the fix: I checked this by reverting it temporarily.
14. **"Add batch" opened the restock flow.** The batch header and empty state now open a real batch form (POST batch: quantity, price, expiry, purchase date, batch/lot number, manufacturer, notes). "Restock" opens a quantity-only sheet titled "Add stock", which matches the endpoint (it inherits the last price).
15. **Silent failures.** Deleting an item or a batch gave no feedback on failure. Batch add/edit/restock errors showed a snackbar hidden under the modal sheet and closed nothing. Failed batch writes now keep the sheet open with the user's input and show an inline error. Delete failures show a snackbar.
16. **Edit route broke on reload or deep link.** `/pantry/supplies/:id/edit` depended on `extra` and opened an empty *create* form without it. The screen now loads the item by id, with loading and error states.
17. **Duplicate category names caused a generic 500.** The category form now rejects an existing name (case-insensitive, ignoring the category being edited) before sending. A duplicate item name (409) now shows "A supply with this name already exists." instead of a generic error. Category save errors show inside the form, not under it.

## UI/UX and user journey improvements
- **Opening stock on create.** New optional "Starting quantity" field sends `firstBatch`, so a new supply can be stocked without creating it first and then opening detail → Restock. Edit mode shows a short hint about where stock is changed.
- Clear split between **Restock** (fast, quantity only) and **Add batch** (full details including expiry). Titles: "Add stock" / "Add batch" (the old label "Add restock" was confusing).
- Removed the orphaned `SuppliesBatchesScreen` (1 343 lines) and its controller. No screen linked to it, and the detail screen already lists, edits and deletes batches. The `/pantry/supplies/:id/batches` path still works and opens the detail screen. Also removed the never-mounted stats strip and its provider (≈ 120 lines).
- List edit now uses the edit route, so the URL, back behaviour and reload work.

### Layout widths, localization, themes, accessibility
- **Layout widths.** List-card metadata (category, location, status labels) was fixed-width or unflexed text that overflowed narrow phones. It now wraps and ellipsizes. The list toolbar switches to the stacked layout at large text sizes on any width (wide rows overflowed at 2× text). The category form buttons stack at large text sizes.
- **Accessibility.** List rows now announce the item name, not only the stock amount.
- **Localization.** 7 new keys and 2 reworded keys, all in EN/DE/AR. German uses the informal register already used in the app. RTL is checked in tests (Arabic layouts run with `TextDirection.rtl` and the dark theme).

## Tests performed and results

| Command | Result |
|---|---|
| Baseline before changes: `flutter test -j 2 test/features/supplies test/core/pantry test/integration/phase162_tier1_cache_rollout_test.dart` | 46 passed, 0 failed |
| `flutter test -j 2 test/features/supplies` | **55 passed, 0 failed** |
| Wider regression: `flutter test -j 2 test/features/supplies test/core/pantry test/integration/phase162_tier1_cache_rollout_test.dart test/routing test/l10n test/a11y test/features/food test/features/recipes test/features/search test/features/shopping` | 709 passed, 1 skipped, 1 failed. The failure was `global_search_overlay_test.dart` SRCH-16, which asserted the old wrong belief that supplies "ignores `search`" and expected `name`. I corrected that assertion to the real contract; re-run of that file: **19 passed, 0 failed** |
| `flutter analyze` (whole project) | 0 errors. 191 pre-existing issues elsewhere. **None in touched files** apart from 5 `use_null_aware_elements` infos in generated `supplies_models.g.dart` (the generator's style, the same as other modules) |

New and updated tests:
- `test/features/supplies/supplies_contract_test.dart` (new, 12 tests) checks the wire contract: cents both ways, int quantities, batch expiry date-only, restock/consume body is `{quantity}`, barcode kept on update, `firstBatch` omitted when null, `search`-only query, `lowStock` only when on. It also covers the controllers: null filters clear, server search, load-more de-duplication, restock reports the write, detail write success survives a failed reload, and category `isNameTaken`.
- `test/features/supplies/supplies_ui_test.dart` (new, 14 tests):
  - Detail at phone width has a visible body.
  - Detail, list and categories at 320 dp with 2× text in DE and AR (RTL, dark theme) render without overflow.
  - Tablet list renders in list, grid and table modes.
  - "Add batch" opens the full form with expiry; "Restock" is quantity-only.
  - Edit-by-id (no `extra`) loads the item and keeps category, location and barcode on save.
  - Create shows the starting-quantity field in German without overflow.
  - Duplicate category names are blocked before any request.
  - List rows announce the item name.
- `cached_supplies_repository_test.dart` was updated for network-first. New cases: fresh data wins online, cache served on a network error, offline reads without a request, 404 not hidden, stable list key.
- `supplies_detail_controller_test.dart`: the "reload fails after consume" case now expects success (no double consume).
- Removed `supplies_batches_controller_test.dart` along with the deleted controller.

Not verified: no run on a real device or emulator, and no live backend round-trip. The wire contract was checked against the backend source and in unit tests only.

## Remaining issues / limitations
- **Sorting** (quantity, expiry, price, category, location) only reorders the pages already loaded. The backend has no sort parameter (SUP5).
- **Batch fields can't be cleared once set** (backend PUT semantics, SUP4). The sheet hides "clear date" while editing.
- **No offline queue for supplies writes.** Writes need a connection. Reads fall back to the cache. Successful writes are not mirrored into the cache, so an offline read right after a write can show the previous snapshot until the next online read.
- The list toolbar is tall at 2× text on 320 dp: the first rows start below the fold, though nothing overflows.
- The now-unused `pantrySuppliesCreateStockHint` and `pantrySuppliesStats*` ARB keys were left in place, because they are harmless and removing them touches shared files.

## Backend handoff items (`.planning/BACKEND-HANDOFF-realtime.md`, "Supplies module gaps")
- SUP1: category writes don't publish `supplies.mutation`.
- SUP2: duplicate category name returns 500 (should be 409).
- SUP3: duplicate batch number returns 500.
- SUP4: batch PUT can't clear fields, and an omitted price becomes 0.
- SUP5: no server-side sort.
- SUP6: item price and `consumedAt` depend on unordered batch edges.
- SUP7: stats vs. low-stock filter disagree on empty items.
- SUP8: item PUT can create a batch without a group.
- SUP9: `stock.low` fires only on consume.

## Shared files touched (minimal)
- `lib/core/pantry/widgets/pantry_batch_form_sheet.dart`: restock mode shows quantity only (supplies is its only user); supplies batches get the expiry field; mode-specific titles. Food behaviour is unchanged.
- `lib/core/routing/screen_factories.dart` and `manifest.yaml`: `/batches` opens the detail screen; the edit route passes the id. `manifest.dart` is regenerated with no change of its own.
- `lib/l10n/app_{en,de,ar}.arb` plus the generated `app_localizations*.dart`.
- `test/features/search/global_search_overlay_test.dart`: only the supplies assertion in SRCH-16 (it now expects `search`, not `name`).
