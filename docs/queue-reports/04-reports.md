# 04 — Reports module audit (`lib/features/reports`)

Date: 2026-10-13 · Queue task 04/10 · Uncommitted, in the master checkout.

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| 1 | **Label sheet never worked.** The QR grid sat inside `Offstage(offstage: true)`, so its `RepaintBoundary` was never painted, and `toImage()` failed (`layer!` is null; debug assert `!debugNeedsPaint`). Every tap ended in "Couldn't generate label sheet". | Replaced the screenshot approach with a real PDF (`pdf` package, already a dependency). It is built at the sheet's true mm size, one page per sheet, with vector QR codes. |
| 2 | Label sheet only rendered the first ~6 labels. The grid was a fixed-height A4 box with no scrolling, and there was no pagination. | Multi-page PDF: `rows × cols` per page. |
| 3 | Label text used `Theme.bodySmall`, which is light grey in dark mode, on a white label, so the text was invisible in the PNG. | The PDF uses black Helvetica, independent of the app theme. |
| 4 | Rows, top/left margin, start position and the "Replace-Hoomi mode" dropdown were **ignored** by the renderer (dead UI). The "Columns" segment and the advanced "Cols" field went out of sync, and typing 5 into Cols left the segmented button with no selection. | Rows, columns, sheet size, margins and start position now all drive the PDF. The meaningless replace-mode dropdown and its 5 ARB keys are removed. QR size is now fitted to each cell automatically. The duplicate `columns` field is removed. |
| 5 | Off-by-one in the range cap: the code rejected `to - from > 100` (101 labels allowed) while the message said "max 100". | One inclusive cap, `LabelSheetState.maxLabels = 500` (the PDF is cheap), with a localized `{max}` message. Unit-tested at the boundary. |
| 6 | QR payload was a bare `"123"` and the text didn't match how the backend shows asset IDs. | Payload and caption are `000-123`, the backend `AssetID.String()` format, which the in-app scanner already parses. |
| 7 | **Cache decorator read path was broken.** It stored raw base64 but read it with `jsonDecode(...)['payload']`, so it never hit. It was also designed to *return the old cached report and refresh in the background*, which would hand a stale insurance PDF to an insurer. `String.hashCode` was used as the cache key. `lastFetchedAtFor` used `getSingleOrNull()` over several insurance rows, which throws "Too many elements". | `CachedReportsRepository` is now network-first. Reports are always fresh. On a `NetworkException` only, it throws `CachedReportFallback(bytes, savedAt)` when a copy exists for the **same filters** (stable, order-independent key). The controllers share that copy and the card says *"Couldn't reach the server, so the copy saved on {date} was shared."* Forbidden/server errors are never masked. A no-op connectivity listener was removed. |
| 8 | Staleness pill + `reportsStalenessProvider` were dead code. The pill only shows offline, but the `/reports` route is wrapped in `OfflineGuard`, which replaces the whole screen when offline. | Pill and provider removed; `reports_staleness_provider.dart` deleted. |
| 9 | Insurance filter selections, and the location/tag option lists (global `FutureProvider`s using `ref.read`, never refreshed), survived a **group switch**. Location/tag IDs from household A could be sent for household B. | The controllers and option providers watch `activeGroupIdProvider`. Options are `autoDispose`, so they refetch per group and per visit. |
| 10 | Every error said "check your connection", including 403 (`reports:view` missing) and server failures. | `reportErrorMessage`: Forbidden → "You don't have permission to export reports.", Network → the existing offline string, anything else → a generic message. |
| 11 | Platform sharing was inconsistent. BOM used `launchUrl`, insurance used `Process.run('xdg-open')`, labels had no Linux path, and no call passed `sharePositionOrigin`, so the **iPad share popover would not anchor**. Files were all named `insurance_report.pdf`, etc. | One `shareReportFile` helper (overridable through `reportFileSharerProvider`). Linux saves to Downloads and opens the file. Other platforms use the share sheet, anchored on the tapped button. Files are named with the date, e.g. `hoomi-insurance-report-2026-10-13.pdf`. |
| 12 | Controllers set state after dispose (a share completing after the screen closed), and double taps started parallel requests. | `mounted` guards; re-entry is ignored while loading. |
| 13 | Label validation was duplicated in the card and the controller, and the controller's errors were hard-coded English (`'Required'`, `'Must be >= From ID'`). | Validation lives once in `LabelSheetState.issues` (an enum). The card maps it to l10n. Errors show only after the first Generate tap. |
| 14 | Number fields blocked German decimal commas and Arabic-Indic digits. | Accepts `,` / `٫` and `٠-٩`, normalized before parsing. |
| 15 | BOM card copy promised "locations" in the CSV; the backend CSV has no location column. | Copy now lists the real columns (EN/DE/AR). |
| 16 | Lint: unbraced `if` in `reports_repository.dart`. | Fixed. |

