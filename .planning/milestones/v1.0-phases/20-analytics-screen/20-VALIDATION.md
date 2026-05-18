---
phase: 20
slug: analytics-screen
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-16
---

# Phase 20 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter_test + mocktail (existing across all features) |
| **Config file** | none (standard Flutter test runner) |
| **Quick run command** | `flutter test test/features/analytics/ --no-pub` |
| **Full suite command** | `flutter test --no-pub && flutter analyze --no-fatal-infos` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/analytics/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Before `/gsd-verify-work`:** Full suite must be green + `dart run build_runner build --delete-conflicting-outputs` clean
- **Max feedback latency:** ~30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 20-01-01 | 01 | 1 | ANLT-01..05 | — | N/A | unit (scaffold) | `flutter test test/features/analytics/analytics_controller_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 20-01-02 | 01 | 1 | ANLT-06..08 | — | N/A | widget (scaffold) | `flutter test test/features/analytics/analytics_screen_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 20-02-01 | 02 | 2 | ANLT-01..05 | T-20-01 | fromJson validates model shape | unit | `flutter test test/features/analytics/analytics_controller_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 20-03-01 | 03 | 3 | ANLT-01 | T-20-02 | Initial state all `initial` | unit | `flutter test test/features/analytics/analytics_controller_test.dart -x --no-pub` | ❌ W0 | ⬜ pending |
| 20-03-02 | 03 | 3 | ANLT-02 | T-20-03 | All 7 repo methods called on load() | unit | same | ❌ W0 | ⬜ pending |
| 20-03-03 | 03 | 3 | ANLT-03 | T-20-04 | Per-section failure isolates | unit | same | ❌ W0 | ⬜ pending |
| 20-03-04 | 03 | 3 | ANLT-04 | T-20-05 | Period change triggers only valueOverTime reload | unit | same | ❌ W0 | ⬜ pending |
| 20-03-05 | 03 | 3 | ANLT-05 | — | refresh() sets isRefreshing true then false | unit | same | ❌ W0 | ⬜ pending |
| 20-04-01 | 04 | 4 | ANLT-06 | T-20-06 | No user-controlled route injection | widget (analyze) | `flutter analyze lib/features/analytics/ui/widgets/ --no-fatal-infos` | ❌ W0 | ⬜ pending |
| 20-04-02 | 04 | 4 | ANLT-07..08 | T-20-07 | Financial data only for auth users | widget (analyze) | same | ❌ W0 | ⬜ pending |
| 20-05-01 | 05 | 5 | ANLT-06 | T-20-08 | Screen only reachable via auth-guarded router | widget | `flutter test test/features/analytics/analytics_screen_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 20-05-02 | 05 | 5 | ANLT-07 | T-20-08 | Retry button appears on section failure | widget | same | ❌ W0 | ⬜ pending |
| 20-05-03 | 05 | 5 | ANLT-08 | — | Period chip tap updates selected period | widget | same | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/analytics/analytics_controller_test.dart` — stubs for ANLT-01 through ANLT-05 (controller unit tests)
- [ ] `test/features/analytics/analytics_screen_test.dart` — stubs for ANLT-06 through ANLT-08 (screen widget tests)
- [ ] No framework install needed — flutter_test and mocktail already available

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Donut charts render hollow center with total value overlaid | ANLT-06 | Visual — Flutter widget test cannot verify pixel-level chart rendering | Run app, navigate to Analytics, observe donut center shows numeric total |
| Shimmer skeletons visible during initial load | ANLT-06 | Timing-dependent — shimmer state replaced immediately by loaded state in test | Run on device with slow network (or add artificial delay to repo), observe shimmer before data appears |
| Period chip selection updates line chart data | ANLT-08 | Chart data transform validation requires visual verification | Run app, tap each period chip, observe line chart redraws with different data range |
| Item row tap navigates to item detail screen | ANLT-06 | Navigation integration requires full app routing context | Run app on device, tap item row in Most Expensive list, verify item detail screen opens |
| Pull-to-refresh reloads all sections | ANLT-05 | Gesture timing — pull gesture hard to simulate in widget test | Run app, pull down on Analytics screen, verify all sections reload (shimmer reappears briefly) |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
