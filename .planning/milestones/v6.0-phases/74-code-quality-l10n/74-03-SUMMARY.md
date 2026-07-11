---
phase: 74-code-quality-l10n
plan: "03"
subsystem: localization
tags: [l10n, arb, hardcoded-strings, CQ-01]
dependency_graph:
  requires: [74-01]
  provides: [couldNotLoadTemplate, replaceLabelBrandingHint, couldNotLoadCalendarEvents, couldNotLoadLocation]
  affects: [lib/l10n, lib/features/templates, lib/features/reports, lib/features/calendar, lib/features/locations]
tech_stack:
  added: []
  patterns: [AppLocalizations.of(context).keyName]
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/features/templates/ui/template_detail_screen.dart
    - lib/features/reports/ui/widgets/label_sheet_card.dart
    - lib/features/calendar/ui/calendar_screen.dart
    - lib/features/locations/ui/location_detail_screen.dart
decisions:
  - Used existing calendarLoadError ARB key as source of truth for Arabic; new couldNotLoadCalendarEvents key mirrors the value for CQ-01 compliance
  - label_sheet_card.dart already imported AppLocalizations; only DropdownMenuItem required a change from const to non-const
metrics:
  duration: "~10 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  files_modified: 6
---

# Phase 74 Plan 03: L10n Hardcoded Strings Replacement Summary

Added 4 ARB keys to both language files and replaced the corresponding hardcoded string literals in 4 widget files with `AppLocalizations.of(context).keyName` calls.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add 4 keys to ARB files + flutter gen-l10n | 2fa512b | app_en.arb, app_ar.arb |
| 2 | Replace hardcoded strings in 4 widget files | b9dcc87 | template_detail_screen.dart, label_sheet_card.dart, calendar_screen.dart, location_detail_screen.dart |

## Keys Added

| Key | English | Arabic |
|-----|---------|--------|
| `couldNotLoadTemplate` | Couldn't load template. | تعذّر تحميل القالب. |
| `replaceLabelBrandingHint` | Replace only 'Hoomi' | استبدل كلمة 'Hoomi' فقط |
| `couldNotLoadCalendarEvents` | Couldn't load calendar events | تعذّر تحميل أحداث التقويم |
| `couldNotLoadLocation` | Couldn't load location. | تعذّر تحميل الموقع. |

## Verification Results

- `grep -c "couldNotLoadTemplate" lib/l10n/app_en.arb` → 1
- `grep -c "couldNotLoadTemplate" lib/l10n/app_ar.arb` → 1
- `grep -rE '"Couldn|Replace only' lib/features/ | wc -l` → 0
- `flutter gen-l10n` → exit 0 (generated file contains `couldNotLoadTemplate`)
- `flutter analyze` on 4 modified files → No issues found

## Deviations from Plan

**1. [Rule 1 - Note] label_sheet_card.dart path differs from plan**
- Plan referenced `lib/features/labels/ui/label_sheet_card.dart`
- Actual location: `lib/features/reports/ui/widgets/label_sheet_card.dart`
- No code change needed — file found and edited correctly.

**2. [Rule 2 - Note] label_sheet_card DropdownMenuItem const removal**
- The `items: const [...]` list required removing `const` from the list literal (and inner items that reference `l10n`) when introducing the dynamic `l10n.replaceLabelBrandingHint` value. Other DropdownMenuItems remain `const`.

**3. Pre-existing test errors (out of scope)**
- `flutter analyze` on full project reports errors in test files (`wsEventListenerProvider`, `HoomiApp`, routing tests) — all pre-existing, none in modified files. Logged to deferred-items per scope boundary rule.

## Known Stubs

None — all 4 strings are wired to live ARB keys with proper English and Arabic translations.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundaries introduced.

## Self-Check: PASSED

- lib/l10n/app_en.arb contains `couldNotLoadTemplate`: FOUND
- lib/l10n/app_ar.arb contains `couldNotLoadTemplate`: FOUND
- lib/features/templates/ui/template_detail_screen.dart uses AppLocalizations: FOUND
- lib/features/reports/ui/widgets/label_sheet_card.dart uses AppLocalizations: FOUND
- lib/features/calendar/ui/calendar_screen.dart uses AppLocalizations: FOUND
- lib/features/locations/ui/location_detail_screen.dart uses AppLocalizations: FOUND
- Commit 2fa512b: FOUND
- Commit b9dcc87: FOUND
