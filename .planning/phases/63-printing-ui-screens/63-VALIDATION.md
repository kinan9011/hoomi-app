---
phase: 63
slug: printing-ui-screens
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-22
---

# Phase 63 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test (built-in) |
| **Config file** | none (standard Flutter project) |
| **Quick run command** | `flutter test test/features/printing/` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/printing/`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd:verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 63-01-01 | 01 | 1 | PRNT-05, PRNT-06 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-01-02 | 01 | 1 | PRNT-06 | — | Weight ≥ 0, weight ≤ initial | unit | `flutter test test/features/printing/printing_weight_gauge_test.dart` | ❌ W0 | ⬜ pending |
| 63-01-03 | 01 | 1 | PRNT-05 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-02-01 | 02 | 1 | PRNT-05, PRNT-07 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-02-02 | 02 | 1 | PRNT-05, PRNT-07 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-03-01 | 03 | 1 | PRNT-06 | — | Weight adjust: rejects negatives | widget | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-03-02 | 03 | 1 | PRNT-06, PRNT-07 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-03-03 | 03 | 1 | PRNT-07 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-04-01 | 04 | 2 | PRNT-05 | — | N/A | widget | `flutter test test/features/printing/printing_dashboard_screen_test.dart` | ❌ W0 | ⬜ pending |
| 63-05-01 | 05 | 2 | PRNT-06 | — | Create: weight > 0 required | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-05-02 | 05 | 2 | PRNT-06 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-06-01 | 06 | 2 | PRNT-07 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |
| 63-06-02 | 06 | 2 | PRNT-07, PRNT-05 | — | N/A | none | `flutter analyze lib/features/printing/` | N/A | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/printing/printing_weight_gauge_test.dart` — unit tests for `_gaugeColor` threshold logic (>50% green, 10–50% yellow, <10% red; edge cases: 0g, exact 10%, exact 50%)
- [ ] `test/features/printing/printing_dashboard_screen_test.dart` — smoke test: widget renders without exception with mocked `printingStatsProvider` and `printingSpoolsControllerProvider`

*(Existing test infrastructure: `flutter test` works project-wide — no framework setup needed)*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Charts render with real data (colors, axis labels) | PRNT-05 | No golden test infra | Navigate to /3d-printing on device/emulator, verify bar/line/donut render |
| Weight gauge color transitions on device | PRNT-06 | LinearProgressIndicator color renders differently on device | Adjust spool weight to cross thresholds, verify red/yellow/green transitions |
| Filament/resin type toggle shows correct fields | PRNT-07 | Widget test sufficient but device confirms UI layout | Open filament form dialog, toggle type, verify field visibility |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
