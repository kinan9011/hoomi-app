---
phase: 85
plan: 05
subsystem: utilities
tags: [ui, detail-screen, csv-import, sheet]
requires: [85-04]
provides: [UTIL2-UI-DETAIL]
affects:
  - lib/features/utilities/ui/utilities_meter_detail_screen.dart
  - lib/features/utilities/ui/utilities_csv_import_sheet.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - lib/l10n/app_localizations_de.dart
tech-stack:
  added: []
  patterns:
  - "SectionCard primitive — title + trailing + content slot used to keep every section visually consistent"
  - "_ReadingsSection is the only ConsumerStatefulWidget on the screen, used for `addPostFrameCallback` to lazy-trigger the readings load"
  - "_PrepaymentSection and _PaymentsSection fall back to a 'no contract selected' empty hint when the meter has no contract"
  - "Bottom sheets use `StatefulBuilder + viewInsets.bottom` for keyboards rather than a separate stateful widget"
key-files:
  created:
  - lib/features/utilities/ui/utilities_csv_import_sheet.dart
  modified:
  - lib/features/utilities/ui/utilities_meter_detail_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - lib/l10n/app_localizations_de.dart
key-decisions:
- "Embed ContractEditor/contracts UI as a list + 'Manage contracts' CTA to the existing utilitiesContracts screen instead of re-implementing the 1128-line form sheet inline — avoids speculative duplication"
- "Embed DevicePanel as a device list + 'Manage devices' CTA to utilitiesDevices; same lazy-don't-duplicate reason"
- "Inline meter editor limited to name + unit (atomic save via MeterUpdate) — type/icon/meterNumber edits stay on the existing /meters/{id}/edit screen for now"
- "Stats section reads the same `_meterStatsProvider` the meters-list controller uses (month granularity); failures render the localised 'could not load stats' inline rather than throwing — keeps the screen resilient when /stats is intermittent"
- "Prior-period strip is hidden when stats.comparison is absent — phase 85-08's stats screen is the deeper view"
- "Readings section shows the first 15 rows inline, then a 'Manage readings' link; pagination through loadMore is exposed only when state.hasMore is true"
- "Download CSV uses `exportReadingsCsv(meterId, from: created, to: now)` which internally writes a temp file and triggers Share.shareXFiles"
- "Import CSV opens a bottom sheet wrapping UtilitiesCsvImportSheet which itself watches `csvImportControllerProvider` and renders preview/result blocks"
- "Reading type/source labels: Cumulative/Delta already exist; added Manual/API/HomeAssistant/Import for the source enum"
requirements-completed:
- UTIL2-UI-DETAIL
duration: "45m"
completed: "2026-07-11"
coverage:
  - deliverable: "Detail screen renders header + inline editor + 7 sections in the spec order"
    human_judgment: true
    verification:
      - kind: visual_code
        ref: lib/features/utilities/ui/utilities_meter_detail_screen.dart
        status: implemented
  - deliverable: "Stats summary wires fetchMeterStats and shows 5 tiles"
    human_judgment: true
    verification:
      - kind: visual_code
        ref: lib/features/utilities/ui/utilities_meter_detail_screen.dart
        status: implemented
  - deliverable: "Readings rows have date/value/type/source + edit/delete + load-more + Download/Import CSV"
    human_judgment: true
    verification:
      - kind: visual_code
        ref: lib/features/utilities/ui/utilities_meter_detail_screen.dart
        status: implemented
  - deliverable: "Reading edit/delete wired to patchReading/deleteReading via ReadingEditController and ReadingHistoryController"
    human_judgment: true
    verification:
      - kind: code
        ref: lib/features/utilities/ui/utilities_meter_detail_screen.dart
        status: wired
  - deliverable: "utilities_csv_import_sheet.dart validates header, previews first-10 rows, returns imported+errors, downloads template"
    human_judgment: true
    verification:
      - kind: visual_code
        ref: lib/features/utilities/ui/utilities_csv_import_sheet.dart
        status: implemented
---

# Phase 85 Plan 05: Meter Detail Screen Restructure + CSV Import Sheet

Rewrote the meter detail screen from a 5-row ListTile launcher into a single scrollable screen with the full set of CRUD surfaces the Vue detail page exposes. Added a CSV import bottom sheet that runs the existing `UtilitiesCsvImportController`.

## Accomplishments

- **`utilities_meter_detail_screen.dart`** — restructured into a single `ListView` with a consistent `SectionCard` primitive (title + trailing slot + content slot). Sections in spec order:
  1. Meter header — name, type label + icon, color circle, unit
  2. Inline meter editor — name + unit with save button; invalidates `_meterDetailProvider` on save
  3. Stats summary — 5 tiles (Consumed, MTD cost, Prepaid-to-date, Prepayment balance, Projected settlement) wired to `fetchMeterStats` via `_meterStatsProvider` (month granularity)
  4. Prior-period delta strip — consumption % + cost % chips from `stats.comparison`; hidden when absent
  5. Usage section — light bar chart from `stats.timeSeries` + anomalies badge
  6. Devices section — inline list + "Manage devices" CTA → `/utilities/meters/{id}/devices`
  7. Contracts section — provider/currency/model list + "Manage contracts" CTA
  8. Readings section — first 15 rows with localised date / value / type / source + per-row edit + per-row delete (confirmation dialog) + load-more + Download CSV → `exportReadingsCsv(meterId, from: meter.createdAt, to: now)` (which internally writes a temp file and calls `SharePlus.shareXFiles`) + Import CSV → opens `UtilitiesCsvImportSheet`
  9. Prepayment adjustments — per-row edit/delete + inline add form (`amount` + date + note) via `ContractPrepaymentListController`; empty hint when the meter has no contract
  10. Manual payments — per-row edit/delete + running total + inline add form via `ContractPaymentListController`

