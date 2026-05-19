# Phase 04: Dashboard - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-09T16:30:28+02:00
**Phase:** 04-Dashboard
**Areas discussed:** Alert Meaning, Dashboard Layout Hierarchy, Recent Item Behavior, Partial and Error States

---

## Alert Meaning

| Option | Description | Selected |
|--------|-------------|----------|
| Warranty expiring only | Use `/api/v1/groups/statistics/warranty-expiring`; narrow, reliable, and already exposed as a dashboard-friendly stats endpoint. | |
| Maintenance due only | Use `/api/v1/maintenance`; closer to the wording, but likely needs more filtering/model interpretation. | ✓ |
| Warranty + maintenance due | Show both as dashboard alerts; most useful, but more model/repository/UI work. | |
| You decide | Planner should choose the smallest backend-backed interpretation that satisfies `DASH-02` and `DASH-04`. | |

**User's choice:** Maintenance due only
**Notes:** The source MVP plan references `/groups/statistics/maintenance`, but backend scouting found `/maintenance`, `/groups/statistics/warranty-expiring`, and `/groups/statistics/maintenance-costs`. Context records that researcher/planner must verify the exact maintenance-due query.

---

## Dashboard Layout Hierarchy

| Option | Description | Selected |
|--------|-------------|----------|
| Practical MVP dashboard | Greeting, stat cards, recent items, maintenance alerts; skip quick actions/modules because those belong to other phases. | |
| Reference-inspired hero | Include a home-pulse hero summary plus the required sections; skip quick actions/modules. | |
| Full visual reference | Include hero, quick actions, module grid, and today feed styling where possible, even if some actions are disabled. | ✓ |
| You decide | Planner should preserve Phase 4 scope and choose the best fit. | |

**User's choice:** Full visual reference
**Notes:** This was constrained to visual fidelity only. Real quick-action behavior, module management, and module feature behavior are deferred to later phases.

---

## Recent Item Behavior

| Option | Description | Selected |
|--------|-------------|----------|
| Disabled row | Show recent items as readable cards/list rows with no tap behavior; safest scope boundary. | ✓ |
| Go to Items tab | Tap sends users to `/items`; useful, but Phase 5 may still be placeholder or parallel work. | |
| Open placeholder detail | Show a detail coming later route/sheet; more polished, but risks creating Phase 7 surface area. | |
| You decide | Planner should choose the least surprising behavior that does not expand Phase 4. | |

**User's choice:** Disabled row
**Notes:** Recent items are display-only until item detail exists in Phase 7.

---

## Partial and Error States

| Option | Description | Selected |
|--------|-------------|----------|
| Partial dashboard | Show loaded sections and an inline retry/error only where a section failed; best user experience. | ✓ |
| Whole-screen error | If any endpoint fails, show one dashboard-level error with retry; simpler and stricter. | |
| Empty fallback | Treat failed optional sections as empty; least disruptive, but can hide backend problems. | |
| You decide | Planner should balance implementation simplicity and UX. | |

**User's choice:** Partial dashboard
**Notes:** Loaded sections should remain visible. Failed sections should show localized inline errors and retry affordances.

---

## the agent's Discretion

None. The user selected explicit options for all discussed areas.

## Deferred Ideas

- Real quick-action behavior for Scan/Add/Lend/Report belongs to later feature phases.
- Real module grid management or module feature behavior belongs outside Phase 4.
- Recent item navigation to item detail belongs to Phase 7.
- Warranty-expiring dashboard alerts are deferred unless explicitly scoped later.
