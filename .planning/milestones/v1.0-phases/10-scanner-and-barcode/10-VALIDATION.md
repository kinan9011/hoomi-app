---
phase: 10
slug: scanner-and-barcode
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-14
---

# Phase 10 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter_test (built-in) + mocktail |
| **Config file** | none (Flutter default test discovery) |
| **Quick run command** | `flutter test test/features/scanner/ -x` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/scanner/ -x`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 10-01-01 | 01 | 1 | SCAN-01 | — | N/A | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |
| 10-01-02 | 01 | 1 | SCAN-01 | — | Desktop shows text field not camera | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |
| 10-01-03 | 01 | 1 | SCAN-01 | T-10-01 | UUID from hoomi:// URI validated with regex before API call | unit | `flutter test test/features/scanner/data/scanner_controller_test.dart` | ❌ W0 | ⬜ pending |
| 10-02-01 | 02 | 2 | SCAN-02 | T-10-01 | hoomi://item/{UUID} extracts UUID, calls fetchItem | unit | `flutter test test/features/scanner/data/scanner_controller_test.dart` | ❌ W0 | ⬜ pending |
| 10-02-02 | 02 | 2 | SCAN-02 | — | External barcode calls barcode search | unit | `flutter test test/features/scanner/data/scanner_controller_test.dart` | ❌ W0 | ⬜ pending |
| 10-02-03 | 02 | 2 | SCAN-02 | — | Match found → navigation pushed with correct item ID | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |
| 10-02-04 | 02 | 2 | SCAN-03 | — | No match → bottom sheet shown | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |
| 10-02-05 | 02 | 2 | SCAN-03 | T-10-02 | "Add Item" tap navigates to /items/new?barcode= with encoded value | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |
| 10-03-01 | 03 | 2 | SCAN-04 | — | QrLabelSheet renders QrImageView | widget | `flutter test test/features/scanner/ui/qr_label_sheet_test.dart` | ❌ W0 | ⬜ pending |
| 10-03-02 | 03 | 2 | SCAN-04 | — | QrPainter.toImageData() returns non-null PNG bytes > 0 | unit | `flutter test test/features/scanner/data/qr_label_exporter_test.dart` | ❌ W0 | ⬜ pending |
| 10-04-01 | 04 | 3 | SCAN-05 | — | ScannerScreen does not contain FeaturePlaceholderView | widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/scanner/ui/scanner_screen_test.dart` — stubs for SCAN-01, SCAN-02 (navigation), SCAN-03, SCAN-05
- [ ] `test/features/scanner/data/scanner_controller_test.dart` — stubs for SCAN-02 logic, UUID validation
- [ ] `test/features/scanner/data/qr_label_exporter_test.dart` — stubs for SCAN-04 export
- [ ] `test/features/scanner/ui/qr_label_sheet_test.dart` — stubs for SCAN-04 widget

*Framework: flutter_test already available. Mocktail must be in dev_dependencies.*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Camera preview renders correctly on physical device | SCAN-01 | Requires hardware camera; not mockable in test | Open scanner tab on real phone; verify full-screen camera with dark overlay and 280dp transparent scan window |
| Torch button lights up physical LED | SCAN-01 | Hardware-dependent | Tap torch icon on real device in dim light; verify LED toggles |
| Gallery save persists image to Photos app | SCAN-04 | Filesystem/OS integration | Tap "Save to Gallery" from QR label sheet; open Photos app and verify image is present |
| OS share sheet appears on share button | SCAN-04 | OS UI component; no widget test equivalent | Tap "Share" from QR label sheet; verify native share picker appears |
| Scan a real physical barcode (UPC/EAN) | SCAN-02 | Requires physical barcode to scan | Point camera at product barcode; verify lookup proceeds |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