## UI/UX and user journey

- **Exports first.** People open Reports to export. The three export cards now come first under an "Export" header, and the insights follow under "Insights". From 900 px wide, the two sections sit side by side and the content is capped at 1200 px.
- **One shared `ReportCard`.** It replaces three copies of the header, button and error row. The action is a full-width 48 dp button with a **labelled** busy state ("Generating…"). These busy strings existed in the ARB files but were never shown.
- **Fixed one-letter-per-line text.** The BOM card put a `Flexible` button next to an `Expanded` text column, so on narrow phones or with large text the description was squeezed to a sliver. The button now sits below the text. The label-sheet field pairs stack vertically when there's no room (width / text scale < 300). A widget test checks this at 320 px with 2× text.
- **Insurance filters.** "All locations" / "All tags" show when nothing is selected, which makes "no filter = everything" explicit. "Add" opens a **multi-select checkbox dialog** (localized Cancel/OK) instead of a pick-one-and-close list. Chips can be removed. Location names include the parent ("House / Kitchen") so same-named rooms can be told apart. Options are sorted. Loading shows a progress bar. A failed load shows an error with Try again (before, it showed an empty field with a dead button). When there are no locations or tags yet, the field says so.
- **Label sheet.** The form is From/To, then Rows/Columns. Sheet size, margins and "Start at label" (to reuse a partly used sheet) are folded under "Page setup". A live summary ("20 labels · 3 pages") shows what you'll get.
- Accessibility: card titles and section headers are semantic headers, decorative icons are excluded from semantics, and status lines are live regions. The app bar title uses the theme's `headlineSmall` instead of a fixed 28 px and ellipsizes.
- Dark/light: the cards use the `HoomiColors` tokens. Status text uses `onSurface` with a coloured icon, so contrast holds in both themes.

## Localization

- **German had none of the module's strings.** All ~30 `reports*` keys fell back to English. All keys are now translated in DE (informal "du", as elsewhere in the app) and AR. Arabic plurals use the full zero/one/two/few/many/other forms.
- Removed 8 unused keys: `reportsBomError`, `reportsInsuranceError`, `reportsLabelError`, and `reportsLabelReplace*` ×5.
- New keys: `reportsExportsHeader`, `reportsInsightsHeader`, `reportsErrorForbidden`, `reportsErrorGeneric`, `reportsCachedCopyShared`, `reportsInsuranceAll{Locations,Tags}`, `reportsInsuranceNo{Locations,Tags}`, `reportsInsuranceFiltersError`, `reportsLabelRows`, `reportsLabelPageSetup`, `reportsLabelSheetWidth`/`Height`, `reportsLabelTopMargin`, `reportsLabelSideMargin`, `reportsLabelStartPosition`, `reportsLabelStartPositionHint`, `reportsLabelLayoutInvalid`, `reportsLabelCount`, `reportsLabelPages`.
- `reportsLabelValidationMaxRange` now takes `{max}`.
- Hard-coded English removed from the module: "Advanced Options", "Sheet width (mm)", "Rows", "Cols", "Top margin (mm)", "QR size (px)", "Start position", "Regex pattern", "Close", "Select items".

## Tests and results

