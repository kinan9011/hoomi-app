---
phase: 12
slug: item-detail-actions-sold-details-attachments
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-14
---

# Phase 12 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test (flutter_test) |
| **Config file** | pubspec.yaml test section |
| **Quick run command** | `flutter test test/features/items/ --no-pub` |
| **Full suite command** | `flutter test --no-pub` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/items/ --no-pub`
- **After each wave:** Run `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Before verification:** Run full suite + `dart run build_runner build --delete-conflicting-outputs`

---

## Wave 0 — Test Stubs Required

These test files must be created in Wave 0 before implementation begins:

- [ ] `test/features/items/duplicate_item_dialog_test.dart` — covers dialog checkbox states, confirm/cancel interactions, in-flight state
- [ ] `test/features/items/item_detail_sections_test.dart` — covers show/hide toggle, sold section conditional render, attachment type grouping

---

## Phase Requirements → Test Map

| Feature | Test File | Coverage |
|---------|-----------|----------|
| Duplicate item dialog | `test/features/items/duplicate_item_dialog_test.dart` | Dialog states, checkbox defaults, confirm flow, cancel flow |
| Show/hide toggle | `test/features/items/item_detail_sections_test.dart` | StateProvider toggle, null field hiding, section hiding |
| Sold section conditional | `test/features/items/item_detail_sections_test.dart` | Only renders when soldTime != null |
| Attachment categorization | `test/features/items/item_detail_sections_test.dart` | Type → section header mapping, empty section suppression |
| Primary photo star | Existing photo gallery test or new | Optimistic update, API call fired, revert on error |
| Repository methods | `test/features/items/items_repository_test.dart` | duplicateItem, saveAsTemplate, updateAttachment(primary) |
