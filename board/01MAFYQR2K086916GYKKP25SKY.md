---
id: 01MAFYQR2K086916GYKKP25SKY
title: Late responses mix up the wishlist and trips lists
status: backlog
ready: false
creator: Kinan
goal: The list always matches the current filter and has no gaps.
context: |-
  1. Switching "include fulfilled" on and off quickly can leave the list of the first request on screen with the filter off (wishlist only).
  2. A refresh that finishes during "Load more" leaves a gap in the list. This needs more than 100 entries.
  Where: lib/features/wardrobe/controllers/wardrobe_wishlist_controller.dart:147-214, wardrobe_trips_controller.dart:142-191.
  Fix: a request generation checked in `_fetch` and `loadMore`. Reset `isLoadingMore` on the superseded path, or "Load more" locks up.
  Both reproduced.
definition-of-done: "After on and off in quick succession, the list matches the filter whatever the order of the answers (test)."
tags:
  - bug
  - severity-low
  - wardrobe
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:45Z
updated-at: 2026-12-22T22:42:45.001Z
updated-by: Kinan
---

# Late responses mix up the wishlist and trips lists

## Definition of Done

- [ ] After on and off in quick succession, the list matches the filter whatever the order of the answers (test).
- [ ] A refresh during "Load more" with two loaded pages leaves no gap, for wishlist and trips (tests).
- [ ] "Load more" still works after a superseded request.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

