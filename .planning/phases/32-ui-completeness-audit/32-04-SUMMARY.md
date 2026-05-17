---
phase: 32-ui-completeness-audit
plan: "04"
subsystem: reports-tools-audit
tags: [audit, reports, tools, imports, trash, shares, label-generator]
dependency_graph:
  requires: []
  provides: [reports-tools-gap-analysis]
  affects: []
tech_stack:
  added: []
  patterns: [static-code-audit, grep-based-verification]
key_files:
  created:
    - .planning/phases/32-ui-completeness-audit/sections/04-reports-tools.md
  modified: []
decisions:
  - "Label generator as card within /reports is valid mobile adaptation (not separate route)"
  - "Imports consolidated into /settings/tools is valid adaptation (fewer navigation steps)"
  - "Report tool links missing from tools screen but reports accessible directly via /reports"
metrics:
  duration: "4m"
  completed: "2026-05-17"
---

# Phase 32 Plan 04: Reports and Tools Audit Summary

Reports/tools section audited at 53% coverage (27/51). Label generator has deepest gaps (25%). Trash is 100%. Shared links public view is only Critical missing route.

## Task Completion

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Audit Reports, Tools, Import/Export, Trash, Shared Links | a615008 | sections/04-reports-tools.md |

## Key Findings

- **Coverage:** 27/51 (53%), or 60% counting partials as half
- **Critical gap (1):** `/shared/:token` public shared inventory view -- route entirely absent, no unauthenticated shell
- **Major gaps (10):** Insurance preview table/state, label generator missing 6 features (dimensions, spacing, rows, margins, replace-Hoomi modes, custom text, item name/location on labels), share create missing location scope and expiry inputs
- **Minor gaps (9):** QR sizing control, pagination, tools-to-reports navigation links, ensure import refs utility, separate imports route
- **Strongest:** Settings Trash at 100% (3/3) with restore and empty state
- **Weakest:** Label Generator at 25% (3/12) -- only has from/to ID range and column count

## Sub-section Scores

| Sub-section | Score |
|-------------|-------|
| A: Reports /reports | 6/9 (67%) |
| B: Label Generator | 3/12 (25%) |
| C: Settings Tools | 8/12 (67%) |
| D: Settings Imports | 2/3 (67%) |
| E: Settings Trash | 3/3 (100%) |
| F: Shared Links | 5/12 (42%) |

## Deviations from Plan

None -- plan executed exactly as written.

## Self-Check: PASSED

- [x] File exists: `.planning/phases/32-ui-completeness-audit/sections/04-reports-tools.md`
- [x] Commit exists: `a615008`
- [x] Contains sub-sections A through F
- [x] `/reports/label-generator` documented as PARTIAL
- [x] `/shared/:token` documented as Critical MISSING
- [x] Every EXISTS row has file:line reference
- [x] Every MISSING/PARTIAL row has severity and fix recommendation
- [x] Contains Coverage line with "27/51 (53%)" format
