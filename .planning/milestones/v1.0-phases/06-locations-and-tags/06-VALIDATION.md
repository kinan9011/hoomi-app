---
phase: 6
slug: locations-and-tags
status: approved
nyquist_compliant: true
wave_0_complete: true
created: 2026-05-12
---

# Phase 6 - Validation Strategy

Per-phase validation contract for feedback sampling during execution.

## Test Infrastructure

| Property | Value |
|----------|-------|
| Framework | Flutter test |
| Config file | `pubspec.yaml`, `analysis_options.yaml` |
| Quick run command | `flutter test test/features/locations test/features/tags` |
| Full suite command | `flutter test` |
| Estimated runtime | 90-240 seconds |

## Sampling Rate

- After every task commit: run the focused command listed in the task's `<automated>` verify block.
- After every plan wave: run `flutter test test/features/locations test/features/tags`.
- Before `$gsd-verify-work`: run `flutter gen-l10n`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze --no-fatal-infos`, `flutter test test/features/locations test/features/tags test/features/items`, and `flutter test`.
- Max feedback latency: 240 seconds for focused taxonomy and items tests.

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|--------|
| 06-01-01 | 01 | 1 | LOCT-01 | T-06-01 | Backend taxonomy JSON maps to typed models | unit | `flutter test test/features/locations/location_models_test.dart test/features/tags/tag_models_test.dart` | pending |
| 06-01-02 | 01 | 1 | LOCT-01 | T-06-02 | Tree with item nodes normalizes to recursive counts | unit | `flutter test test/features/locations/location_models_test.dart` | pending |
| 06-02-01 | 02 | 2 | LOCT-02 | T-06-03 | Repository calls exact `/locations` and `/tags` endpoints | unit | `flutter test test/features/locations/locations_repository_test.dart test/features/tags/tags_repository_test.dart` | pending |
| 06-02-02 | 02 | 2 | LOCT-02 | T-06-04 | Controller preserves data during refresh and CRUD failures | unit | `flutter test test/features/locations/taxonomy_controller_test.dart` | pending |
| 06-03-01 | 03 | 3 | LOCT-03 | T-06-05 | Location tree starts collapsed and exposes expansion state | widget | `flutter test test/features/locations/locations_screen_test.dart` | pending |
| 06-03-02 | 03 | 3 | LOCT-03 | T-06-06 | Location create/edit/delete flows are guarded and localized | widget | `flutter test test/features/locations/locations_screen_test.dart` | pending |
| 06-04-01 | 04 | 4 | LOCT-04 | T-06-07 | Tag board supports inline create/edit and color validation | widget | `flutter test test/features/tags/tag_board_test.dart` | pending |
| 06-04-02 | 04 | 4 | LOCT-04 | T-06-08 | Tag delete confirmation handles usage counts/fallbacks | widget | `flutter test test/features/tags/tag_board_test.dart` | pending |
| 06-05-01 | 05 | 5 | LOCT-04, INTG-02 | T-06-09 | Reusable pickers preserve selected IDs and names | widget | `flutter test test/features/locations/taxonomy_picker_test.dart` | pending |
| 06-06-01 | 06 | 6 | LOCT-04, INTG-02 | T-06-10 | Items filters and bulk actions use pickers, not manual ID fields | widget/unit | `flutter test test/features/items test/features/locations/taxonomy_picker_test.dart` | pending |
| 06-06-02 | 06 | 6 | LOCT-01 to LOCT-04, INTG-05 | T-06-11 | Generated code, l10n, routing, and analysis are current | integration | `flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs && flutter analyze --no-fatal-infos && flutter test` | pending |

## Wave 0 Requirements

Existing Flutter test infrastructure covers the phase. No separate Wave 0 scaffold is required because Phase 6 plans create focused tests alongside the code they verify.

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Linux smoke run | INTG-05 | Requires a runnable desktop session and configured backend/auth environment | Run `flutter run -d linux`, sign in if needed, open Locations, create/edit/delete a location and tag against a disposable account, then open Items filters and bulk actions to verify picker surfaces render without overflow. |

## Validation Sign-Off

- [x] All tasks have automated verification.
- [x] Sampling continuity: no 3 consecutive tasks without automated verify.
- [x] Wave 0 covers all missing scaffolding.
- [x] No watch-mode flags.
- [x] Feedback latency target is less than 240 seconds for focused tests.
- [x] `nyquist_compliant: true` set in frontmatter.

