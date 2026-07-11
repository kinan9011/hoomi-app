# Section 4: Reports and Tools Audit

**Auditor:** Agent 4
**Handoff lines:** 468-563
**Flutter app root:** `/home/kinan/Other/Develope/hoomi_app/`

---

## Sub-section A: Reports `/reports` (Handoff lines 470-482)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/reports` | `AppRoutes.reports` = `/reports` | `lib/features/reports/ui/reports_screen.dart:15` | EXISTS |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| A1 | Route exists | `GoRoute(path: AppRoutes.reports, builder: ReportsScreen)` | `lib/core/routing/app_router.dart:305` | EXISTS | -- |
| A2 | Insurance report card | `InsuranceReportCard` widget in reports screen Column | `lib/features/reports/ui/reports_screen.dart:51` | EXISTS | -- |
| A3 | Location filter | `MultiSelectChipField` with `_locationsListProvider` | `lib/features/reports/ui/widgets/insurance_report_card.dart:80` | EXISTS | -- |
| A4 | Tag filter | `MultiSelectChipField` with `_tagsListProvider` | `lib/features/reports/ui/widgets/insurance_report_card.dart:120` | EXISTS | -- |
| A5 | Preview table before download | No preview table -- generates directly via `notifier.generate` | -- | MISSING | Major |
| A6 | Loading state | `state.isLoading` disables button + shows `CircularProgressIndicator` | `lib/features/reports/ui/widgets/insurance_report_card.dart:163` | EXISTS | -- |
| A7 | Empty state | Loading spinner on location/tag fetch; no explicit "no data" empty state | `lib/features/reports/ui/widgets/insurance_report_card.dart:81` | PARTIAL | Minor |
| A8 | Preview state | No preview rendering before download | -- | MISSING | Major |
| A9 | Download action | `notifier.generate` triggers report generation (opens URL or shares file) | `lib/features/reports/ui/widgets/insurance_report_card.dart:163` | EXISTS | -- |

**Sub-section A summary:** 7/9 items exist. 2 gaps (preview table + preview state).

---

## Sub-section B: Label Generator `/reports/label-generator` (Handoff lines 484-501)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/reports/label-generator` | NOT REGISTERED (separate route) | `lib/features/reports/ui/widgets/label_sheet_card.dart:16` (card within `/reports`) | PARTIAL |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| B1 | Separate route exists | No `/reports/label-generator` route -- label generation is a card within `/reports` | `lib/core/routing/app_router.dart:305` (only `/reports`) | PARTIAL | Minor |
| B2 | Label sheet dimensions and spacing | Not implemented -- no dimension/spacing inputs | -- | MISSING | Major |
| B3 | Rows/columns/margins inputs | Columns only via `SegmentedButton<int>` (1-4); no rows or margins | `lib/features/reports/ui/widgets/label_sheet_card.dart:179` | PARTIAL | Major |
| B4 | QR code sizing | Fixed at 80px via `QrImageView(size: 80)` -- no user control | `lib/features/reports/ui/widgets/label_sheet_card.dart:304` | MISSING | Minor |
| B5 | Start position/count | From/To ID fields (`_fromController`, `_toController`) with validation | `lib/features/reports/ui/widgets/label_sheet_card.dart:128` | EXISTS | -- |
| B6 | Replace-Hoomi behavior (5 modes) | Not implemented -- no mode selector | -- | MISSING | Major |
| B7 | Custom replacement text | Not implemented | -- | MISSING | Major |
| B8 | Paginated printable pages | Single `RepaintBoundary` PNG capture via `_QrLabelGrid` -- not paginated | `lib/features/reports/ui/widgets/label_sheet_card.dart:225` | PARTIAL | Minor |
| B9 | Labels show QR code | `QrImageView` in `_QrLabelGrid` | `lib/features/reports/ui/widgets/label_sheet_card.dart:304` | EXISTS | -- |
| B10 | Labels show asset ID | `Text(assetId.toString())` below QR code | `lib/features/reports/ui/widgets/label_sheet_card.dart:310` | EXISTS | -- |
| B11 | Labels show item name | Not shown -- only asset ID number | -- | MISSING | Major |
| B12 | Labels show location | Not shown -- only asset ID number | -- | MISSING | Major |

**Sub-section B summary:** 3/12 exist, 2 partial, 7 missing. Significant feature gaps in label customization.

---