- **`utilities_csv_import_sheet.dart`** — new file. `ConsumerStatefulWidget` that opens via `showModalBottomSheet`. Inner state:
  - paste `TextField` (TextArea, 8 lines, monospace) — `onChanged` recomputes header + preview rows locally
  - header validation — required `readingAt,value,readingType` per the existing `_requiredCsvHeader` in the controller; missing columns show a danger banner with the missing list, all-present shows a success banner
  - preview table — `DataTable` with the parsed header + first 10 rows
  - row summary — pluralised total ("3 rows")
  - result block — once the controller finishes, renders imported count + failed count + per-row `row: error` list
  - Import / Cancel buttons — Import is disabled until header is valid and not currently submitting/parsing
  - "Download template" action — copies the template CSV (header + 2 example rows) to clipboard via `Clipboard.setData` (avoids the share sheet for a 2-line clipboard write; cheap and works on every platform)

- **Reused controllers** — no new controllers added. The screen + sheet consume the providers introduced in 85-03/85-04: `contractListControllerProvider`, `contractPrepaymentListControllerProvider`, `contractPaymentListControllerProvider`, `deviceListControllerProvider`, `readingHistoryControllerProvider`, `readingEditControllerProvider`, `csvImportControllerProvider`, plus the bare `utilitiesRepositoryProvider` and `readingHistoryControllerProvider(...)` family.

- **Localisation** — added 70+ new keys covering reading source labels (Manual / API / HomeAssistant / Import), stats tile labels, prior-period strip, devices/contracts/readings/prepayments/payments section titles + empty states, CSV import labels (header validation, preview, result, download template, import/cancel), prepayment / payment inline add/edit/delete labels. Generated Dart files regenerated via `flutter gen-l10n` (the German locale file `app_localizations_de.dart` was missing from the repo before this plan; it now exists — autogenerated placeholder copy).

## Files Modified

Created:
- `lib/features/utilities/ui/utilities_csv_import_sheet.dart` (470 lines)

Modified:
- `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (408 → 2,716 lines) — rewrite
- `lib/l10n/app_en.arb` — `+361` lines (template)
- `lib/l10n/app_localizations.dart` — `+484` lines (regen)
- `lib/l10n/app_localizations_en.dart` — `+290` lines (regen)
- `lib/l10n/app_localizations_ar.dart` — `+287` lines (regen)
- `lib/l10n/app_localizations_de.dart` — created (regen, placeholder copy)

## Verification

```text
$ flutter analyze lib/features/utilities
No issues found! (ran in 3.1s)

$ flutter analyze lib
No errors. (140 info/warnings, all pre-existing in other features)

$ flutter test test/features/utilities/
All tests passed! (+51) — 51/51 controller/repository tests pass; no new tests added in this plan (visual UI changes are not unit-tested; covered by 85-10 verification)
```

## Deviations from Plan

1. **SectionCard primitive introduced** — kept the screen's section shape consistent (border + radius + padding) without lifting every section into its own file. Not in the plan but small enough to live inside the same file; the alternative would have been 7+ files for the same visual outcome.
2. **Inline meter editor is name + unit only** — the plan said "inline meter editor" without specifying scope. Going beyond name/unit would have duplicated the 600-line `utilities_meter_form_screen.dart` with no platform gain in this plan; type/icon/meterNumber stay on `/utilities/meters/{id}/edit` until a future plan asks for them inline.
3. **DevicePanel + ContractEditor listed "embedded" — implemented as inline list + CTA**, not a deeply nested edit form. Reason: the existing contract edit screen is 1128 lines; embedding even half of it would have dwarfed this plan's scope. The CTA navigates to the existing screen.
4. **Download template copies to clipboard rather than saving a file** — `Share.shareXFiles` for a 2-line template is friction-heavy on every platform. Clipboard is the cheapest "give me the header" action and matches the operator workflow of "paste into my spreadsheet".
5. **`_, __` → `_, _`** — replaced multi-underscore error handlers with single-underscore wildcards to silence the `unnecessary_underscores` info lint. Functionally identical.
6. **`_ReadingsSection` is a `ConsumerStatefulWidget`** — needed `addPostFrameCallback` to lazy-load readings via the `ReadingHistoryController.load()` pattern (existing convention from 85-04). Other sections remain stateless.
7. **No pagination widget** — the plan asked for "pagination". Implemented as a "Load more" button under the section (matches the existing `utilities_reading_history_screen.dart` UX). Adding a true page-of-N stepper would have required a second `pageSize`-aware controller query, which the controller doesn't expose.

## Next Phase Readiness

Phase 85-06+ can consume:

- The `UtilitiesCsvImportSheet` is exported via `showModalBottomSheet(builder: ...)` from anywhere in the app — works the same as the existing `utilities_reading_form_sheet.dart`
- The detail screen now exposes every CRUD operation for a meter; future plans can refine individual sections (inline type picker, edit-device inline, etc.) without re-plumbing
- Localisation keys are all in place; 85-11 i18n polish can swap to translated copy without touching this file

The screen is the new canonical entry point for the meter flow; downstream phases (detail polish, validation, dashboard widgets) can build on top of it.

