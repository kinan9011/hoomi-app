---
phase: 7
slug: item-detail-and-crud
status: draft
nyquist_compliant: true
wave_0_complete: true
created: 2026-05-13
---

# Phase 7 - Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test with `flutter_test`, `mocktail`, Freezed/json_serializable generation |
| **Config file** | `pubspec.yaml` |
| **Quick run command** | `flutter test test/features/items` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~120 seconds |

## Sampling Rate

- **After every task commit:** Run the focused command named in the task's `<verify>` block.
- **After every plan wave:** Run `flutter test test/features/items test/core/routing/app_router_test.dart`.
- **Before `$gsd-verify-work`:** Run `flutter gen-l10n`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze --no-fatal-infos`, and `flutter test`.
- **Max feedback latency:** 180 seconds for focused checks, 300 seconds for full checks.

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 07-01-01 | 01 | 1 | CRUD-01 | T-07-01 | Full item data parsed without trusting missing fields | unit | `flutter test test/features/items/item_models_test.dart` | yes | pending |
| 07-01-02 | 01 | 1 | CRUD-04 | T-07-02 | Repository uses exact authorized backend paths | unit | `flutter test test/features/items/items_repository_test.dart` | yes | pending |
| 07-02-01 | 02 | 2 | CRUD-02, CRUD-04 | T-07-04 | Detail load and refresh preserve useful data | unit | `flutter test test/features/items/item_detail_controller_test.dart` | W0 missing | pending |
| 07-02-02 | 02 | 2 | CRUD-04 | T-07-05 | Delete requires explicit state transition and error handling | unit | `flutter test test/features/items/item_detail_controller_test.dart` | W0 missing | pending |
| 07-03-01 | 03 | 3 | CRUD-02 | T-07-07 | Detail UI exposes no unsafe/deferred functional actions | widget | `flutter test test/features/items/item_detail_screen_test.dart` | W0 missing | pending |
| 07-04-01 | 04 | 3 | CRUD-03 | T-07-10 | Required fields block invalid save attempts | widget/unit | `flutter test test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart` | W0 missing | pending |
| 07-05-01 | 05 | 4 | CRUD-04 | T-07-13 | Media uploads use multipart fields and partial failure is visible | unit/widget | `flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart` | W0 missing | pending |
| 07-06-01 | 06 | 5 | INTG-01, INTG-02, INTG-03 | T-07-16 | Nested item routes stay authenticated and invalidate prior surfaces | integration/widget | `flutter test test/core/routing/app_router_test.dart test/features/items/items_list_screen_test.dart test/features/dashboard/dashboard_screen_test.dart` | partial | pending |
| 07-07-01 | 07 | 6 | CRUD-01 to CRUD-04, INTG-01 to INTG-03 | T-07-19 | Generated code, localization, analysis, and full tests pass | full | `flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs && flutter analyze --no-fatal-infos && flutter test` | yes | pending |

*Status values: pending, green, red, flaky*

## Wave 0 Requirements

- [ ] `test/features/items/item_detail_controller_test.dart` - controller load/delete/refresh coverage.
- [ ] `test/features/items/item_detail_screen_test.dart` - detail UI coverage.
- [ ] `test/features/items/item_form_controller_test.dart` - form state and save sequencing coverage.
- [ ] `test/features/items/item_form_screen_test.dart` - required field and picker coverage.
- [ ] `test/features/items/item_media_test.dart` - multipart/media behavior coverage.

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Native attachment preview/download handoff | CRUD-04 | Platform file opening varies by desktop/mobile OS | In a smoke run, open an existing attachment from detail and confirm a localized unavailable/error state appears if the platform cannot preview it. |
| Camera/gallery picker behavior | CRUD-03, CRUD-04 | Device file/camera permissions cannot be fully proven by headless widget tests | On a simulator/device, choose a photo, save/create item, and verify queued upload feedback and primary-photo state. |
| Linux smoke run | INTG-05 | Requires local desktop runtime | Run `flutter run -d linux` when feasible and record result in `07-07-SUMMARY.md`. |

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies.
- [x] Sampling continuity: no 3 consecutive tasks without automated verify.
- [x] Wave 0 covers all missing references.
- [x] No watch-mode flags.
- [x] Feedback latency target < 300s.
- [x] `nyquist_compliant: true` set in frontmatter.

**Approval:** pending