## Sub-section C: Settings Tools `/settings/tools` (Handoff lines 503-526)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/settings/tools` | `AppRoutes.settingsTools` = `/settings/tools` | `lib/features/settings/ui/tools_screen.dart:12` | EXISTS |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| C1 | Route exists | `GoRoute(path: 'tools', builder: ToolsScreen)` | `lib/core/routing/app_router.dart:219` | EXISTS | -- |
| C2 | Asset labels link -> `/reports/label-generator` | No link to reports/label-generator -- not in tools screen | -- | MISSING | Minor |
| C3 | BOM download | Not in tools screen -- separate `BomReportCard` on `/reports` | `lib/features/reports/ui/widgets/bom_report_card.dart:10` | PARTIAL | Minor |
| C4 | Insurance report link -> `/reports` | Not in tools screen -- `InsuranceReportCard` on `/reports` | `lib/features/reports/ui/widgets/insurance_report_card.dart:25` | PARTIAL | Minor |
| C5 | Import CSV | `ListTile` "Import from CSV" with `_onImportCsv` (FilePicker + controller) | `lib/features/settings/ui/tools_screen.dart:36` | EXISTS | -- |
| C6 | Export CSV | `ListTile` "Export as CSV" with `_onExportCsv` (Share.shareXFiles) | `lib/features/settings/ui/tools_screen.dart:28` | EXISTS | -- |
| C7 | Ensure asset IDs | `ListTile` "Ensure Asset IDs" with `_onRunUtility('ensure-asset-ids')` | `lib/features/settings/ui/tools_screen.dart:67` | EXISTS | -- |
| C8 | Ensure import references | Not implemented -- no "Ensure Import References" utility | -- | MISSING | Minor |
| C9 | Zero/repair datetime fields | `ListTile` "Zero Datetimes" with `_onRunUtility('zero-datetimes')` | `lib/features/settings/ui/tools_screen.dart:98` | EXISTS | -- |
| C10 | Set primary photo | `ListTile` "Set Primary Photos" with `_onRunUtility('set-primary-photos')` | `lib/features/settings/ui/tools_screen.dart:78` | EXISTS | -- |
| C11 | Create missing thumbnails | `ListTile` "Create Thumbnails" with `_onRunUtility('create-thumbnails')` | `lib/features/settings/ui/tools_screen.dart:88` | EXISTS | -- |
| C12 | Wipe inventory with confirmation | `_WipeConfirmDialog` requires typing "DELETE" to confirm | `lib/features/settings/ui/tools_screen.dart:284` | EXISTS | -- |

**Additional features in Flutter not in handoff:** Export Full Backup (zip) and Import Backup (with merge/replace/skip strategy) -- `_BackupModuleSheet` and `_ImportStrategySheet` at lines 327-443.

**Sub-section C summary:** 8/12 exist, 2 partial, 2 missing. Report tools section links missing but functionality exists on `/reports`.

---

## Sub-section D: Settings Imports `/settings/imports` (Handoff lines 527-533)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/settings/imports` | NOT REGISTERED (separate route) | -- | PARTIAL |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| D1 | Route exists | No `/settings/imports` route -- import/export is on `/settings/tools` | `lib/core/routing/app_router.dart` (no imports route) | PARTIAL | Minor |
| D2 | Export CSV | Available on `/settings/tools` via "Export as CSV" | `lib/features/settings/ui/tools_screen.dart:28` | EXISTS | -- |
| D3 | Import CSV dialog | Available on `/settings/tools` via "Import from CSV" with FilePicker | `lib/features/settings/ui/tools_screen.dart:36` | EXISTS | -- |

**Sub-section D summary:** 2/3 exist, 1 partial. Functionality consolidated into `/settings/tools` (valid platform adaptation).

---

## Sub-section E: Settings Trash `/settings/trash` (Handoff lines 534-536)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/settings/trash` | `AppRoutes.settingsTrash` = `/settings/trash` | `lib/features/settings/ui/trash_screen.dart:9` | EXISTS |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| E1 | Route exists | `GoRoute(path: 'trash', builder: TrashScreen)` | `lib/core/routing/app_router.dart:228` | EXISTS | -- |
| E2 | Trash items list (deleted last 30 days) | `ListView.builder` with trash items, shows name/location/date | `lib/features/settings/ui/trash_screen.dart:115` | EXISTS | -- |
| E3 | Empty state | `_buildEmptyState` with icon + title + hint | `lib/features/settings/ui/trash_screen.dart:70` | EXISTS | -- |

**Additional features in Flutter not in handoff:** Restore individual item (`_onRestore`), Restore all (`_onRestoreAll` with confirmation dialog), error/loading states, pull-to-refresh.

**Sub-section E summary:** 3/3 exist. Full coverage.

---

## Sub-section F: Shared Links `/settings/shares` and `/shared/:token` (Handoff lines 538-563)

### Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/settings/shares` | `AppRoutes.settingsShares` = `/settings/shares` | `lib/features/settings/ui/shares_screen.dart:10` | EXISTS |
| `/shared/:token` | NOT REGISTERED | -- | MISSING |

### Feature Audit

