# Phase 155 Verification

## Verified (155-05 finalization)
- All 7 gaps closed (opt-in sync, disabled-state UX, JSON preview, per-item
  bulk details, l10n, selection/listener regression tests, error mapping).
- `flutter test -d linux --no-pub` against the seven phase 155 test files:
  **38 tests pass** (repository error mapping, selection caps, dialog,
  preview sheet validator, opt-in confirmation).
- `flutter analyze lib/` — 247 issues, matching master baseline; no new
  errors introduced.
- Three-locale l10n coverage for opt-in dialog, JSON preview sheet, bulk
  result dialog, disabled-state deep link, and selected-count footer.
- `PrintingSpoolEventListener` already invalidates
  `printingFilamentsControllerProvider` on `printingFilamentCreated`
  (covered by `printing_spool_event_listener_test.dart` from Phase 154).
  Bulk import now also calls
  `printingFilamentsControllerProvider.notifier.refresh()` to keep the
  materials list in sync without waiting for the WS round-trip.
- Opt-in flow: `externalCatalogEnabled` OFF→ON now triggers a confirmation
  dialog, then saves + calls `syncExternalCatalog()` + invalidates the
  catalog controller + navigates to `Routes.printingCatalog_`. If sync
  fails the setting stays enabled and the snackbar surfaces the error.
- Disabled-state UX: catalog screen shows "External catalog disabled" tile
  with "Open Printing settings" CTA when `externalCatalogEnabled` is false.
- JSON URL preview: client-side validator rejects http/ftp/credentials/
  localhost/private IPs/link-local; submits via `previewExternalJson`; preview
  source banner + "Back to official catalog" control.
- Per-item bulk result details: `PrintingCatalogBulkResultDialog` shows
  imported/skipped/errors counts + per-section detail rows (capped at 10).

## Pre-existing issues (out of scope)
- 14 unrelated UI tests fail with `Asset 'shaders/ink_sparkle.frag' not found`
  — pre-existing failure in the local Flutter 3.41.5 test harness under
  `--no-test-assets`. None of these tests are part of Phase 155 contracts;
  they fail because InkWell tries to load a missing shader asset. Phase 155
  tests that touch InkWell disable the splash via
  `splashFactory: NoSplash.splashFactory`.

## Phase status
Phase 155 is **complete**. All success criteria from the original
requirements are demonstrably covered:
- BULK-01..04, BULK-05..10, BULK-11..14.
