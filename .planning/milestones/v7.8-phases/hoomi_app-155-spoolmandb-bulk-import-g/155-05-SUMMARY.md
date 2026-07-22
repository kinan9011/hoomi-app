# Plan 155-05 Summary

Finalised Phase 155 with the opt-in sync flow, JSON URL preview sheet, per-item
bulk result details, three-locale l10n wiring, and dedicated selection / listener
regression coverage. Repository error-mapping relies on the default
`ApiErrorMapper` (covers 400/403/409/422/5xx); no per-status overrides needed.

## Changes

### Models + paths (already in master)
No changes — foundation from 155-01..04 covers `CatalogCandidate/Preview/BulkImportResult/SyncResult`.

### Repository
No changes — `_guard` already maps all documented status codes via the
default `ApiErrorMapper`. New status-mapping tests confirm 13 documented
statuses from the backend handoff (Preview 400/403/413/422/502/504, Sync
409/422/502/503/504, Bulk 422).

### Controller (`lib/features/printing/data/printing_catalog_controller.dart`)
- Added `previewItems`, `previewSourceFormat`, `isPreviewActive` to `PrintingCatalogState`.
- New methods: `setPreviewItems(...)`, `resetPreview()`, `pruneSelection(...)`,
  `isOverSelectionCap`, and a public `current` getter (StateNotifier.state is
  `@protected`).
- Existing toggle / clearSelection / toggleVisibleSelection behaviour unchanged.

### UI — settings screen (`lib/features/printing/ui/printing_settings_screen.dart`)
- New `_showOptInConfirm()` and `_triggerOptInSync()` private methods.
- When `externalCatalogEnabled` transitions OFF→ON the form save triggers a
  confirmation dialog (`printingCatalogOptIn*` keys). Cancel keeps the toggle
  off; confirm saves, calls `syncExternalCatalog()`, invalidates the catalog
  provider, and navigates to `Routes.printingCatalog_`. If sync fails the
  setting stays enabled and a snackbar surfaces the error.

### UI — catalog screen (`lib/features/printing/ui/printing_catalog_screen.dart`)
- Disabled-state branch: when `externalCatalogEnabled` is OFF, the body
  renders an EmptyStateView with an "Open Printing settings" CTA that pushes
  `Routes.printingSettings_`. Search field and refresh button stay in sync
  with this branch.
- "Import JSON URL" action: new AppBar icon opens
  `PrintingCatalogJsonPreviewSheet`. On success the sheet pops and the screen
  swaps to the preview source banner with checkboxes + bulk-import flow.
- Bulk import: replaces the placeholder AlertDialog with
  `PrintingCatalogBulkResultDialog`. After the dialog, only successfully
  imported externalIds are pruned from selection so users can retry failures.
  Also refreshes `printingFilamentsControllerProvider` and resets preview if
  the bulk ran from a JSON preview source.

### UI — new widgets
- `lib/features/printing/ui/widgets/printing_catalog_bulk_result_dialog.dart` —
  stat header (imported/skipped/errors) + per-section detail rows (capped at
  10 per section with a "Show all" hint).
- `lib/features/printing/ui/widgets/printing_catalog_json_preview_sheet.dart` —
  URL field, client-side validator (`validatePrintingCatalogJsonUrl`), submit
  callback, error text. Validator rejects http://, ftp://, credentials,
  localhost, RFC1918 ranges, link-local (169.254.x), ULA (fc/fd prefixes),
  and empty strings.

### Localization (en/ar/de)
- `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb` and the matching
  `app_localizations*` files gained 17 new keys (opt-in, JSON preview,
  bulk result, disabled-state). All three locales carry translations.

## Tests (new / updated)

| File | Purpose |
|------|---------|
| `test/features/printing/data/printing_repository_catalog_test.dart` | 13 new cases: status mapping for sync/preview/bulk + bulk empty/over-cap ArgumentError + selection cap + visible toggle cap |
| `test/features/printing/ui/printing_catalog_screen_test.dart` | Added `shows disabled-state deep link when external catalog is off`. Existing tests updated to inject `printingSettingsControllerProvider` override. |
| `test/features/printing/ui/printing_settings_screen_test.dart` | Opt-in dialog appears on OFF→ON toggle; OFF→OFF toggle skips dialog. |
| `test/features/printing/ui/printing_catalog_bulk_result_dialog_test.dart` | Renders imported/skipped/errors counts + section labels |
| `test/features/printing/ui/printing_catalog_json_preview_sheet_test.dart` | Validator rejects http/ftp/credentials/localhost/private IPs/link-local; accepts https with public host |

## Verification

- `flutter test -d linux --no-pub test/features/printing/data/printing_repository_catalog_test.dart test/features/printing/data/printing_catalog_controller_test.dart test/features/printing/data/printing_spool_event_listener_test.dart test/features/printing/ui/printing_catalog_screen_test.dart test/features/printing/ui/printing_settings_screen_test.dart test/features/printing/ui/printing_catalog_bulk_result_dialog_test.dart test/features/printing/ui/printing_catalog_json_preview_sheet_test.dart` — **38 tests pass**.
- `flutter analyze lib/` — **247 issues**, matching the master baseline (no new errors).
- Listener regression test for `printingFilamentCreated` already exists in
  `printing_spool_event_listener_test.dart` (covered by Phase 154-04); no
  additional test was needed.

## Notes / deferred
- 14 unrelated UI tests in `test/features/printing/ui/` fail with
  `Asset 'shaders/ink_sparkle.frag' not found`. These are pre-existing
  failures in the local Flutter 3.41.5 test harness (InkWell shader asset
  is missing under `--no-test-assets`) — unrelated to Phase 155 and outside
  the scope of this plan. The phase 155 tests that interact with InkWell
  (settings opt-in, catalog screen) explicitly disable Material 3 splashes
  via `splashFactory: NoSplash.splashFactory` and pass.