| # | Handoff Feature | Flutter Implementation | File:Line | Status | Severity |
|---|---|---|---|---|---|
| F1 | `/settings/shares` route exists | `GoRoute(path: 'shares', builder: SharesScreen)` | `lib/core/routing/app_router.dart:215` | EXISTS | -- |
| F2 | Create share | FAB triggers `_createShare` -> `notifier.createShare()` | `lib/features/settings/ui/shares_screen.dart:23` | EXISTS | -- |
| F3 | Optional location scope | `createShare()` calls repository but no location scope input in UI | `lib/features/settings/controllers/shares_controller.dart:67` | PARTIAL | Major |
| F4 | Optional expiry input | No expiry input in create share UI | -- | MISSING | Major |
| F5 | Share cards show scope/expiry/token | `ShareListTile` shows token preview, created date, expiry text | `lib/features/settings/ui/widgets/share_list_tile.dart:27` | EXISTS | -- |
| F6 | Copy link | `_copyLink` copies `$baseUrl/share/$token` to clipboard | `lib/features/settings/ui/widgets/share_list_tile.dart:91` | EXISTS | -- |
| F7 | Revoke share | `_buildRevokeButton` calls `notifier.revokeShare(share.id)` | `lib/features/settings/ui/widgets/share_list_tile.dart:114` | EXISTS | -- |
| F8 | `/shared/:token` route exists | NOT REGISTERED in app_router.dart | -- | MISSING | Critical |
| F9 | Empty layout, no auth shell | Not implemented | -- | MISSING | Critical |
| F10 | Loads shared inventory by token | Not implemented | -- | MISSING | Critical |
| F11 | Shows collection header + shared items | Not implemented | -- | MISSING | Critical |
| F12 | Handles invalid/expired token state | Not implemented | -- | MISSING | Critical |

**Sub-section F summary:** 5/12 exist, 1 partial, 6 missing. Public shared view (`/shared/:token`) entirely absent.

---

## Platform Adaptations

| Adaptation | Description | Impact |
|---|---|---|
| Label generator as card, not route | `/reports/label-generator` is a card within `/reports` instead of separate page | Low -- equivalent UX for mobile |
| Imports consolidated into tools | `/settings/imports` merged into `/settings/tools` screen | Low -- fewer navigation steps |
| Report tools on `/reports` not `/settings/tools` | BOM and insurance report cards live on `/reports` instead of tools hub links | Low -- reports are directly accessible |
| CSV export via Share sheet | Uses `Share.shareXFiles` instead of browser download | Expected -- mobile platform pattern |
| Backup module (extra) | Full backup/restore with module selection not in handoff | Positive -- exceeds handoff scope |

---

## Gap Summary

### Critical Gaps

| # | Feature | Sub-section | Recommendation |
|---|---|---|---|
| G1 | `/shared/:token` public view route | F | Add unauthenticated route with empty shell layout, token-based data loading, and invalid/expired handling |

### Major Gaps

| # | Feature | Sub-section | Recommendation |
|---|---|---|---|
| G2 | Insurance report preview table | A | Add preview DataTable between filter selection and download |
| G3 | Insurance report preview state | A | Add state for rendered preview before download action |
| G4 | Label sheet dimensions/spacing | B | Add dimension and spacing input fields to LabelSheetCard |
| G5 | Label rows/margins inputs | B | Add rows and margins alongside existing columns selector |
| G6 | Replace-Hoomi behavior modes (5) | B | Add dropdown/segmented control for 5 replace modes |
| G7 | Custom replacement text | B | Add TextField for custom replacement text |
| G8 | Labels show item name | B | Fetch item data and render name on each QR label |
| G9 | Labels show location | B | Fetch item data and render location on each QR label |
| G10 | Share create: location scope | F | Add location picker to create share flow |
| G11 | Share create: expiry input | F | Add date picker for optional share expiry |

### Minor Gaps

| # | Feature | Sub-section | Recommendation |
|---|---|---|---|
| G12 | Insurance report empty state | A | Add explicit "no items match filters" state |
| G13 | Label generator separate route | B | Optional -- card-within-reports is valid mobile adaptation |
| G14 | QR code sizing control | B | Add slider or field for QR size (currently fixed 80px) |
| G15 | Paginated label pages | B | Split label grid into printable pages |
| G16 | Tools: asset labels link | C | Add navigation link to reports/label-generator from tools |
| G17 | Tools: BOM download link | C | Add navigation link to reports BOM card from tools |
| G18 | Tools: insurance report link | C | Add navigation link to reports insurance card from tools |
| G19 | Tools: ensure import refs | C | Add "Ensure Import References" utility action |
| G20 | Imports as separate route | D | Optional -- consolidated into tools is valid adaptation |

---

## Coverage

| Sub-section | Exists | Partial | Missing | Total | Score |
|---|---|---|---|---|---|
| A: Reports `/reports` | 6 | 1 | 2 | 9 | 6/9 (67%) |
| B: Label Generator | 3 | 2 | 7 | 12 | 3/12 (25%) |
| C: Settings Tools | 8 | 2 | 2 | 12 | 8/12 (67%) |
| D: Settings Imports | 2 | 1 | 0 | 3 | 2/3 (67%) |
| E: Settings Trash | 3 | 0 | 0 | 3 | 3/3 (100%) |
| F: Shared Links | 5 | 1 | 6 | 12 | 5/12 (42%) |
| **Total** | **27** | **7** | **17** | **51** | **27/51 (53%)** |

Coverage: **27/51 (53%)**

Counting partials as half: **(27 + 3.5) / 51 = 30.5/51 (60%)**
