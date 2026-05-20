# Phase 45: Reports, Tools & Shared Links — Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Label generator exposes all web configuration options; BOM and insurance reports download correctly; all data-action tools run from Settings → Tools; and the public shared-item viewer (`/shared/:token`) works without authentication.

**Requirements:** RPT-01, RPT-02, RPT-03, RPT-04, SHARE-01, SHARE-02

**Gap analysis (what's missing vs existing codebase):**
- RPT-01: LabelSheetCard exists but only has fromId/toId/columns — missing sheet dimensions, margins, QR size, replace-Hoomi modes (5), custom replacement text
- RPT-02: BomReportCard + getBomCsv() — already complete, no changes needed
- RPT-03: InsuranceReportCard + getInsurancePdf() — already complete, no changes needed
- RPT-04: ToolsScreen has ensure-asset-ids, set-primary-photos, create-thumbnails, zero-datetimes — missing `ensure-import-refs` utility action
- SHARE-01: No `/shared/:token` route, no feature dir, completely missing
- SHARE-02: SharesScreen exists with list/copy/revoke — missing create-with-options (expiry); current createShare() sends empty body `{}`

</domain>

<decisions>
## Implementation Decisions

### D-01: Label Sheet — Options Layout
Expand `LabelSheetCard` in-place with a collapsible "Advanced Options" `ExpansionTile` below existing fromId/toId/columns fields. All new options live inside it. Keeps one card, no navigation.

### D-02: Label Sheet — Replace-Hoomi Modes
`DropdownButtonFormField<String>` with 5 named values:
- `'none'` → "No replacement"
- `'all'` → "Replace all text"
- `'hoomi-only'` → "Replace only 'Hoomi'"
- `'custom'` → "Custom text replacement"
- `'regex'` → "Regex replacement"
When mode is `'custom'` or `'regex'`, show a `TextFormField` for the replacement pattern.

### D-03: Label Sheet — Numeric Fields
`TextFormField` with `keyboardType: TextInputType.number` + `inputFormatters: [FilteringTextInputFormatter.digitsOnly]`. Fields: sheet width (mm), sheet height (mm), rows, cols, top margin (mm), left margin (mm), QR size (px), start position (label #), label count.

### D-04: Label Sheet — Generation Target
Keep existing client-side PNG capture via `RepaintBoundary`. No new server API needed. All new config fields feed into the rendered widget before capture.

### D-05: Shared Viewer — Route
`/shared/:token` added as a **top-level GoRoute** in `app_router.dart` — outside the `StatefulShellRoute` auth shell. No login required. Route constant: `AppRoutes.sharedView = '/shared/:token'` (or `/shared`).

### D-06: Shared Viewer — Content
`SharedItemViewerScreen` — read-only `ListView` of item cards (name, photo, assetId, location). Items fetched by the share token. Shows share scope info in a header (e.g., "Shared collection" or filtered by location/tag).

### D-07: Shared Viewer — Error State
Full-screen error using existing `ErrorView` widget pattern: icon + message + action button ("Back to app" → `context.go('/')`). Handles: invalid token (404), expired token (410 or date check), network error.

### D-08: Shared Viewer — Data Layer
New `SharedViewRepository` (or method on existing `ReportsRepository`) using a **separate Dio instance without auth interceptors** — plain GET `/api/v1/shared/:token` (no `Authorization` header). New `SharedItem` model for the public response shape.

### D-09: Create Share — UI
Bottom sheet (`showModalBottomSheet`) triggered by the FAB in `SharesScreen`. Contains:
- Optional expiry: `ListTile` with date picker (shows "No expiry" when unset)
- "Create Share" `FilledButton` at bottom
- No scope pickers (locationId/tagIds deferred to future phase)

### D-10: Create Share — API
Add `CreateShareRequest` freezed model with `DateTime? expiresAt`. Update `SettingsRepository.createShare(CreateShareRequest req)` to POST the request body. Update `SharesController.createShare(DateTime? expiresAt)`.

### D-11: Tools — Missing Utility
Add `ensure-import-refs` action to `ToolsScreen` Utilities section:
```dart
ListTile(
  leading: const Icon(Icons.numbers_outlined),
  title: const Text('Ensure Import References'),
  subtitle: const Text('Backfill missing import source IDs'),
  onTap: state.isSubmitting ? null : () => _onRunUtility(context, ref, 'ensure-import-refs'),
)
```

### D-12: Scope Pickers — Deferred
Location/tag scope pickers for create share deferred. `CreateShareRequest` model includes the fields for future use but the UI only exposes expiry.

### Claude's Discretion
- Exact sheet dimension defaults (A4: 210×297mm, letter: 216×279mm — pick A4 as default)
- Column count in label preview grid — follow existing `columns` field
- `SharedItem` model field names — infer from API response or use sensible defaults matching `Item` model patterns
- Whether `SharedViewRepository` is a new file or added to `ReportsRepository` — new file preferred for clarity

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/reports/ui/widgets/label_sheet_card.dart` — extend in place
- `lib/features/reports/ui/controllers/label_sheet_controller.dart` — add new state fields
- `lib/features/reports/data/reports_repository.dart` — add `getSharedItems()` or new file
- `lib/features/settings/controllers/shares_controller.dart` — update createShare signature
- `lib/features/settings/data/settings_repository.dart` — update createShare API call
- `lib/features/settings/models/settings_models.dart` — add CreateShareRequest
- `lib/features/settings/ui/shares_screen.dart` — add bottom sheet trigger
- `lib/features/settings/ui/tools_screen.dart` — add ensure-import-refs ListTile
- `lib/core/routing/app_router.dart` — add /shared/:token top-level route
- `lib/core/widgets/error_view.dart` — reuse for shared viewer error state
- `lib/core/api/dio_provider.dart` — reference for creating unauthenticated Dio

### Established Patterns
- `ConsumerStatefulWidget` for widgets with local state + Riverpod (LabelSheetCard already uses this)
- `StateNotifierProvider` for controllers
- `freezed` models for data classes
- `AuthErrorBanner` / `_InlineErrorRow` for errors
- `HoomiColors`, `HoomiSpacing` tokens throughout
- `ListTile` with `const Icon` + trailing `CircularProgressIndicator` for utility actions
- `showModalBottomSheet` for action sheets (used in tools_screen for import strategy)

### Integration Points
- `app_router.dart` line ~334: reports route; add shared route nearby as top-level
- `tools_screen.dart` line ~64-108: Utilities section — insert new ListTile
- `shares_screen.dart`: FAB triggers createShare — change to open bottom sheet
- `LabelSheetState`: add new fields for advanced config

</code_context>

<specifics>
## Specific Ideas

- Label advanced options should default to sensible values (A4, 2 cols, 10mm margins, 80px QR) so the card works without user touching advanced options
- The public shared viewer is a new feature with no existing code — needs new screen, controller, repository, model, and route
- The `/shared/:token` route must be truly public — ensure GoRouter redirect logic doesn't intercept it and redirect to login
- `ensure-import-refs` API action string: use `'ensure-import-refs'` (consistent with kebab-case pattern in existing utilities)

</specifics>

<deferred>
## Deferred Ideas

- Location/tag scope pickers in create share dialog
- Share analytics (view count per share)
- QR code scan to open shared view directly
- Server-side PDF generation for label sheets

</deferred>
