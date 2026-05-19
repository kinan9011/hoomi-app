---
phase: 21
slug: reports-screen
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-16
---

# Phase 21 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test (flutter_test SDK) + mocktail |
| **Config file** | None — standard flutter test runner |
| **Quick run command** | `flutter test test/features/reports/ --no-pub` |
| **Full suite command** | `flutter test --no-pub` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/reports/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 21-01-01 | 01 | 1 | RPT-01..05 | — | N/A | unit/widget | `flutter test test/features/reports/ --no-pub` | ❌ W0 | ⬜ pending |
| 21-02-01 | 02 | 2 | RPT-01 | — | N/A | widget | `flutter test test/features/reports/reports_screen_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 21-03-01 | 03 | 3 | RPT-02 | T-21-01 | Dio byte response type set; auth header present | unit | `flutter test test/features/reports/insurance_report_controller_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 21-04-01 | 04 | 4 | RPT-03,RPT-04 | — | N/A | unit/widget | `flutter test test/features/reports/ --no-pub` | ❌ W0 | ⬜ pending |
| 21-05-01 | 05 | 5 | RPT-05 | — | Route resolves to ReportsScreen | widget | `flutter test test/core/routing/ --no-pub` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/reports/reports_screen_test.dart` — stubs for RPT-01
- [ ] `test/features/reports/insurance_report_controller_test.dart` — stubs for RPT-02
- [ ] `test/features/reports/label_sheet_controller_test.dart` — stubs for RPT-03
- [ ] `test/features/reports/bom_report_controller_test.dart` — stubs for RPT-04
- [ ] `test/core/routing/reports_route_test.dart` — stubs for RPT-05

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| PDF opens after share | RPT-02 | share_plus opens system share sheet (not testable in unit) | Tap "Generate PDF", verify share sheet appears with PDF attachment |
| Label PNG is readable | RPT-03 | RepaintBoundary capture quality not testable in unit | Generate labels, share PNG, verify QR codes are scannable |
| CSV opens in spreadsheet | RPT-04 | System file handling not testable in unit | Download BOM CSV, verify it opens correctly |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
