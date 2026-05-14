---
phase: 11
slug: item-detail-tabs
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-14
---

# Phase 11 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test (flutter_test) |
| **Config file** | `pubspec.yaml` (dev_dependencies: flutter_test, mocktail) |
| **Quick run command** | `flutter test test/features/items/ --no-pub` |
| **Full suite command** | `flutter test --no-pub` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/items/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|--------|
| 11-01-01 | 01 | 1 | D-01,D-02 | — | N/A | unit | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-01-02 | 01 | 1 | D-09,D-10 | — | borrower name required before submit | unit | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-01-03 | 01 | 1 | D-06,D-07 | — | maintenance name required | unit | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-01-04 | 01 | 1 | D-12,D-13 | — | N/A | unit | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-02-01 | 02 | 1 | D-01,D-03 | — | N/A | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-02-02 | 02 | 1 | D-04,D-05 | — | lazy load on first switch only | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-03-01 | 03 | 2 | D-06,D-07,D-08 | — | delete requires confirmation | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-03-02 | 03 | 2 | D-09,D-10,D-11 | — | reload from API after mutation | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-04-01 | 04 | 2 | D-12,D-13 | — | N/A | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |
| 11-04-02 | 04 | 2 | D-02 | — | N/A | widget | `flutter test test/features/items/ --no-pub` | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/items/item_detail_tabs_test.dart` — stubs for D-01,D-02,D-03,D-04,D-05
- [ ] `test/features/items/maintenance_repository_test.dart` — stubs for D-06,D-07,D-08
- [ ] `test/features/items/lending_repository_test.dart` — stubs for D-09,D-10,D-11
- [ ] `test/features/items/activity_repository_test.dart` — stubs for D-12,D-13

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Swipe-to-delete on maintenance entries | D-08 | Dismissible gestures not reliably testable in headless flutter test | Open item detail, go to Maintenance tab, swipe a row left and confirm dialog appears |
| Swipe-to-return on lending records | D-11 | Dismissible gestures | Open item detail, go to Lending tab, swipe an active lending record and confirm mark-returned |
| Pull-to-refresh within tabs | D-05 | Gesture simulation | Drag down from within a tab content area and confirm spinner then reload |
| RTL layout (Arabic locale) | localization | Requires device locale change | Switch device to Arabic, open item detail, verify TabBar and chips mirror correctly |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
