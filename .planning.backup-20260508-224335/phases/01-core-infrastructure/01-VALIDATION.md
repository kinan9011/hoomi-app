---
phase: 01
slug: core-infrastructure
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-04-16
---

# Phase 01 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter test |
| **Config file** | none — built-in |
| **Quick run command** | `flutter test --name="Theme" --name="ApiClient" --name="Storage"` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~10 seconds |

---

## Sampling Rate

- **After every task commit:** Run quick test targeting modified feature
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 10 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 01-01-01 | 01 | 1 | CORE-01, 02 | — | N/A | widget | `flutter test` | ❌ W0 | ⬜ pending |
| 01-01-02 | 01 | 1 | CORE-05, 06 | — | N/A | widget | `flutter test` | ❌ W0 | ⬜ pending |
| 01-01-03 | 01 | 2 | CORE-03, 04 | — | N/A | unit | `flutter test` | ❌ W0 | ⬜ pending |
| 01-01-04 | 01 | 2 | Auth-Token | T-01-01 | Tokens securely persisted | unit | `flutter test` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/theme/app_theme_test.dart` — stubs for CORE-01, 02
- [ ] `test/widgets/state_views_test.dart` — stubs for CORE-05
- [ ] `test/services/api_client_provider_test.dart` — stubs for CORE-03, 04
- [ ] `test/services/secure_storage_provider_test.dart`

*If none: "Existing infrastructure covers all phase requirements."*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Visual Theme Review | CORE-01 | Design tokens require visual validation | Run app, switch to dark mode, verify token application |
| Snackbars Global Review | CORE-04 | Interceptor -> UI flow requires manual check | Trigger API error, verify bottom snackbar displays |

*If none: "All phase behaviors have automated verification."*

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 10s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
