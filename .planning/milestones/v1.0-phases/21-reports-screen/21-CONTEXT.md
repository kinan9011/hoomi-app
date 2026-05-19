# Phase 21: Reports Screen - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Add a reports screen for generating insurance reports, label sheets, and bill of materials. The screen lives at `/reports` and is reachable from the module drawer. It contains 3 report cards in a single scrollable view. Backend endpoints: `GET /v1/reporting/insurance` (→ PDF bytes) and `GET /v1/reporting/bill-of-materials` (→ CSV bytes). Label sheet generator is client-side using `qr_flutter` + `RepaintBoundary.toImage` → PNG.

</domain>

<decisions>
## Implementation Decisions

### Screen Layout & Navigation
- 3 report type cards in a single scrollable ListView (consistent with analytics pattern)
- Module drawer navigation entry (matches calendar, analytics placement)
- Each report card is always expanded — forms are short, no collapse needed
- LayoutBuilder responsive padding: compact/medium/expanded breakpoints matching analytics screen

### Insurance Report Flow
- Location filter: multi-select picker using existing locations from `locationsRepositoryProvider` — selected locations shown as dismissible chips below picker
- Tag filter: multi-select picker using existing tags from `tagsRepositoryProvider` — same chip pattern
- Insured-only toggle: Switch row
- Generate button → CircularProgressIndicator → share PDF bytes via `share_plus` (XFile from temp directory)
- Inline error message below generate button with retry (no full-screen error)
- Empty filters allowed — generates report for all items

### Label Sheet Generator
- Client-side rendering: render QR code grid using `qr_flutter` widgets inside a `RepaintBoundary`, capture with `toImage()` → PNG bytes → share via share_plus
- Parameters: asset ID range (from/to integer), columns count (1-4)
- Show item name below each QR code (label text)
- QR code content: raw asset ID string (matches backend label maker convention)
- Export format: PNG image

### Bill of Materials
- Single "Download CSV" ElevatedButton with loading state (disabled + CircularProgressIndicator while loading)
- Post-download: share CSV bytes via share_plus (cross-platform, no storage permission needed)
- Card shows brief description text above button
- Button-scoped circular progress (not full card shimmer)

### Claude's Discretion
- Exact multi-select picker widget implementation (DropdownButton, ModalBottomSheet, or inline chip select)
- Color palette for cards (use HoomiCard elevation + theme defaults)
- Exact ARB key naming for new reports-specific strings
- Asset ID range validation (max range cap to prevent huge image renders)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/widgets/hoomi_card.dart` — card widget for section containers
- `lib/features/locations/data/locations_repository.dart` — `locationsRepositoryProvider`, `LocationsRepository.getAll()`
- `lib/features/tags/data/tags_repository.dart` — `tagsRepositoryProvider`, `TagsRepository.getAll()`
- `lib/core/api/dio_provider.dart` — `dioProvider`
- `lib/core/api/api_error_mapper.dart` — `ApiErrorMapper`, `_guard()` pattern
- `share_plus` ^10.1.4 — `Share.shareXFiles([XFile(path)])` for cross-platform share
- `path_provider` ^2.1.5 — `getTemporaryDirectory()` for temp PDF/CSV/PNG files
- `qr_flutter` ^4.1.0 — `QrImageView(data: assetId, size: 80)` for QR codes

### Established Patterns
- Repository with `_guard()` wrapper for all HTTP calls
- `StateNotifier` + `@riverpod` codegen for controller state
- `DashboardSection<T>` for async section state (loading/loaded/failure/empty)
- Feature-first: `lib/features/reports/data/`, `lib/features/reports/models/`, `lib/features/reports/ui/`
- `GoRoute(path: '/reports', builder: (ctx, state) => const ReportsScreen())` in `app_router.dart`
- Module drawer entry in `navigation_destinations.dart`

### Integration Points
- Route: add `/reports` GoRoute in `lib/core/routing/app_router.dart`
- Navigation: add Reports destination to `lib/core/routing/navigation_destinations.dart` (module drawer)
- `dioProvider` from `lib/core/api/dio_provider.dart`
- `locationsRepositoryProvider` from locations feature
- `tagsRepositoryProvider` from tags feature

</code_context>

<specifics>
## Specific Ideas

- Insurance report: `GET /v1/reporting/insurance?location_id=UUID,UUID&tag_id=UUID,UUID&insured_only=true` — comma-separated UUIDs, returns `application/pdf` bytes
- Bill of materials: `GET /v1/reporting/bill-of-materials` — returns `text/csv` bytes, no query params
- Label generator is fully client-side — no backend call; renders QR grid from asset ID range
- `share_plus` share sheet: write bytes to `${tempDir}/filename` → `Share.shareXFiles([XFile(path)])`
- Label sheet cap: limit range to max 100 labels to prevent OOM during image capture

</specifics>

<deferred>
## Deferred Ideas

- Insurance report table preview before download — deferred (PDF preview requires additional package)
- Full label sheet parameters (dimensions, padding, skip count, bordered, location row) — deferred, MVP uses simplified form
- Save to device downloads folder — deferred (requires platform-specific storage permissions)
- Custom date range for reports — not supported by backend API

</deferred>
