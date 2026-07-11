---
phase: 32-ui-completeness-audit
plan: "07"
subsystem: admin
tags: [audit, admin, gap-analysis, ui-completeness]
dependency_graph:
  requires: []
  provides: [admin-section-audit]
  affects: [32-AUDIT-REPORT.md]
tech_stack:
  added: []
  patterns: [static-code-audit, grep-based-verification]
key_files:
  created:
    - .planning/phases/32-ui-completeness-audit/sections/07-admin.md
  modified: []
decisions:
  - "Tier limits generic JSON map counted as PARTIAL since functional but not matching handoff's discrete fields"
  - "Branding supportUrl/privacyUrl not counted as coverage for /admin/support-links since they are different features"
  - "Backup Export+Import merged tab counted as PARTIAL (PA3 platform adaptation)"
  - "Landing page code-only mode counted as EXISTS for code editor, MISSING for Visual mode entirely"
metrics:
  duration: 326s
  completed: 2026-05-17T17:44:30Z
---

# Phase 32 Plan 07: Admin Pages Audit Summary

Admin section audit: 48% coverage (45.5/94 items). Three entire screens missing (Instance Settings, Support Links, AI API Keys), plus significant feature gaps in subscriptions, collections, landing page visual mode, and unblock request filtering.

## Results

### Coverage Score
- **Items Audited:** 95 (14 routes + 81 features)
- **Exists:** 39
- **Partial:** 13
- **Missing:** 42
- **Excluded:** 1 (`/admin/roles` per CONTEXT.md)
- **Coverage:** 45.5/94 (48%)

### Severity Breakdown
| Severity | Count |
|----------|-------|
| Critical | 18 |
| Major | 18 |
| Minor | 15 |

### Critical Gaps
1. **`/admin/settings` (Instance Settings)** -- Entire screen absent. No registration config, security settings, collection defaults, resource limits, subscription system config, or landing page toggle. 10 features.
2. **`/admin/support-links`** -- Entire screen absent. No docs URL, bug report URL, feature request URL, or custom support links. 6 features.
3. **`/admin/ai` API key management** -- MCP config save works but API key listing, creation dialog, one-time reveal/copy, and revoke are all missing. 4 features.

### Major Gaps
- Users: no sort functionality, no homes/collections display per user
- Subscriptions: tier limits as raw JSON (not discrete fields), user subscription list missing status/expiry/notes, no manage user sheet, no Stripe override warning
- Collections: no search, no sort, no view-members action
- Branding: no dynamic login page links list
- AI Access: no enable/disable toggle
- Backup: no schedule enable/disable, no test destinations
- Unblock Requests: no filter tabs (pending/approved/denied)
- Modules: no version/update info
- Landing Page: no Visual mode (hero, features, testimonials, CTA, pricing sections)

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Audit Admin Pages | caef517 | `.planning/phases/32-ui-completeness-audit/sections/07-admin.md` |

## Deviations from Plan

None -- plan executed exactly as written.

## Platform Adaptations Documented

| # | Adaptation | Notes |
|---|-----------|-------|
| PA1 | `/admin/ai-access` -> `/admin/ai` | Shorter path, functionally equivalent |
| PA2 | Admin sidebar responsive | NavigationRail on wide, Drawer on compact |
| PA3 | Backup tabs merged | Export+Import in single Files tab |
| PA4 | Tier limits as JSON map | Generic vs discrete fields |
| PA5 | `/admin/roles` excluded | Compatibility route per CONTEXT.md |

## Known Stubs

None detected in this read-only audit.

## Self-Check: PASSED
