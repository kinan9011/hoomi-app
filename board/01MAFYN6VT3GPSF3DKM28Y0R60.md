---
id: 01MAFYN6VT3GPSF3DKM28Y0R60
title: Loading more during a search or reload sticks or shows the wrong rows
status: backlog
ready: false
creator: Kinan
goal: Paging and searching at the same time always ends with the right rows.
context: |-
  Three symptoms:
  - Supplies: a reload during "Load more" leaves the footer on "Loading more" until a collection switch or restart.
  - Supplies and food: tapping "Load more" while a new search loads discards the search result; old rows stay under the new query.
  - Recipes: scrolling during a search can append to the old rows and overwrite the result.
  Where: lib/features/supplies/data/supplies_controller.dart:189-236, 488-555; lib/features/food/data/food_controller.dart:188-232; lib/features/recipes/data/recipe_list_controller.dart:169-202.
  Fix: follow `ItemsController` (items_controller.dart:233-273, 612-632): `loadMore` reads the request id without raising it, and every reload resets `isLoadingMore`. In addition refuse `loadMore` while a reload runs. ItemsController lacks that last part too.
  Shares recipe_list_controller.dart with the recipes collection-switch ticket: do that one first.
definition-of-done: "Test (supplies): reload during `loadMore` ends with `isLoadingMore == false`, and the next `loadMore` sends a request."
tags:
  - bug
  - severity-medium
  - inventory
blocked-by:
  - 01MAFYN4V8CD8KH7EXCWVMZ7QD
related: []
commits: []
created-at: 2026-12-22T22:41:22Z
updated-at: 2026-12-22T22:41:22.001Z
updated-by: Kinan
---

# Loading more during a search or reload sticks or shows the wrong rows

## Definition of Done

- [ ] Test (supplies): reload during `loadMore` ends with `isLoadingMore == false`, and the next `loadMore` sends a request.
- [ ] Test (supplies, food, recipes, items): `loadMore` during a pending search leaves only search results, whichever response comes first.
- [ ] Test (tag detail): a failed reload during `loadMore` clears the flag (`tag_detail_controller.dart:135-143, 161`).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