Commands (run from the repo root):

```
flutter analyze lib/features/reports test/features/reports      → No issues found
flutter analyze                                                 → 0 errors; 190 infos, all in other modules (pre-existing)
flutter test -j 2 test/features/reports test/a11y/reports_screen_root_matrix_test.dart \
  test/core/routing/reports_route_test.dart test/integration/phase162_tier1_cache_rollout_test.dart
                                                                → +47, 0 failures
```

New or rewritten tests:
- `cached_reports_repository_test.dart` (rewritten, 9 tests): always-fresh fetch; fallback only on `NetworkException` and only for the same filters/group; forbidden errors are not masked; no group means no caching; the key is order-independent.
- `label_sheet_controller_test.dart` (rewritten, 10 tests): each validation issue, the inclusive cap, layout/start-position bounds, page count with skipped cells, a **generated PDF with the correct page count** and file name, share failure → error, asset-ID formatting.
- `bom_report_controller_test.dart` (+3) and `insurance_report_controller_test.dart` (+2): dated file name and MIME type, fallback copy flagged, share failure, `setLocations`/`setTags`.
- `reports_screen_test.dart` (+7): exports above insights; 320 px with 2× text has no overflow and buttons aren't letter-stacked; Arabic + dark is RTL and translated; German strings; wide two-column layout; the multi-select picker; label errors only after Generate plus the summary text; Arabic-Indic digit input.

Not verified (no device run): the real share sheet / iPad popover anchoring, Linux open-in-viewer, and printing the PDF at true size on a physical sticker sheet. All are covered only by unit/widget tests with the sharer stubbed.

## Remaining issues and limitations

- PDF generation runs on the UI isolate (a `ponytail:` note marks it). This is fine up to the 500-label cap; move it to `Isolate.run` if the cap is raised.
- Web: `shareReportFile` uses `dart:io`, like the code it replaced, so it is not web-safe.
- A selected location or tag that is later deleted keeps its ID in the filter until the group changes or the app restarts. The chip is hidden, but the ID is still sent.
- `ReportsInsightsSection` (changed by an earlier audit) watches `collectionControllerProvider`. In widget tests this fires a real `GET /api/v1/groups`, which gets cancelled. The tests pass, but they are not fully hermetic.
- Reports needs the `reports:view` permission on the backend. The app now shows a clear 403 message but doesn't hide the module for users without the permission.
- Pre-existing failures in other modules were not chased.

## Backend handoff

Appended `## Reports module gaps` to `.planning/BACKEND-HANDOFF-realtime.md`:
- RPT1: insurance PDF hard-codes `$`.
- RPT2: the PDF is English-only with a server-local date.
- RPT3: filtered reports show group-wide tag/location totals.
- RPT4: the location filter excludes child locations.
- RPT5: totals use purchase price, not insured value.
- RPT6: the BOM CSV has no asset ID, location or currency columns.

## Files changed

- `lib/features/reports/data/cached_reports_repository.dart`
- `lib/features/reports/data/cached_reports_repository_provider.dart`
- `lib/features/reports/data/reports_repository.dart`
- `lib/features/reports/data/report_file_sharer.dart` (new)
- `lib/features/reports/data/reports_staleness_provider.dart` (deleted)
- `lib/features/reports/ui/controllers/{bom_report,insurance_report,label_sheet}_controller.dart`
- `lib/features/reports/ui/reports_screen.dart`
- `lib/features/reports/ui/widgets/{report_card (new),bom_report_card,insurance_report_card,label_sheet_card,multi_select_chip_field}.dart`
- `lib/l10n/app_{en,de,ar}.arb` (generated `app_localizations*.dart` refreshed)
- `test/features/reports/{bom_report_controller,insurance_report_controller,label_sheet_controller,cached_reports_repository,reports_screen}_test.dart`
- `.planning/BACKEND-HANDOFF-realtime.md` (new section only)

`reports_insights_section.dart` and `test/core/routing/reports_route_test.dart` already had uncommitted changes from earlier audits; this audit left them untouched.
