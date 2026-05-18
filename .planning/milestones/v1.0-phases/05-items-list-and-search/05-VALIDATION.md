---
phase: 5
slug: items-list-and-search
status: approved
nyquist_compliant: true
wave_0_complete: true
created: 2026-05-09
---

# Phase 5 - Validation Strategy

Per-phase validation contract for feedback sampling during execution.

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test |
| **Config file** | `pubspec.yaml`, `analysis_options.yaml` |
| **Quick run command** | `flutter test test/features/items` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~60-180 seconds |

## Sampling Rate

- **After every task commit:** Run the focused command listed in the task's `<automated>` verify block.
- **After every plan wave:** Run `flutter test test/features/items`.
- **Before `$gsd-verify-work`:** `flutter gen-l10n`, build runner, `flutter analyze --no-fatal-infos`, `flutter test test/features/items`, and `flutter test` must be green.
- **Max feedback latency:** 180 seconds for focused items tests.

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 05-01-01 | 01 | 1 | ITEM-01 | T-05-01 | Backend JSON parsed into typed models | unit | `flutter test test/features/items/item_models_test.dart` | yes | pending |
| 05-01-02 | 01 | 1 | ITEM-01 | T-05-01 | Generated serializers stay current | codegen/unit | `dart run build_runner build --delete-conflicting-outputs && flutter test test/features/items/item_models_test.dart` | yes | pending |
| 05-02-01 | 02 | 2 | ITEM-02 | T-05-02 | Query params use backend names | unit | `flutter test test/features/items/items_repository_test.dart` | yes | pending |
| 05-02-02 | 02 | 2 | ITEM-02, ITEM-05 | T-05-03 | Bulk edit body uses allowed action strings | unit | `flutter test test/features/items/items_repository_test.dart` | yes | pending |
| 05-03-01 | 03 | 3 | ITEM-03 | T-05-04 | Query changes reset pagination | unit | `flutter test test/features/items/items_controller_test.dart` | yes | pending |
| 05-03-02 | 03 | 3 | ITEM-03, ITEM-05 | T-05-05 | Selection/bulk states preserve recovery paths | unit | `flutter test test/features/items/items_controller_test.dart` | yes | pending |
| 05-04-01 | 04 | 4 | ITEM-04 | T-05-06 | Search/filter UI uses localized controls | widget | `flutter test test/features/items/items_list_screen_test.dart` | yes | pending |
| 05-04-02 | 04 | 4 | ITEM-04 | T-05-06 | Filter panel exposes backend-ready filters | widget | `flutter test test/features/items/items_list_screen_test.dart` | yes | pending |
| 05-05-01 | 05 | 5 | ITEM-04 | T-05-07 | Cards remain display-only outside selection | widget | `flutter test test/features/items/items_list_screen_test.dart` | yes | pending |
| 05-05-02 | 05 | 5 | ITEM-03, ITEM-04 | T-05-08 | Load-more preserves existing results on failure | widget/unit | `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart` | yes | pending |
| 05-06-01 | 06 | 6 | ITEM-05 | T-05-09 | Long-press/tap selection is explicit | widget/unit | `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart` | yes | pending |
| 05-06-02 | 06 | 6 | ITEM-05 | T-05-10 | Bulk edit submits only supported actions | widget/unit | `flutter test test/features/items/items_controller_test.dart test/features/items/items_repository_test.dart` | yes | pending |
| 05-07-01 | 07 | 7 | ITEM-01 to ITEM-05 | T-05-11 | Localization and generated code are current | integration | `flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs && flutter analyze --no-fatal-infos` | yes | pending |
| 05-07-02 | 07 | 7 | ITEM-01 to ITEM-05 | T-05-12 | Full items test suite passes | integration | `flutter test test/features/items && flutter test` | yes | pending |

## Wave 0 Requirements

Existing infrastructure covers all phase requirements. No Wave 0 test scaffold is required because Phase 5 plans create focused tests alongside the code they verify.

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Linux smoke run | INTG-05 | Requires a runnable desktop session and configured app environment | Run `flutter run -d linux`, log in if needed, open Items, verify search/filter/card/pagination/selection surfaces render without overflow. |

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency < 180s for focused items tests
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** approved 2026-05-09
