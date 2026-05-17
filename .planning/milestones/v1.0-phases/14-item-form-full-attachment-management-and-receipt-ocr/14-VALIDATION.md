---
phase: 14
slug: item-form-full-attachment-management-and-receipt-ocr
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-15
---

# Phase 14 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `flutter_test` (Flutter SDK) + `mocktail ^1.0.5` |
| **Config file** | `pubspec.yaml` `dev_dependencies` |
| **Quick run command** | `flutter test test/features/items/item_form_controller_test.dart` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/items/item_form_controller_test.dart`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 14-01-01 | 01 | 1 | ATT-01 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-01-02 | 01 | 1 | ATT-02 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-01-03 | 01 | 1 | ATT-03 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-02-01 | 02 | 2 | ATT-04 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-02-02 | 02 | 2 | ATT-05 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-02-03 | 02 | 2 | ATT-06 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-03-01 | 03 | 2 | ATT-07 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-03-02 | 03 | 2 | ATT-08 | — | N/A | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing | ⬜ pending |
| 14-04-01 | 04 | 3 | ATT-09 | — | MIME type enforced per category | manual | — | N/A | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/items/item_form_controller_test.dart` — extend with ATT-01 through ATT-08 test cases
- [ ] Register `OcrReceiptResult` fallback value in `setUpAll` if controller tests mock it

*(Existing test infrastructure covers the framework; no new test files required — extend existing.)*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| file_picker MIME filtering per category | ATT-09 | OS-level file dialog cannot be automated with flutter_test | Open form, tap Add attachment, select each category, verify file picker shows correct file types |
| Receipt OCR auto-fill snackbar | ATT-05 | Requires live backend OCR endpoint | Upload a receipt image, verify fields pre-fill and snackbar appears with Undo |
| Drag-and-drop photo reorder (desktop) | ATT-03 | Platform integration test | On desktop, drag photo thumbnails, save, verify new order persists |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
