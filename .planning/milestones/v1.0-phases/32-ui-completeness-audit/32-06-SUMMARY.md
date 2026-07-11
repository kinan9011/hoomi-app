---
phase: 32-ui-completeness-audit
plan: 06
subsystem: settings
tags: [audit, ui-completeness, collection-settings]
dependency_graph:
  requires: []
  provides: [collection-settings-audit-report]
  affects: [32-AUDIT-REPORT.md]
tech_stack:
  added: []
  patterns: [static-code-audit, grep-based-verification]
key_files:
  created:
    - .planning/phases/32-ui-completeness-audit/sections/06-collection-settings.md
  modified: []
decisions:
  - "Counted 55 checkable items across 7 sub-sections plus parent/sidebar"
  - "Permission gating absence on settings nav classified as Critical (security gap)"
  - "Notification log entire section classified as Critical missing"
  - "Subscription billing 'View All' button is a known non-functional stub"
metrics:
  duration: 447s
  completed: 2026-05-17
---

# Phase 32 Plan 06: Collection Settings Audit Summary

Audited all collection settings routes and features (handoff lines 632-730) against Flutter codebase with file:line references for every EXISTS item and severity-classified gaps.

## One-liner

55 items audited across 7 settings sub-sections yielding 65% coverage; notification log entirely missing (Critical), members sort/grouped views missing (Major), Telegram wizard absent (Major).

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Audit Collection Settings Pages | 0447678 | `sections/06-collection-settings.md` |

## Key Findings

- **Total coverage:** 35.5/55 (65%) -- 32 EXISTS, 7 PARTIAL, 15 MISSING
- **Strongest sub-section:** Notifiers at 86% (only Telegram wizard missing)
- **Weakest sub-section:** Notification Log at 0% (entirely absent)
- **4 Critical gaps:** Notification log route/filters/table, settings nav permission gating
- **6 Major gaps:** Members sort/grouped modes, Telegram wizard, subscription module availability, billing portal, downgrade action
- **8 Minor gaps:** Group defaults, superuser/2FA indicators, invite remaining uses, category toggles, payment display fields, show more/less stub

## Deviations from Plan

None -- plan executed exactly as written.

## Known Stubs

| File | Line | Stub | Reason |
|------|------|------|--------|
| `subscription_screen.dart` | 118 | `onPressed: null` on "View All" button | Show more/less billing history not implemented |

## Self-Check: PASSED

- sections/06-collection-settings.md: FOUND
- 32-06-SUMMARY.md: FOUND
- Commit 0447678: FOUND
