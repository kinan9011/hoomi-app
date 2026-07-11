---
phase: 45-reports-tools-shared-links
verified: 2026-05-20T12:00:00Z
status: human_needed
score: 6/6 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Open Settings -> Tools, verify 'Ensure Import References' tile is visible in Utilities section and tapping it triggers the utility run"
    expected: "Tile appears with numbers_outlined icon, 'Ensure Import References' title, 'Backfill missing import source IDs' subtitle; tapping runs the tool; tile disabled while running"
    why_human: "UI rendering and onTap behavior require a running device/emulator"
  - test: "Open Reports screen, tap 'Download' on BOM report card — confirm CSV file is downloaded/shared"
    expected: "File download triggers; share sheet appears or file is saved; no error state"
    why_human: "Actual file download requires network + backend; cannot verify without a running app and valid session"
  - test: "Open Reports screen, configure and generate Insurance Report — confirm download/share works"
    expected: "PDF or CSV is generated and shared/saved; no error shown"
    why_human: "Requires running app with valid backend session"
  - test: "Open Reports -> Labels, expand 'Advanced Options', change sheet dimensions/rows/cols/margins/qrSize, select each replace-mode (all 5), confirm custom text field appears for 'custom' and 'regex' modes"
    expected: "All 9 numeric fields accept input; replace-mode dropdown shows all 5 options; custom text field appears/disappears correctly; preview updates"
    why_human: "UI interaction and preview rendering require a running device/emulator"
  - test: "Navigate to /shared/<valid_token> without being logged in — confirm item list is shown without redirect to login"
    expected: "SharedItemViewerScreen loads, shows item list, no redirect to /login; 'Open App' button navigates to '/'"
    why_human: "Requires a running app with a valid backend-issued share token"
  - test: "Navigate to /shared/<invalid_token> without being logged in — confirm error view shown with 'Back to app' button"
    expected: "Error message displayed (invalid/expired/network); 'Back to app' button navigates to '/'"
    why_human: "Requires running app and ability to supply an invalid token"
  - test: "Open Settings -> Shares, tap FAB — confirm bottom sheet opens with 'No expiry' default, date picker works, 'Create Share' button submits and creates a share link"
    expected: "Bottom sheet appears; expiry picker shows date picker on tap; 'No expiry' shown when unset; clear button appears when expiry set; Create Share submits and share appears in list"
    why_human: "UI interaction and backend call require running app with valid session"
---

# Phase 45: Reports, Tools & Shared Links Verification Report

**Phase Goal:** Label generator has all web configuration options; BOM and insurance reports download correctly; all data-action tools run from Settings -> Tools; and the public shared-item viewer (`/shared/:token`) works without authentication.
**Verified:** 2026-05-20T12:00:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | LabelSheetCard has ExpansionTile with all 9+ config fields + 5-mode replace dropdown | VERIFIED | `label_sheet_card.dart` lines 282-437: ExpansionTile "Advanced Options" with sheetWidth/Height, rows, cols, topMarginMm, leftMarginMm, qrSizePx, startPosition fields, and DropdownButtonFormField with values none/all/hoomi-only/custom/regex |
| 2 | LabelSheetState holds all new fields with A4 defaults; preview uses new state values | VERIFIED | `label_sheet_controller.dart` lines 22-85: all 10 fields present with defaults (210.0, 297.0, 4, 2, 10.0, 10.0, 80.0, 1, 'none', ''); card lines 518-520: `qrSizePx`, `sheetWidth`, `sheetHeight` passed to RepaintBoundary widget |
| 3 | ToolsScreen Utilities section has 'ensure-import-refs' ListTile with numbers_outlined icon | VERIFIED | `tools_screen.dart` lines 108-117: ListTile with `Icons.numbers_outlined`, title/subtitle, `_onRunUtility(context, ref, 'ensure-import-refs')`, guarded by `state.isSubmitting` |
| 4 | CreateShareRequest freezed model exists; repository/controller wired with expiresAt | VERIFIED | `settings_models.dart` lines 194-205: `@freezed CreateShareRequest` with `expiresAt`/`locationId`/`tagIds`; `settings_repository.dart` line 287: `createShare(CreateShareRequest request)`; `shares_controller.dart` line 67: `createShare({DateTime? expiresAt})` |
| 5 | SharesScreen FAB opens _CreateShareSheet with expiry picker | VERIFIED | `shares_screen.dart` lines 98-205: FAB calls `showModalBottomSheet` with `_CreateShareSheet`; sheet has `_pickExpiry()` with `showDatePicker`, 'No expiry' default, clear button, `FilledButton` 'Create Share' |
| 6 | `/shared/:token` is a top-level GoRoute outside auth shell; redirect skips it | VERIFIED | `app_router.dart` lines 509-515: GoRoute placed AFTER `StatefulShellRoute` closes (line 508); line 90: `if (currentLocation.startsWith('/shared')) return null;` is first condition in redirect |

