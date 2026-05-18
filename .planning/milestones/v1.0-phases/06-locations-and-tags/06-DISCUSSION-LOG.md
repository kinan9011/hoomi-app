# Phase 06: Locations and Tags - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-12T13:56:49+02:00
**Phase:** 06-Locations and Tags
**Areas discussed:** Location Tree Behavior, Location CRUD Interactions, Tag Management, Item Filter Integration

---

## Location Tree Behavior

| Decision | Selected Option | Alternatives Considered |
|----------|-----------------|-------------------------|
| Default expansion | Show only top-level locations, with tap-to-expand children. | Auto-expand one level; auto-expand everything. |
| Item counts | Show recursive totals on parent locations, including all child locations. | Direct counts only; show both direct and recursive counts. |
| Expansion memory | Remember within the current app session only. | Persist across restarts; reset after refresh/navigation. |
| Empty tree | Show an empty-state card with a "Create first location" action. | Blank tree with FAB; seeded quick-create examples. |

**User's choice:** selected the recommended option for each question.
**Notes:** These choices prioritize scalability and clear onboarding without adding persistence complexity.

---

## Location CRUD Interactions

| Decision | Selected Option | Alternatives Considered |
|----------|-----------------|-------------------------|
| Create/edit surface | Use bottom sheets for create and edit. | Full-screen forms; inline expansion inside rows. |
| Parent selection | Use a parent picker inside the bottom sheet with "No parent" plus searchable tree/list options. | Child-only row actions; flat dropdown. |
| Delete behavior | Always show a confirmation dialog that explains child/item impact using available counts. | Swipe/delete with undo; disable delete when children/items exist. |
| Post-save behavior | Refresh the tree and preserve current expansion state where possible. | Refresh and collapse everything; optimistic local update only. |

**User's choice:** selected the recommended option for each question.
**Notes:** These choices keep CRUD local to the tree while treating delete as potentially destructive.

---

## Tag Management

| Decision | Selected Option | Alternatives Considered |
|----------|-----------------|-------------------------|
| Presentation | Responsive chip board with color chips, counts, and quick actions. | Simple vertical list; table-like dense desktop layout. |
| Create/edit surface | Inline create/edit affordances in the chip board. | Bottom sheet form; full-screen form. |
| Color input | Curated app-safe palette plus optional hex entry. | Curated palette only; free hex only. |
| Delete behavior | Confirmation dialog showing item usage count where available. | Direct delete with undo; disable delete for used tags. |

**User's choice:** selected the recommended option for each question.
**Notes:** Tags should be fast and visual while still guarding destructive edits.

---

## Item Filter Integration

| Decision | Selected Option | Alternatives Considered |
|----------|-----------------|-------------------------|
| Filter replacement | Replace manual ID fields with searchable multi-select pickers for locations and tags. | Keep manual fields with lookup helpers; add pickers only to new taxonomy screens. |
| Picker ownership | Shared reusable picker widgets under the locations/tags feature, imported by items UI. | Keep pickers inside items; move generic pickers to core widgets. |
| Bulk action integration | Replace manual values for set location, add tags, and remove tags with the same pickers. | Only update filters; only set location gets a picker. |
| Stale filters | Refresh taxonomy options and prune deleted IDs from active filters with a visible note. | Keep stale IDs; clear all location/tag filters after any mutation. |

**User's choice:** selected the recommended option for each question.
**Notes:** This explicitly closes the temporary Phase 5 compromise around manual taxonomy IDs.

---

## the agent's Discretion

None. The user made explicit selections for all discussed areas.

## Deferred Ideas

- Floor plans, floor-plan markers, and labelmaker/QR behavior were identified as adjacent backend capabilities but kept out of Phase 6.
- Item detail and create/edit workflows remain Phase 7.
