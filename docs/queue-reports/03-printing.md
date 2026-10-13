# Queue task 03 — 3D printing module audit (`lib/features/printing`)

Date: 2026-10-13 · Branch: master · All changes **uncommitted** (other audits' uncommitted work preserved; no stash/reset/checkout).

The work was split by file ownership across parallel agents (data layer; spool/dashboard UI; materials/catalog UI; locations/printers/settings UI; German translations). The coordinator then reconciled conflicts between them (see "Integration fixes").

## Results at a glance

| Check | Before | After |
|---|---|---|
| `flutter test -j 2 test/features/printing test/a11y/printing_dashboard_screen_root_matrix_test.dart test/features/scanner/ui/printing_qr_scan_screen_test.dart` | 411 pass / **19 fail** | **506 pass / 0 fail** |
| `flutter test -j 2 test/features/printing test/a11y/printing_dashboard_screen_root_matrix_test.dart test/features/scanner test/core/routing test/routing` | — | **675 pass / 0 fail** |
| `flutter analyze lib/features/printing test/features/printing` | — | 0 errors, 0 warnings, 22 infos (12 in generated `printing_models.g.dart`; the rest are `use_super_parameters`/`unnecessary_underscores` in test fakes) |
| `flutter analyze` (whole project) | — | 0 errors, 0 warnings, 193 infos |
| Printing ARB keys missing in German | 338 / 658 | 0 |

## 1. Bugs found and fixed

### Data layer / backend contract
- **Print job create always failed.** `printedAt` was sent as local time with no zone, which the backend rejects. It is now sent as UTC.
- **Spool create/batch with a purchase date was rejected.** The date was sent as `YYYY-MM-DD`; it is now a full RFC 3339 timestamp.
- **Spool edit with dates crashed before sending.** Raw `DateTime` objects were in the JSON body.
- **Spool list capped at 50.** `fetchSpools` now sends `all=true`. This affected the inventory, kanban and search.
- **Archiving a spool wiped its location.** The backend clears the location when the key is omitted (PRT3). `updateSpool` now resends the current location.
- **Failed spool saves were reported as success.** `updateSpool` swallowed errors; it now rethrows, and the callers show the error.
- **Kanban drag between locations never persisted.** It used the *items* bulk endpoint with spool IDs, which updated 0 rows and returned success. It now updates the spool. On failure the columns are reverted and a snackbar is shown.
- **Edits wiped extra fields set on the web** (filaments and manufacturers, because PUT is a full replace). Stored values are now resent. Clearing spool extra fields sends `{}` (a JSON `null` is ignored).
- **Catalog import name clash (backend 422) was not recognized**, so the conflict dialog never showed. 422 and 409 are now both mapped.
- **Stale data:**
  - 13 printing lists kept the old collection after a group switch. They now reload when the active group changes.
  - The spool weight is re-read after job add/edit/delete.
  - The spool list reloads after detail edits and backup import.
  - Websocket spool updates now refresh the list in place (filters kept) and the open detail screen.
- **Races:**
  - A slow request for an old archived-filter could overwrite newer results.
  - Switching extra-field entity tabs quickly could show another tab's definitions.
  - A preset delete could be cancelled by a concurrent refresh.
  - Late catalog responses were applied after newer ones.
- **Smaller data bugs:**
  - The dashboard widget-config rollback restored the *new* value.
  - Label presets didn't toggle between empty and populated states.
  - Lowering the used weight went to the wrong endpoint.
  - The QR parser didn't accept the server label form `/printing/{uuid}`.

### UI flows
- **Spool detail:**
  - Archive/unarchive and job delete showed success on failure.
  - A failed spool delete threw an unhandled error.
  - A non-404 load error said "not found" without a Retry.
- **Spool create/edit:**
  - A failed save closed the form as if it had worked.
  - The deep-linked `/edit` route showed an empty form.
  - The "remaining weight" field was ignored.
  - Dismissing the location picker cleared the chosen location.
  - Nested locations showed "—" instead of their name.
- **Print job form:**
  - Editing a completed job was blocked by the stock check.
  - Weight and printer edits were silently dropped by the server; they are now read-only when editing, with a note.
- **Decimal comma:** "12,5" was rejected or stored as 0 in the spool create, batch, job, weight-adjust, filament, manufacturer, import override, extra-field default and label preset forms. There is now one shared parser, `ui/widgets/printing_number_input.dart`.
- **Materials:**
  - Delete showed success on failure.
  - The hidden filament/resin section's values were saved (e.g. a filament saved with a 405 nm wavelength).
  - Resin type was required although labelled optional.
  - There was no max-temperature ≥ min-temperature check.
  - Colors could not be removed, and Cancel in the color picker added duplicates.
- **Catalog:**
  - The edit-after-import dialog never opened.
  - "Open existing" reported "Imported".
  - Bulk import sent the catalog row ID instead of the SKU, could be double-tapped, and showed raw exception text.
  - Table rows couldn't start a single import.
  - Any network error was shown as "already linked".
  - The JSON URL check rejected hostnames starting with `fc`/`fd`.
  - The bulk result dialog dropped name conflicts.
  - The footer covered the whole list.
- **Manufacturers:** the delete conflict was detected by matching error text; it now checks the error type.
- **Settings:**
  - Switching tabs discarded unsaved edits; leaving the screen now asks before discarding.
  - The screen had two Scaffolds, and desktop showed both a tab bar and a side menu.
  - `Navigator.pop` broke when the page was deep-linked.
  - Picking a non-backup file offered to "import 0 records".
- **Locations:** "% remaining" treated the backend's 0–100 value as 0–1, so almost every spool showed 100%. The low-stock badge and filter used different cut-offs; both now use 10%.
- **Printers:**
  - A failed delete threw an unhandled error.
  - A URL of just `http://` passed validation.
  - "Test connection" with an empty URL did nothing.
  - The monitoring toggle on create was ignored by the backend; it is now shown only when editing.
  - The spool picker showed raw IDs and archived spools.
- **Extra fields and label presets:**
  - A select field could be saved with no choices.
  - A typed but not-added choice was lost.
  - Default values weren't checked against the field type.
  - The label preset's columns/rows/copies fields showed the wrong error text.
- **Baseline test failures (19):**
  - Weight gauge (11): the gauge is back on `LinearProgressIndicator`.
  - Batch spool (1): the test was stale.
  - Spool create location (2): the test was missing the location-tree stub.
  - Settings (5): the toggles are `SwitchListTile` again and the save banner is pinned.

### Integration fixes (coordinator)
- After the data layer made `updateSpool` rethrow, the spool create/edit and archive callers would have thrown unhandled errors and left the form stuck in "submitting". They now catch and use `mutationStatus`.
- The locations screen now awaits the kanban `moveItem` result and shows the new `printingSpoolMoveFailed` snackbar.
- Two identical decimal parsers were merged into `printing_number_input.dart` (with the locale formatter `printingNum`).
- Lint fixes: a missing curly brace and an unused import.

## 2. UI/UX and user journey
- **Letter-per-line squeeze fixed:**
  - Spool detail: label/value rows and the gauge header.
  - Spool create: date rows.
  - Spools widget: the header.
  - Weight history: the rows.
  - Inventory: grid cards (they now size to their content) and the selection bar.
  - Catalog: select-all, spec rows, footer and table cells.
  - Material cards: the badges.
  - Bulk result: the counters.
  - Material form: the temperature and weight pairs, which now stack on narrow dialogs.
  - Import sheet: the conflict actions.
  - Printer form: the API-key choice and the button rows.
  - Label preset dialog: paper size and QR mode.
  - Settings: the save banner and the desktop side menu.
  - Locations: card rows and column headers.
- **Clearer states:**
  - Errors now show a Retry instead of "not found".
  - Empty charts say "No data yet" instead of leaving a bare header.
  - When filters hide everything, the empty state offers "Clear filters".
  - The disabled bulk-import button explains the 100-entry limit.
  - Inventory and dashboard selection modes show "N selected", and Back leaves selection mode.
- **Less clutter:**
  - The duplicate add button on manufacturers is gone.
  - The useless "Preview" snackbar is gone.
  - The duplicate back button on locations is gone.
  - The dashboard overview card now has a one-line description for first-time users.
- **Pickers:** the filament picker gets a search box when there are more than 6 entries. The label sheet has a retry after a failed preview.

## 3. Localization, RTL, themes, accessibility
- **New keys:** about 100 printing keys added in EN/DE/AR, replacing all hardcoded English the agents found in the module (forms, table headers, snackbars, chart ranges, job statuses, field types).
- **German:** all 338 missing printing keys translated, plus 9 values that were still English.
- **Arabic:** 28 values fixed (27 still English; 1 mentioned a backend "goroutine").
- Numbers and dates follow the app locale (`1,75` in German).
- **RTL:** directional padding, alignment and positioning throughout. Filter badges use `Badge`. The location tree's expand chevron now mirrors.
- **Dark mode:**
  - The QR badge had a transparent background, which made it unscannable in dark mode; it is now white.
  - Hardcoded `Colors.orange`, white thumbs and spinners were removed, along with deprecated `withOpacity`.
  - Low-stock text had yellow-on-yellow contrast; fixed.
  - Total spend always showed "$"; it now uses the configured currency.
- **Screen readers and tap targets:** tooltips and semantics on icon buttons, switch labels, ≥48 px tap targets. The time-by-printer chart said "materials" to screen readers.
- **New narrow-screen tests:** 320–360 px wide, 1.5–2× text, German and Arabic. They cover the spool detail, inventory, materials, catalog, manufacturers, settings, printer form, extra-field dialog and locations screens. They caught and fixed real overflows in the gauge and the locations kanban.

## 4. Tests
- **New test files:**
  - `data/printing_kanban_controller_test.dart`
  - `ui/printing_spool_detail_screen_test.dart`
  - `ui/printing_spool_create_screen_form_test.dart`
  - `ui/printing_inventory_screen_test.dart`
  - `ui/printing_materials_screen_test.dart`
  - `ui/printing_catalog_filter_sheet_test.dart`
  - `ui/printing_extra_field_def_form_dialog_test.dart`
  - `ui/widgets/printing_job_tile_test.dart`
- **Updated:** about 30 existing data, model and UI test files, with one focused test per fix and assertions moved to the localized labels.
- **Commands and results:** see the table at the top (506/0 for printing; 675/0 including scanner and routing).
- **Not covered by tests:** the printer list and printer detail screens (no harness exists). There is no device or manual run, so live websocket behaviour and real printer/Moonraker connections are not verified.

## 5. Remaining issues / limitations
- **Label presets screen is still disabled.** The screen and its factory line in `lib/core/routing/screen_factories.dart:266` are commented out, and that was left as is. The dialog is fixed and tested. Re-enabling it means uncommenting both and the settings link.
- `/3d-printing/printers/create` opens the list without opening the create form. "Test connection" on printer detail has no progress indicator.
- The spool list's filters still reset on websocket create/delete/batch events, because the provider is rebuilt.
- Local notification titles in `printing_spool_event_listener.dart` are still English.
- `ExternalFilament` lacks `manufacturerExternalId`, `colorName`, temperatures and weights, so bulk catalog import sends less data than the backend row holds.
- Error handling is inconsistent: `deleteFilament` swallows errors while `deleteManufacturer` rethrows. Callers handle both.
- An unresolved location ID still shows as the raw ID on spool detail, because an existing test expects that.
- **Side effects of the required full `build_runner` run:**
  - The orphan `lib/features/settings/models/mcp_models.freezed.dart` and `.g.dart` were removed. Their source `mcp_models.dart` had already been deleted by an earlier uncommitted audit.
  - Other features' generated files may have been regenerated, with no source changes.
- `dart format` was run over `lib/features/printing/ui` and `test/features/printing/ui` (whitespace only).

## 6. Backend handoff
Added section **"3D printing module gaps"** to `.planning/BACKEND-HANDOFF-realtime.md`, tasks **PRT1–PRT9**. The cited backend lines were spot-checked.
- **PRT1:** adjust-weight rejects 0 g.
- **PRT2:** print jobs reject 0 g, and job weight/printer can't be updated.
- **PRT3:** spool PUT clears the location when the key is omitted.
- **PRT4:** the label QR URL doesn't match the web scanner.
- **PRT5:** a name clash returns 422 instead of 409.
- **PRT6:** filament/manufacturer PUT wipes omitted fields, and a `null` can't clear spool extra fields.
- **PRT7:** items `set_location` silently succeeds for unknown IDs.
- **PRT8:** extra-field validation gaps, and printer create has no `enabled`.
- **PRT9:** raw error text instead of error codes.
