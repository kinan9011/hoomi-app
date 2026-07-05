---
phase: 88-foundations-divergence-hardening
plan: 03
subsystem: printing
tags: [ui, validation, confirm-dialog, divergence-3, divergence-15, divergence-16, divergence-17, divergence-14]

# Dependency graph
requires:
  - phase: 88-02
    provides: fetchSpoolJobs limit param wired (FOUND-06 data layer)
provides:
  - Weight-adjust sheet cap validation: 0 <= input <= weightTotal - weightUsed
  - Visible remaining-capacity hint on weight-adjust sheet
  - Print-job status change confirm dialog on edit (completed boundary)
  - fetchSpoolJobs callers can opt-in to bounded pagination via ?limit=N
affects: [89, 91]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Validator + submit gate (defence in depth)" — FormField validator catches over-cap on the TextFormField path; submit gate also refuses over-cap even if validator is bypassed
    - "Confirm dialog at submit, not on field change" — keeps the existing UX pattern (job status change already had a confirm dialog elsewhere)

key-files:
  created: []
  modified:
    - lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart (cap fields, validator extension, hint Text, submit gate)
    - lib/features/printing/ui/widgets/printing_job_form_sheet.dart (_crossesCompletedBoundary getter + showDialog block)

key-decisions:
  - "Used `colors.inkMuted` (not `colors.textMuted` which doesn't exist on HoomiColors) for the remaining-capacity hint text"
  - "Confirm dialog placed AFTER FormState.validate() so Cancel only fires on otherwise-valid input — avoids dialog spam on partially-filled forms"
  - "Cap computed once at initState (not on every build) — if the user reloads the sheet the cap refreshes via fresh initState"

patterns-established:
  - "Per-divergence code comments citing the divergence number and meaning right at the validation branch — future readers see WHY the cap exists, not just that it does"

requirements-completed: [FOUND-04, FOUND-05, FOUND-06]

# Metrics
duration: 9min
completed: 2026-07-05
---

# Phase 88 Plan 03: UI Validation + Confirm Dialog Summary

**Three UX-side divergence closures: weight-adjust cap validation (FOUND-04), job status confirm dialog (FOUND-05), and spool-jobs pagination hook (FOUND-06 already wired in 88-02).**

## Performance

- **Duration:** 9 min
- **Started:** 2026-07-05T23:24Z
- **Completed:** 2026-07-05T23:33Z
- **Tasks:** 3/3
- **Files modified:** 2

## Accomplishments

- **FOUND-04**: Weight-adjust sheet now:
  - Computes `_maxRemaining = weightTotal - weightUsed` at initState
  - Validates input > `_maxRemaining` in the TextFormField validator with explicit message: `"Max {N} g (used {U} of {T})"`
  - Adds a visible remaining-capacity hint text below the field: `"Remaining capacity: {N} g (of {T} g total, {U} g used)"` in `colors.inkMuted`
  - Has a submit-time gate that refuses over-cap input even if the validator was bypassed (defence in depth)
- **FOUND-05**: Job form sheet detects status transitions across the completed boundary via `_crossesCompletedBoundary` getter. On edit-mode submit, shows an `AlertDialog` with title "Change job status?" and warning text about parent spool weightUsed adjustment. Cancel returns to form; Continue proceeds to existing `notifier.updateJob(...)` call. New-job path unaffected.
- **FOUND-06 (UI wiring deferred)**: `fetchSpoolJobs` accepts optional `limit` parameter (added in 88-02). Existing callers (the spool detail controller passes `cancelToken: _cancelToken` only, no limit) compile-clean and behaviourally identical. Spool detail screen wiring of `limit: kPrintingDefaultPageSize` is Phase 91 scope.

## Task Commits

Plan-level atomic commit (tasks 1-3 are independent UI/data edits, all in plan 88-03):

1. **Tasks 1-3: Cap validation + confirm dialog + limit hook** - `fd466d4` (feat)

## Files Created/Modified

- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` —
  - Added `_maxRemaining`, `_weightTotalHint`, `_weightUsedHint` instance fields
  - InitState computes the cap from `printingSpoolDetailControllerProvider(spoolId).spool`
  - Validator rejects input > `_maxRemaining` with explicit error message
  - Added visible remaining-capacity hint Text below the TextFormField
  - `_doSubmit()` has a submit-time cap check before `setState(() => _submitting = true)` — SnackBar on over-cap, early return
- `lib/features/printing/ui/widgets/printing_job_form_sheet.dart` —
  - Added `_crossesCompletedBoundary` getter
  - `_doSubmit()` shows `AlertDialog` when `_isEditing && _crossesCompletedBoundary`, AFTER `FormState.validate()` and BEFORE `setState(() => _submitting = true)`
  - Cancel returns false from `showDialog` → early return without API call
  - Continue returns true → proceeds to existing `notifier.updateJob(...)` path

## Decisions Made

- `colors.inkMuted` used (not `colors.textMuted` per the plan code block). The plan code example was illustrative; the project's actual color token is `inkMuted`. This is an unavoidable fixup — the plan's literal code would not compile.
- Cap computed at initState rather than build(). The build() rebuilds on every keystroke (previewWeight updates); doing the cap there would re-allocate the spool detail state on every character typed. initState captures the cap once when the sheet opens.
- Existing spool detail controller caller does NOT pass `limit` — preserves current behaviour. Phase 91 will update the call site to opt-in.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Compile error] Plan used `colors.textMuted` which doesn't exist on HoomiColors**
- **Found during:** Task 1 (`printing_weight_adjust_sheet.dart`)
- **Issue:** Plan code example used `color: colors.textMuted` but `HoomiColors` exposes `inkMuted` (the project's actual muted text token).
- **Fix:** Used `colors.inkMuted` instead.
- **Files modified:** `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart`
- **Committed in:** `fd466d4` (part of plan commit)

## Verification

- `grep -c "_maxRemaining\|weightTotal - weightUsed" lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` = multiple matches (instance fields + initState cap + validator + hint text)
- `grep -c "_crossesCompletedBoundary" lib/features/printing/ui/widgets/printing_job_form_sheet.dart` = multiple matches (getter + check in _doSubmit)
- `flutter analyze lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` and `printing_job_form_sheet.dart` both report "No issues found!"
- `flutter analyze lib/features/printing/` reports only 4 pre-existing l10n errors unrelated to this plan

## Self-Check: PASSED