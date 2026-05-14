# Phase 10: Scanner and Barcode - Context

**Gathered:** 2026-05-14
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 10 delivers a fully functional QR/barcode scanner replacing the existing placeholder. It includes: a camera preview scanner screen with torch toggle, scan-to-find (scans a Hoomi QR or external barcode → navigates directly to matched item detail), scan-to-add (no match → bottom sheet prompting item creation with barcode pre-filled), QR label generation accessible from item detail (renders QR + item name, exportable via save-to-gallery and share sheet), and replacement of the `/scan` route placeholder with the real implementation.

Phase 10 does NOT implement: cloud label printing, NFC support, batch scanning, item lending via QR, subscription gating on scanner features, or any web platform scanning.

</domain>

<decisions>
## Implementation Decisions

### QR Code Data Format
- **D-01:** Hoomi-generated QR codes embed the item UUID using the URI scheme `hoomi://item/{UUID}`. Short, unambiguous, works offline for routing.
- **D-02:** Scanner recognizes BOTH Hoomi QR codes (`hoomi://item/...`) AND standard external barcodes (UPC/EAN). External barcode → search items by `barcode` field. Match → navigate to item. No match → scan-to-add with barcode pre-filled.
- **D-03:** Item model gets a nullable `barcode` string field added in this phase. Used by both scan-to-find (lookup by barcode) and scan-to-add (pre-fill on item creation form).

### Scan Result UX
- **D-04:** Successful match (Hoomi QR or external barcode) → **immediate navigation** to item detail. Camera stops, router pushes item detail screen. No confirmation dialog.
- **D-05:** No match found (barcode unknown, or Hoomi QR for non-existent item) → **bottom sheet** "Not found — Add item?" with a single 'Add Item' button. Tapping opens item creation form with `barcode` field pre-filled.
- **D-06:** Invalid/non-Hoomi code that also has no barcode match → **snackbar** message "Unknown code — not a Hoomi item". Scanner stays active.
- **D-07:** Scanner screen includes a **torch/flashlight toggle** button overlaid on the camera preview. Uses `mobile_scanner`'s native torch control.

### QR Label Generation
- **D-08:** QR label generation is accessible from **item detail screen only** (not from the scanner screen). A 'Generate QR Label' button on item detail opens a label view/bottom sheet.
- **D-09:** Export options: **save to gallery** (requires gallery write permission) AND **native OS share sheet** (AirDrop, messaging, print via AirPrint, etc.). Two separate buttons.
- **D-10:** QR label layout: QR code widget (from `qr_flutter`) with item name as a text label below. White background. Clean and printable.

### Subscription Gating
- **D-11:** Scanner feature is **fully free** for all users. No `SubscriptionGuard` applied to any scanner or QR label functionality.
- **D-12:** Scanner requires **authentication** — scanner tab is not visible to unauthenticated users. Consistent with full app auth requirement.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Roadmap and Requirements
- `.planning/ROADMAP.md` — Phase 10 goal, plans (10.1–10.4), requirement traceability
- `.planning/REQUIREMENTS.md` — SCAN-01 to SCAN-05 (5 scanner requirements to fulfill)

### Prior Phase Context
- `.planning/phases/09-payments-and-subscriptions/09-CONTEXT.md` — SubscriptionGuard decisions (D-11 confirms scanner is NOT gated; no guard applied here)

### Current Code to Modify
- `lib/features/scanner/ui/scanner_screen.dart` — existing placeholder to replace (SCAN-05)
- `lib/core/routing/app_router.dart` — `/scan` route already wired; no route changes needed
- `lib/core/routing/navigation_destinations.dart` — `scan` destination already exists
- `pubspec.yaml` — `mobile_scanner: ^6.0.2` and `qr_flutter: ^4.1.0` already present; no new packages needed
- `lib/features/items/models/` — item model to extend with nullable `barcode` field (D-03)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/scanner/ui/scanner_screen.dart` — placeholder StatelessWidget; replace body with real scanner
- `lib/features/payments/ui/widgets/subscription_guard.dart` — NOT applied in this phase (D-11), but pattern shows how to wrap gated content if needed later
- `lib/core/widgets/feature_placeholder_view.dart` — used by current placeholder; no longer needed in scanner once real implementation lands
- `mobile_scanner: ^6.0.2` — provides `MobileScanner` widget, `MobileScannerController`, torch control, scan result callbacks
- `qr_flutter: ^4.1.0` — provides `QrImageView` widget for QR label rendering

### Established Patterns
- Feature-first directory structure: `lib/features/scanner/{data,models,ui}/` — add `data/` and `models/` subdirectories following items/payments pattern
- Riverpod for state: use `StateNotifierProvider` or `AsyncNotifierProvider` for scanner state (scan mode, result, torch state)
- GoRouter for navigation: scanner result navigates via `context.push('/items/{id}')` or `context.push('/items/new?barcode={code}')`
- Freezed for models: item model extension should follow existing Freezed pattern in `lib/features/items/models/`

### Integration Points
- `lib/features/items/` — scanner calls item lookup by barcode; item creation form receives pre-filled barcode
- `lib/core/routing/app_router.dart` — `/scan` route already points to `ScannerScreen`; item detail and create routes already exist for scan-to-find/scan-to-add navigation
- Camera permission: `mobile_scanner` handles permission requests on first launch; add `NSCameraUsageDescription` (iOS) if not already present

</code_context>

<specifics>
## Specific Ideas

- QR label bottom sheet on item detail shows a rendered `QrImageView` with item name below; two export buttons (save to gallery, share). White background optimized for printing.
- Scan overlay on camera preview should show a targeting reticle/frame (standard scanner UX — mobile_scanner supports overlay customization).
- Bottom sheet for "not found" case is minimal: scanned code displayed, single 'Add Item' CTA button, dismiss option.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 10-Scanner-and-Barcode*
*Context gathered: 2026-05-14*
