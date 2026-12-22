---
id: 01MAFYNN8RH8PRXF04X1ZHYTWQ
title: List controllers set state after being disposed
status: backlog
ready: false
creator: Kinan
goal: Switching collection during a request causes no unhandled errors.
context: |-
  Switch the collection during a refresh: the cancelled request sets `state` on a disposed controller, which throws an unhandled `StateError`. The user sees nothing, but it fills crash reports.
  Where (all under lib/features/):
  - items/data/items_controller.dart:226-228, 424, 434, 510, 552, 640
  - supplies/data/supplies_controller.dart:169-171, 207-234, 299, 366, 408, 460, 516
  - food/data/food_controller.dart:204-217
  - shopping/data/shopping_stores_controller.dart:236
  - the trash controller, trash_bin_controller.dart:84-97
  Fix: `if (!mounted) return;` after each `await`, and `if (mounted)` in the `finally` blocks, as `RecipeListController` does.
  Do this after the paging ticket, which changes the same controllers.
  Confirmed by reading.
definition-of-done: "Test per listed controller: dispose during a pending request, then complete it: no error."
tags:
  - bug
  - severity-low
  - inventory
blocked-by:
  - 01MAFYN6VT3GPSF3DKM28Y0R60
related: []
commits: []
created-at: 2026-12-22T22:41:37Z
updated-at: 2026-12-22T22:41:37.001Z
updated-by: Kinan
---

# List controllers set state after being disposed

## Definition of Done

- [ ] Test per listed controller: dispose during a pending request, then complete it: no error.
- [ ] Test: cancel through dispose during `refresh()` for items and supplies: no error.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

