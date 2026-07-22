---
phase: 154
plan: 02
status: complete
date: 2026-07-21
commit_count: 2
---

# Plan 154-02: QR Payload Mapping + Badge Widget + l10n

## Outcome

- New pure-Dart utility `qrPayloadsFor({mode, spoolId, baseUrl})` in `lib/features/printing/data/printing_qr_renderer.dart` returns the documented URI list per `QRDisplayMode` (DOC-04): `webscheme` → `['WEB+HOOMI:S-{id}']`, `url` → `['{baseUrl}/printing/spools/{id}']`, `both` → both URIs in `[webscheme, url]` order, `none` → `[]`. Modes requiring a URL throw `MissingBaseUrlException` when baseUrl is null, empty, or whitespace.
- `MissingBaseUrlException` is a top-level Dart `Exception` carrying the mode for callers that want to react differently per mode.
- Trailing slash on `baseUrl` is stripped before joining the path.
- `PrintingQrBadge` widget renders 0/1/2 `QrImageView`s for the resolved payloads. When `MissingBaseUrlException` is thrown, the widget renders the inline `printingQrMissingBaseUrl` message instead — never crashes, never draws a broken QR.
- No changes to `printing_label_sheet.dart` (the existing PNG-fetch path stays intact for the host-rendered label).
- New l10n key `printingQrMissingBaseUrl` in all 3 .arb files + regenerated localizations.

## Test Results

- **Pure-function tests:** 14/14 pass (4 modes × 3 baseUrl states + trailing slash + ID interpolation + exception toString).
- **Widget tests:** 4/4 pass (webscheme renders 1 QR; both renders 2; url+null baseUrl renders fallback text; none renders nothing).
- **Analyzer:** clean for new files.

## Commits

1. `test(154-02): add QR renderer and badge widget tests`
2. `feat(154-02): add QR payload mapping utility, badge widget, and l10n key`

## Deviations

- Added 1 extra case (`url mode throws when baseUrl is whitespace only`) on top of the planned 11 — `_spoolUrl` strips via `trim().isEmpty`, so whitespace-only baseUrl should also throw. Worth one extra test for the boundary.

## Requirements Addressed

- QR-01: pure-function mapping utility ✓
- QR-02: trailing-slash normalization ✓
- QR-03: badge widget renders 0/1/2 QRs ✓
- QR-04: `MissingBaseUrlException` + inline fallback ✓
- QR-05: no changes to label sheet ✓
- EVT-13 (partial): QR fallback widget test ✓