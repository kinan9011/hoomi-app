---
phase: 65
slug: subscription-tracker-ui-screens
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-22
---

# Phase 65 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter analyze (no unit test infrastructure for UI) |
| **Config file** | analysis_options.yaml |
| **Quick run command** | `flutter analyze --no-fatal-infos` |
| **Full suite command** | `flutter analyze` |
| **Estimated runtime** | ~30 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter analyze --no-fatal-infos`
- **After every plan wave:** Run `flutter analyze`
- **Before `/gsd:verify-work`:** Full suite must report 0 errors
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 65-01-01 | 01 | 1 | SUBT-05 | — | N/A | analyze | `flutter analyze` | ❌ W0 | ⬜ pending |
| 65-02-01 | 02 | 1 | SUBT-06 | — | N/A | analyze | `flutter analyze` | ❌ W0 | ⬜ pending |
| 65-03-01 | 03 | 2 | SUBT-07 | — | form validation | analyze | `flutter analyze` | ❌ W0 | ⬜ pending |
| 65-04-01 | 04 | 2 | SUBT-07 | — | lifecycle actions | analyze | `flutter analyze` | ❌ W0 | ⬜ pending |
| 65-05-01 | 05 | 2 | SUBT-07 | — | expenses chart | analyze | `flutter analyze` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] Add missing l10n keys to `app_en.arb` and `app_ar.arb`
- [ ] Add `AppRoutes.subscriptionTrackerEdit(String id)` static method to `app_router.dart`
- [ ] Register `/subscription-tracker/:id/edit` sub-route in `app_router.dart`

*Existing `flutter analyze` infrastructure covers all phase requirements.*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Dashboard stat cards render correctly with live data | SUBT-05 | UI visual verification | Open app → navigate to /subscription-tracker → verify 4 stat cards show |
| Category spend chart renders bar/pie | SUBT-05 | Chart rendering is visual | Verify spend-by-category chart shows correct proportions |
| List search filters results correctly | SUBT-06 | Search behavior is interactive | Type in search field → verify list filters |
| Detail lifecycle actions show conditionally | SUBT-07 | Conditional UI based on status | Test with active/paused/cancelled subscriptions |
| Dashboard integration widget appears on home | SUBT-07 | Cross-screen integration | Navigate to home dashboard → verify sub tracker widget shows |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
