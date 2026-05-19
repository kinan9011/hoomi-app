# Phase 11: Item Detail — Tabs, Lending, Activity, Condition History - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-14
**Phase:** 11-item-detail-tabs
**Areas discussed:** Tab structure and layout, Maintenance scope vs Phase 16, Moves tab vs Activity filter, Lending dialog UX

---

## Tab Structure and Layout

| Option | Description | Selected |
|--------|-------------|----------|
| Full wrap — tabs replace the whole body | DefaultTabController wraps Scaffold body; current layout content moves into Details tab. Clean Flutter pattern, matches web sub-routes. | ✓ |
| Supplementary only — tabs below scrollable details | Existing layout stays intact; TabBar appended below for extra tabs. | |
| You decide | Leave placement to implementer. | |

**User's choice:** Full wrap — tabs replace the whole body

---

| Option | Description | Selected |
|--------|-------------|----------|
| Same TabBar on all screen sizes | Horizontal tabs on compact and expanded. Tab content adapts internally. | ✓ |
| Side navigation on expanded | NavigationRail or custom side-tab widget for large screens. | |
| You decide | Leave expanded treatment to implementer. | |

**User's choice:** Same TabBar on all screen sizes

---

| Option | Description | Selected |
|--------|-------------|----------|
| No — always reset to Details tab | Simpler. DefaultTabController without persistence. | ✓ |
| Yes — remember last selected tab per item | Store tab index in controller or separate provider. | |

**User's choice:** No — always reset to Details tab

---

| Option | Description | Selected |
|--------|-------------|----------|
| Lazy — fetch on first tab switch | Standard TabBarView behavior with AutomaticKeepAliveClientMixin. Avoids simultaneous API calls on load. | ✓ |
| Eager — prefetch all tab data on screen open | All 4-6 API calls fire immediately. Faster switching but heavier load. | |

**User's choice:** Lazy — fetch data when the tab is first opened

---

## Maintenance Scope vs Phase 16

| Option | Description | Selected |
|--------|-------------|----------|
| Phase 11 full CRUD, Phase 16 global screen only | Phase 11 builds Maintenance tab with create/edit/delete/complete. Phase 16 becomes just GET /maintenance screen. | ✓ |
| Phase 11 read-only, Phase 16 adds CRUD | Phase 11 promotes existing ItemMaintenanceTimeline to a tab. Phase 16 adds CRUD + global screen. | |

**User's choice:** Phase 11 does full CRUD, Phase 16 only adds the global screen

---

| Option | Description | Selected |
|--------|-------------|----------|
| All 4: create, edit, delete, complete | Full parity with web. FAB or inline button, swipe-to-delete, mark-complete action. | ✓ |
| Create and complete only | Simpler. Edit/delete deferred to Phase 16. | |

**User's choice:** All 4: create, edit, delete, complete

---

| Option | Description | Selected |
|--------|-------------|----------|
| Bottom sheet form | Consistent with app dialog pattern (ItemDeleteDialog). Fields: name, scheduled date, cost, notes, completed toggle. | ✓ |
| Full-screen route | Navigate to MaintenanceFormScreen. More room but breaks "stay on item detail" feel. | |
| Inline expansion | Form expands inline within the tab. Unusual for this codebase. | |

**User's choice:** Bottom sheet form

---

## Moves Tab vs Activity Filter

| Option | Description | Selected |
|--------|-------------|----------|
| Merge into Activity tab as a filter | Filter chips in Activity tab: All / Moves / Field changes / etc. Fewer tabs, same API endpoint. | ✓ |
| Separate Moves tab (mirrors web) | Dedicated tab for moves.vue parity. Thin content for its own tab. | |
| Skip Moves in Phase 11 | Omit Moves entirely. 4 tabs without it. | |

**User's choice:** Merge into Activity tab as a filter

---

| Option | Description | Selected |
|--------|-------------|----------|
| Load-more button at the bottom | Simple, explicit. User taps to fetch next page. Avoids scroll listeners inside TabBarView. | ✓ |
| Infinite scroll | Consistent with Phase 5 items list. Requires scroll controller / Sliver inside TabBarView. | |

**User's choice:** Load-more button at the bottom

---

## Lending Dialog UX

| Option | Description | Selected |
|--------|-------------|----------|
| Bottom sheet | Consistent with maintenance form decision. Fields: borrower name (required), lend date (required), expected return date (optional), notes (optional). | ✓ |
| Full-screen route | Navigate to LendingFormScreen. More room but breaks "stay on item detail" feel. | |

**User's choice:** Bottom sheet

---

| Option | Description | Selected |
|--------|-------------|----------|
| Reload lending list from API after mutations | Invalidate/refresh lending list provider after POST. Always consistent with backend state. | ✓ |
| Optimistic update | Append returned record locally without refetch. Requires careful state management for server-assigned ID. | |

**User's choice:** Reload the lending list from API

---

| Option | Description | Selected |
|--------|-------------|----------|
| Swipe-to-return or action button on the record row | PATCH /lending/{id}/return. Record transitions to returned state in the list (status chip changes). | ✓ |
| Long-press context menu | Popup menu with 'Mark returned' and 'Delete' options. | |
| You decide | Leave mark-returned interaction to implementer. | |

**User's choice:** Swipe-to-return or action button on the record row

---

## Claude's Discretion

No areas delegated to Claude — the user made explicit choices for all questions.

## Deferred Ideas

- Side navigation on expanded screens (user chose horizontal tabs on all sizes)
- Persistent tab selection (user chose reset-to-Details)
- Eager tab data prefetching (deferred in favor of lazy loading)
- Moves as a separate tab (deferred; Moves = Activity filter chip in Phase 11)
- Global maintenance screen (moved entirely to Phase 16)
