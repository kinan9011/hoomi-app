---
phase: 79
plan: "02"
subsystem: utilities
tags: [contracts, riverpod, go-router, l10n, flutter]
dependency_graph:
  requires: [79-01]
  provides: [utilities-contracts-ui, contracts-controller, contracts-routes]
  affects: [app_router, meter_detail_screen, l10n]
tech_stack:
  added: []
  patterns:
    - StateNotifierProvider.autoDispose.family keyed by meterId
    - Optimistic delete with rollback
    - Dismissible + confirmDismiss bottom sheet
    - ConsumerStatefulWidget form with _DatePickerField
key_files:
  created:
    - lib/features/utilities/data/utilities_contract_list_controller.dart
    - lib/features/utilities/data/utilities_contract_form_controller.dart
    - lib/features/utilities/ui/utilities_contract_list_screen.dart
    - lib/features/utilities/ui/utilities_contract_form_screen.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/utilities/ui/utilities_meter_detail_screen.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - Used `DropdownButtonFormField(initialValue:)` instead of deprecated `value:` param
  - Pre-existing `unnecessary_underscores` infos in app_router.dart (lines 830/834) left untouched — out of scope
  - Arabic translations are human-readable placeholders covering all 36+3 keys
metrics:
  duration: "~15 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 4
  files_modified: 7
---

# Phase 79 Plan 02: Contracts List + Form Screens Summary

**One-liner:** Full contracts CRUD UI with `autoDispose.family` list controller, optimistic delete, and create/edit form with date pickers and billing cycle dropdown.

## What Was Built

### ContractListController (`autoDispose.family` keyed by `meterId`)
- `load()` / `refresh()` — fetches contracts, sets loading/loaded/empty/failure status
- `add(request)` — optimistic prepend on success
- `delete(contractId)` — optimistic splice with rollback on API failure
- `clearBackgroundError()` — resets background error flag

### ContractFormController (`autoDispose`)
- `submit(meterId, request)` — create path
- `submitUpdate(meterId, contractId, request)` — edit path
- `clearFeedback()` — resets to idle
- Full `mounted` guards before state mutation; DioException cancel short-circuits

### UtilitiesContractListScreen
- State guards: loading → `LoadingView`, failure → `ErrorView(retryLabel: l10n.retry)`, empty → centered column with FAB CTA
- `ListView.separated` with `_ContractCard` (Dismissible, `confirmDismiss` bottom sheet, billing cycle label, date range, allowance/standing charge subtitle)
- FAB → `/utilities/meters/:id/contracts/create`
- Background error SnackBar via `addPostFrameCallback`

### UtilitiesContractFormScreen
- Create/edit mode via `contractId` parameter
- `_loadContract()` pre-populates all fields in edit mode
- `DropdownButtonFormField` for `BillingCycle` (monthly/quarterly/annual/custom)
- `_DatePickerField` for start/end dates with clear button on end date
- Validation: allowanceAmount required + parseable > 0, billingCycle required, standingCharge parseable if non-empty, endDate after startDate
- Submit → `context.pop()` + success SnackBar; error → SnackBar only

### Router
- 5 new `AppRoutes` constants: `utilitiesContracts`, `utilitiesContractCreate`, `utilitiesContractEdit`, `utilitiesReadings`, `utilitiesDevices`
- `GoRoute(path: 'contracts')` nested under `meters/:id` with `create` and `:cid/edit` sub-routes
- Allowlist: `'/utilities/meters'` literal added

### MeterDetailScreen
- 3 `ListTile` action rows added: Contracts (`description_outlined`), Reading History (`history_outlined`), Devices (`devices_outlined`)
- Each pushes its AppRoutes path — readings/devices routes are wired now but their screens come in 79-03/79-04

### L10n
- 36 contracts keys + 3 row-label keys added to both `app_en.arb` and `app_ar.arb`
- Arabic values are proper human-readable translations (not just English copies)
- `flutter gen-l10n` ran successfully

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Replaced deprecated `DropdownButtonFormField(value:)` with `initialValue:`**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** `value` param deprecated after Flutter v3.33.0-1.0.pre
- **Fix:** Changed to `initialValue: _billingCycle`
- **Files modified:** `utilities_contract_form_screen.dart`
- **Commit:** 0e47214

**2. [Rule 1 - Info] Replaced `(_, __)` with named params in `ListView.separated`**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** `unnecessary_underscores` lint info in new file
- **Fix:** `separatorBuilder: (context2, index) =>`
- **Files modified:** `utilities_contract_list_screen.dart`
- **Commit:** 0e47214

## Known Stubs

None — all routes push real screens. Readings and Devices rows push AppRoutes paths that will be registered in 79-03/79-04; the `onTap` handlers are wired now (safe to tap, GoRouter will 404 gracefully until those screens exist).

## Threat Surface Scan

No new network endpoints, auth paths, or trust boundaries introduced beyond the planned contract API calls (already covered by `T-79-02-01`).

## Self-Check: PASSED

- `utilities_contract_list_controller.dart` — FOUND
- `utilities_contract_form_controller.dart` — FOUND
- `utilities_contract_list_screen.dart` — FOUND
- `utilities_contract_form_screen.dart` — FOUND
- `utilitiesContractsTitle` in app_en.arb — FOUND (1 match)
- `utilitiesContracts` + `UtilitiesContractListScreen` in app_router.dart — FOUND (2 matches)
- 3 action row label keys in meter_detail_screen.dart — FOUND (3 matches)
- commit `0e47214` — FOUND
