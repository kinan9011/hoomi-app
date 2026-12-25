---
id: 01MAFYQ58YBR47TDD4MD20YBT2
title: "Wardrobe search 'Load more' locks up when the search changes while a page loads"
status: backlog
ready: false
creator: Kinan
goal: Load more works after any change of the search.
context: |-
  Tap "Load more" and change the query, type, sort or saved view before the page arrives. A spinner replaces the button from then on, and only the first 25 hits of any search can be reached.
  Where: lib/features/wardrobe/controllers/wardrobe_items_controller.dart:621 sets the flag; :640-669 return without resetting it. It is also not reset in `_runSearch` :573, `clearSearch` :703, `applySavedView` :941 and the empty-query branch of `setSearchQuery` :518-526.
  Fix: reset the flag wherever a search is superseded.
  Trap: do not reset it in a `finally` without a request-id check, or an old request clears the flag of a newer one.
  Reproduced.
definition-of-done: "For each of query, type, sort and saved view changed during \"Load more\": the flag is false afterwards and the next page can be loaded (tests)."
tags:
  - bug
  - severity-medium
  - wardrobe
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:26Z
updated-at: 2026-12-22T22:42:26.001Z
updated-by: Kinan
---

# Wardrobe search 'Load more' locks up when the search changes while a page loads

## Definition of Done

- [ ] For each of query, type, sort and saved view changed during "Load more": the flag is false afterwards and the next page can be loaded (tests).
- [ ] Clearing the search during "Load more" also resets it.
- [ ] Hits of the superseded page are not added to the new results.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

