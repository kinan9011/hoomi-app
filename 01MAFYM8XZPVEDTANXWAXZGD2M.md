---
id: 01MAFYM8XZPVEDTANXWAXZGD2M
title: "Offline item edits and deletes look lost, and a second edit undoes the first"
status: backlog
ready: false
creator: Kinan
goal: "Queued offline changes are visible at once, and several offline edits of one entity all survive the sync."
context: |-
  Change an item offline and reopen it: the old values are shown. A deleted item stays in the list.
  If the user edits again, the form starts from the old values and its full PUT undoes the first edit when both sync.
  Cause: lib/features/items/data/cached_items_repository.dart:632-716 (update, patch) and :719-749 (delete) queue the write but never update the cache.
  Same gap: `updateRecipe` in lib/features/recipes/data/cached_recipes_repository.dart:366-405.
  Fix: when a write is queued, apply it to the cached detail and list pages, and remove deleted ids from the list pages. Keep the old `version`. Restore the server copy if the write is later rejected or discarded.
  Item maintenance in the same file already does this (950-963).
  Reproduced: quantity edit to 6, then a form edit of another field; the server ended at 5.
  Must follow the cache-shape ticket: the optimistic write needs a complete detail row.
definition-of-done: "After an offline edit, `fetchItem` offline returns the edited values (test)."
tags:
  - bug
  - severity-high
  - offline
blocked-by:
  - 01MAFYM0Y2PS30BAVJJ0C89DF1
related: []
commits: []
created-at: 2026-12-22T22:40:51Z
updated-at: 2026-12-22T22:40:51.001Z
updated-by: Kinan
---

# Offline item edits and deletes look lost, and a second edit undoes the first

## Definition of Done

- [ ] After an offline edit, `fetchItem` offline returns the edited values (test).
- [ ] Two offline edits of different fields both survive the replay (test).
- [ ] A pull while the edit is pending keeps the edited values; after a permanent rejection the server values return.
- [ ] `updateRecipe` behaves the same.
- [ ] Test: offline delete, then `fetchItems` no longer returns the item.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

