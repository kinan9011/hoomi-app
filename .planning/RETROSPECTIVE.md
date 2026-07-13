# Project Retrospective

*A living document updated after each milestone. Lessons feed forward into future planning.*

## Milestone: v7.5.1 — Onboarding & Module Personalization

**Shipped:** 2026-07-13
**Phases:** 10 (129-138) + 1 quick task (139) | **Plans:** 10 | **Commits:** 28

### What Was Built
- Backend `user_preferences` (GET/PATCH, sqlite3+postgres migrations)
- Flutter prefs layer, module taxonomy, and gating across drawer/router/settings/dashboard
- 5-step onboarding wizard, config-driven via `env.dart`
- Local-first onboarding draft persistence with retry-safe post-login flush (fixed a pre-auth 401 + data-loss bug)
- Device-local enabled-modules set (phase 139)

### What Worked
- Fixing the onboarding pre-auth PATCH bug by moving to local-first save + explicit flush service was clean and fully test-covered (patchCount assertions in `onboarding_local_first_flush_test.dart`).
- Aggregate ship-gate VERIFICATION.md reports (per phase cluster) gave strong, file/line-level evidence that made this retroactive audit fast and trustworthy even after individual phase directories were cleaned up.

### What Was Inefficient
- **Neither v7.5 nor v7.5.1 ran the formal `/gsd-audit-milestone` → `/gsd-complete-milestone` lifecycle when they actually shipped.** ROADMAP.md was hand-marked `[x]`, ad-hoc VERIFICATION.md reports were written, but MILESTONES.md never got an entry and REQUIREMENTS.md was never archived/reset. This surfaced only when starting v7.6 and had to be reconciled retroactively — two milestones closed in one session instead of one each at the time.
- `gsd-tools.cjs`'s phase-tracker (`init.manager`) reported all of v7.5/v7.5.1's phases as incomplete because their directories had already been cleaned up outside the formal flow — required a manual override (`--force` on `milestone.complete`) backed by reading the aggregate VERIFICATION.md reports directly.

### Patterns Established
- When a phase cluster ships via ad-hoc ship-gate work (not the full plan-phase/execute-phase loop), still write a VERIFICATION.md with headline numbers + per-phase table — it's exactly what made this retroactive close possible.

### Key Lessons
1. **Close the milestone lifecycle immediately after the ship-gate passes**, before starting new work — don't let it accumulate. Two unclosed milestones is a debugging session; it compounds.
2. A "passed" phase verification from months ago does not mean the underlying code is still correct — independent re-verification (fresh `Explore` agents reading the live file) found the v7.5 Phase 122 nav-chrome fix has real, unfixed bugs (`adaptive_shell.dart` route-matching) despite its own verification saying "passed". Verification evidence should include the actual matching/resolution logic being tested against parameterized routes, not just that manifest flags exist.

### Cost Observations
- Sessions: 1 (this session covered discovery, planning, and both milestone closes)
- Notable: 3 parallel `Explore` agents for root-cause discovery (nav chrome, drawer, dates/API) were more efficient than one broad agent — each returned a precise file:line root cause.

---

## Cross-Milestone Trends

### Process Evolution

| Milestone | Sessions | Phases | Key Change |
|-----------|----------|--------|------------|
| v7.5.1 | 1 (retroactive close) | 10 | Discovered and fixed the "ship without closing" gap; introduced RETROSPECTIVE.md |

### Cumulative Quality

| Milestone | Tests | Coverage | Zero-Dep Additions |
|-----------|-------|----------|-------------------|
| v7.5.1 | +55 (47 Flutter + 8 backend) | — | 0 |

### Top Lessons (Verified Across Milestones)

1. Run the milestone closeout lifecycle (`audit` → `complete` → `cleanup`) right after ship gate, not deferred — deferred closeout compounds across milestones and requires forensic reconstruction later.
