---
phase: 32-ui-completeness-audit
plan: "05"
subsystem: account-pages-audit
tags: [audit, account, profile, security, api-keys, appearance, notifications]
dependency_graph:
  requires: []
  provides: [account-section-audit]
  affects: []
tech_stack:
  added: []
  patterns: [static-analysis-grep, handoff-cross-reference]
key_files:
  created:
    - .planning/phases/32-ui-completeness-audit/sections/05-account.md
  modified: []
decisions:
  - "Account sidebar is split across /profile and /settings in Flutter — documented as platform adaptation"
  - "WebAuthn section flagged as known stub (coming soon placeholder)"
  - "Delete account lives on Security screen, not Profile — counted as EXISTS with note"
metrics:
  duration: ~4min
  completed: 2026-05-17T17:17:10Z
---

# Phase 32 Plan 05: Account Pages Audit Summary

Audited 6 account sub-sections (32 handoff items) against Flutter codebase — 52% coverage with Appearance and Homes as critical gaps.

## Completed Tasks

| # | Task | Commit | Key Files |
|---|------|--------|-----------|
| 1 | Audit Account and Profile Pages | `2e4f2e5` | `sections/05-account.md` |

## Key Findings

- **Profile (83%):** 5/6 features exist. Missing: duplicate item default settings dialog.
- **Security (80%):** TOTP, recovery codes, linked accounts all functional. WebAuthn is a "coming soon" stub.
- **Appearance (17%):** Only dark/light/system theme toggle exists. No seed color picker, date/time format, timezone, or image-fit preference. No dedicated route.
- **Notifications (100%):** Route and preferences screen fully implemented.
- **API Keys (70%):** Key CRUD works but create dialog only takes name (no expiry/module permissions). No module permission display or expired state badge.
- **Homes (0%):** Entirely missing — no route, no screen, no collection membership management page.

## Gap Summary

| Severity | Count | Key Items |
|----------|-------|-----------|
| Critical | 4 | Appearance route, Homes route, Homes list, Homes membership |
| Major | 4 | WebAuthn stub, Seed color picker, Module permissions display, Create key dialog incomplete |
| Minor | 6 | Duplicate defaults, Date/time/timezone formats, Image-fit, Expiry display, Expired badge |

## Known Stubs

| File | Line | Description |
|------|------|-------------|
| `security_webauthn_section.dart` | 31 | "coming soon" placeholder — WebAuthn not implemented |

## Deviations from Plan

None — plan executed exactly as written.

## Self-Check: PASSED

- [x] File exists: `.planning/phases/32-ui-completeness-audit/sections/05-account.md`
- [x] Commit exists: `2e4f2e5`
- [x] Contains sub-sections A through F
- [x] Appearance documented as MISSING with Critical severity
- [x] Homes documented as MISSING with Critical severity
- [x] Platform adaptations documented
- [x] Coverage line present: 16.5/32 (52%)
