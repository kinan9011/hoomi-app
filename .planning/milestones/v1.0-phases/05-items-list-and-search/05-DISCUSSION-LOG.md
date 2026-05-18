# Phase 05: Items List and Search - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-09T22:03:14+02:00
**Phase:** 05-Items List and Search
**Areas discussed:** List/Grid Presentation, Search and Filters, Pagination Behavior, Bulk Selection Scope

---

## List/Grid Presentation

| Option | Description | Selected |
|--------|-------------|----------|
| Adaptive cards | Use rich vertical cards on phones and a denser responsive card grid on tablet/desktop; matches the design reference while scaling well. | yes |
| List first | Use one-column list rows everywhere; easier scanning, but weaker visual match to the Hoomi inventory reference. | |
| User toggle | Provide grid/list toggle in Phase 5; more flexible but adds state, localization, and tests now. | |

**User's choice:** Adaptive cards
**Notes:** Cards should prioritize thumbnail/placeholder, name, location, quantity, tags, and value. Cards are not tappable until Phase 7 item detail exists. Empty states should distinguish no inventory yet from no search/filter matches.

---

## Search and Filters

| Option | Description | Selected |
|--------|-------------|----------|
| Debounced live search | Update results after the user pauses typing. | yes |
| Submit-only search | Search only when the user presses enter/search. | |
| Local-only search over current page | Search only currently loaded items; misses items outside the page. | |

**User's choice:** Debounced live search
**Notes:** Filter panel should expose backend-ready filters, including location IDs, tag IDs, archived/photo toggles, sort, and page controls. Location/tag IDs use tokenized text fields until Phase 6 pickers exist. Active filters appear as removable chips below search with clear-all. Sorting uses a curated menu: newest, updated, name, and value.

---

## Pagination Behavior

| Option | Description | Selected |
|--------|-------------|----------|
| Load more | Initial page plus a bottom "Load more" action. | yes |
| Infinite scroll | Automatically fetch the next page near the bottom. | |
| Numbered pages | Explicit page controls. | |

**User's choice:** Load more
**Notes:** Default page size is 25. Search/filter/sort changes reset to page 1. Additional-page errors preserve existing results and show an inline bottom retry. Pull-to-refresh reloads the current query from page 1.

---

## Bulk Selection Scope

| Option | Description | Selected |
|--------|-------------|----------|
| Backend-supported edit actions only | Move/set location, add tags, remove tags, and set custom field. | yes |
| Delete, move, export as visual placeholders | Matches source-plan text but risks misleading users where backend support is absent. | |
| Selection only, no actions yet | Safest scope but weakly satisfies the bulk-selection requirement. | |

**User's choice:** Backend-supported edit actions only
**Notes:** Long-press enters selection mode; taps toggle cards while selected. Bulk action value entry reuses tokenized/manual inputs until Phase 6 provides pickers. Partial success shows updated count plus backend errors. Successful bulk edit exits selection mode and refreshes the current query.

---

## the agent's Discretion

No decisions were delegated to the agent.

## Deferred Ideas

- Item detail navigation, create/edit forms, photo/gallery, attachment upload, and delete belong to Phase 7.
- Real location/tag pickers and management belong to Phase 6.
- Scanner-driven lookup/add flows belong to Phase 10.
- Selected-item export or bulk delete should wait for confirmed backend support and explicit later scope.