**Score:** 6/6 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/reports/ui/controllers/label_sheet_controller.dart` | LabelSheetState with 10 new fields + setters | VERIFIED | All 10 fields present; setters lines 146-162 |
| `lib/features/reports/ui/widgets/label_sheet_card.dart` | ExpansionTile advanced options | VERIFIED | ExpansionTile at line 283; all 8 numeric fields + replace-mode dropdown + conditional text field |
| `lib/features/settings/ui/tools_screen.dart` | ensure-import-refs ListTile | VERIFIED | Line 108-117 |
| `lib/features/settings/models/settings_models.dart` | CreateShareRequest freezed model | VERIFIED | Lines 194-205 |
| `lib/features/settings/data/settings_repository.dart` | createShare(CreateShareRequest) | VERIFIED | Line 287 |
| `lib/features/settings/controllers/shares_controller.dart` | createShare(expiresAt) | VERIFIED | Line 67 |
| `lib/features/settings/ui/shares_screen.dart` | FAB + _CreateShareSheet | VERIFIED | Lines 98-205 |
| `lib/features/shared/models/shared_item.dart` | SharedItem freezed model | VERIFIED | id/name/assetId/locationName/primaryPhotoUrl fields; .freezed.dart + .g.dart generated files exist |
| `lib/features/shared/data/shared_view_repository.dart` | Unauthenticated Dio + fetchSharedItems | VERIFIED | Lines 8-44: plain `Dio(BaseOptions(baseUrl: baseUrl))` — no auth interceptors; `fetchSharedItems(token)` calls GET |
| `lib/features/shared/controllers/shared_item_viewer_controller.dart` | StateNotifierProvider.family | VERIFIED | Lines 7-9: `StateNotifierProvider.family<..., AsyncValue<List<SharedItem>>, String>` |
| `lib/features/shared/ui/shared_item_viewer_screen.dart` | ConsumerStatefulWidget with ListView | VERIFIED | Line 12: `ConsumerStatefulWidget`; line 113: `ListView.builder`; lines 73-84: ErrorView with 'Back to app' button |
| `lib/core/routing/app_router.dart` | Top-level /shared/:token route + redirect exclusion | VERIFIED | Lines 509-515: route outside auth shell; line 90: redirect exclusion |

### Key Link Verification

| From | To | Via | Status | Details |
|------|-----|-----|--------|---------|
| `label_sheet_card.dart` | `label_sheet_controller.dart` | `ref.watch(labelSheetControllerProvider)` | WIRED | Lines 150-151 |
| `shares_screen.dart` | `shares_controller.dart` | `ref.read(sharesControllerProvider.notifier).createShare(expiresAt: expiresAt)` | WIRED | Lines 102-103 |
| `shares_controller.dart` | `settings_repository.dart` | `CreateShareRequest(expiresAt: expiresAt)` | WIRED | Line 71 |
| `shared_item_viewer_screen.dart` | `shared_item_viewer_controller.dart` | `ref.watch(sharedItemViewerControllerProvider(token))` | WIRED | Screen line 24 |
| `shared_item_viewer_controller.dart` | `shared_view_repository.dart` | `ref.read(sharedViewRepositoryProvider).fetchSharedItems(token)` | WIRED | Controller lines 25-27 |
| `app_router.dart` | `shared_item_viewer_screen.dart` | `GoRoute(path: '/shared/:token', ...)` | WIRED | Lines 510-514; import line 42 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|-------------------|--------|
| `shared_item_viewer_screen.dart` | `state` (AsyncValue<List<SharedItem>>) | `sharedItemViewerControllerProvider(token)` -> `fetchSharedItems(token)` -> GET /api/v1/shared/{token} | Yes — real HTTP GET, maps JSON to `SharedItem.fromJson` | FLOWING |
| `label_sheet_card.dart` | `state` (LabelSheetState) | `labelSheetControllerProvider` — user edits via setters | Yes — real state mutations, preview reads state directly | FLOWING |
| `shares_screen.dart` | `_CreateShareSheet._expiresAt` | `showDatePicker` — user-selected date | Yes — real picker; null by default | FLOWING |

### Behavioral Spot-Checks

Step 7b: SKIPPED — Flutter mobile app has no runnable CLI entry points; requires device/emulator.

### Probe Execution

No probe scripts defined for this phase.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|---------|
| RPT-01 | 45-01 | Label generator all web config options | SATISFIED | LabelSheetCard ExpansionTile + 9 fields + 5-mode dropdown verified in codebase |
| RPT-02 | pre-existing | BOM report download | SATISFIED | `BomReportCard` calls `notifier.download()` -> `_repository.getBomCsv()` — real repository call |
| RPT-03 | pre-existing | Insurance report download | SATISFIED | `InsuranceReportCard` calls `notifier.generate()` -> `insuranceReportControllerProvider` -> real repo |
| RPT-04 | 45-02 | ensure-import-refs tool in ToolsScreen | SATISFIED | ListTile present at tools_screen.dart line 108 |
| SHARE-01 | 45-04 | Public /shared/:token viewer without auth | SATISFIED | Top-level GoRoute + redirect exclusion + SharedItemViewerScreen verified |
| SHARE-02 | 45-03 | Create share with expiry from Settings -> Shares | SATISFIED | CreateShareRequest model + _CreateShareSheet FAB flow verified |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| `shared_item_viewer_screen.dart` | 199 | `_placeholder` method name | Info | NOT a stub — is a real icon Container widget used as photo placeholder for items without primaryPhotoUrl |

No blockers. No TBD/FIXME/XXX markers found in any phase 45 modified file.

### Human Verification Required

#### 1. Advanced Options UI Interaction

**Test:** Open Reports screen -> Labels, expand "Advanced Options", change sheet dimensions, rows/cols, margins, QR size, start position; select each replace-mode from dropdown (all 5 options); verify custom text field appears for 'custom' and 'regex' modes.
**Expected:** All 9 numeric fields accept valid input; 5 replace-mode options selectable; custom text field appears/disappears; label preview updates to reflect new dimensions and QR size.
**Why human:** Flutter widget rendering and stateful interaction require a running device/emulator.

#### 2. BOM Report Download

**Test:** Open Settings -> Reports, tap the BOM report download button.
**Expected:** CSV file is downloaded; OS share sheet appears or file is saved to device storage.
**Why human:** Requires network connectivity, a running backend, and a valid authenticated session.

#### 3. Insurance Report Generation

**Test:** Open Settings -> Reports, configure location/tag filters, tap Generate on the Insurance Report card.
**Expected:** PDF or CSV is generated; share sheet or download occurs; no error state shown.
**Why human:** Requires running backend session.

#### 4. ensure-import-refs Tool Execution

**Test:** Open Settings -> Tools, tap "Ensure Import References" tile.
**Expected:** Tile is disabled during run (loading indicator visible); success toast/snackbar shown; no crash.
**Why human:** Requires running app with valid session and backend connectivity.

#### 5. /shared/:token Unauthenticated Access

**Test:** While NOT logged in, navigate to `/shared/<valid_token>` (use a real token from the backend).
**Expected:** SharedItemViewerScreen loads and shows item list; NO redirect to /login; "Open App" button navigates to '/'.
**Why human:** Requires a running app, valid backend share token, and ability to navigate without an active session.

#### 6. /shared/<invalid_token> Error Handling

**Test:** Navigate to `/shared/invalid-token-xyz` without authentication.
**Expected:** Error view shown with message about invalid/expired link; "Back to app" button navigates to '/'.
**Why human:** Requires running app and backend connectivity.

#### 7. Create Share Link Bottom Sheet

**Test:** Open Settings -> Shares, tap FAB. In bottom sheet: (a) verify "No expiry" shown by default, (b) tap expiry tile to open date picker, (c) select a date, (d) verify formatted date shown and X button clears it, (e) tap "Create Share" and verify new share appears in list.
**Expected:** Full flow works end-to-end; share link created with expiry; appears in shares list.
**Why human:** UI interaction and backend POST require running app with session.

---

### Gaps Summary

No gaps found. All 6 must-have truths are verified in the codebase with real implementations:

- RPT-01: LabelSheetCard has full ExpansionTile with 9 numeric fields and 5-mode replace dropdown, all wired to LabelSheetController state, preview widget reads new state values.
- RPT-04: ensure-import-refs ListTile present in ToolsScreen with correct icon, guard, and action string.
- SHARE-01: Complete shared feature module created (model, repository, controller, screen); top-level route correctly placed outside auth shell; redirect function explicitly skips `/shared` paths.
- SHARE-02: CreateShareRequest model with expiresAt; repository and controller updated; _CreateShareSheet bottom sheet with date picker fully implemented.
- RPT-02/RPT-03: Pre-existing BomReportCard and InsuranceReportCard remain intact with real repository calls.

Human verification required for 7 runtime behavior items (UI rendering, network calls, device file system). These cannot be verified programmatically without a running device.

---

_Verified: 2026-05-20T12:00:00Z_
_Verifier: Claude (gsd-verifier)_
