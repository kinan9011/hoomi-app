---
id: 01MAFYMDJ3HX2VDTAHKGVVKDSV
title: "Saving a form overwrites another member's change made while the form was open"
status: backlog
ready: false
creator: Kinan
goal: A save is checked against the version the form was loaded with.
context: |-
  Another member changes an entity while your form is open, the cache refreshes, and your save overwrites their change without a conflict.
  Cause: the version is read from the cache at save time, not when the form was loaded.
  - lib/features/items/data/cached_items_repository.dart:643
  - lib/features/supplies/data/cached_supplies_repository.dart:356
  - lib/features/recipes/data/cached_recipes_repository.dart:383
  Reproduced for items. Read only for supplies and recipes, where a live event is enough to trigger it.
  Fix: carry the version of the loaded form into the update call.
  Look up first: does an attachment upload raise the item version on the backend? The item form uploads photos before the PUT (item_form_controller.dart:1085), so a fixed version could then conflict with the user's own upload.
  The write-ordering ticket does not fix this; it is a separate cause in the same files.
definition-of-done: "Test for items, supplies and recipes: cache moves from version n to n+1 while the form is open; the save sends `If-Match: n`."
tags:
  - bug
  - severity-medium
  - offline
blocked-by:
  - 01MAFYMBJS86NGPT630CGH9BXD
related: []
commits: []
created-at: 2026-12-22T22:40:56Z
updated-at: 2026-12-22T22:40:56.001Z
updated-by: Kinan
---

# Saving a form overwrites another member's change made while the form was open

## Definition of Done

- [ ] Test for items, supplies and recipes: cache moves from version n to n+1 while the form is open; the save sends `If-Match: n`.
- [ ] Test: the resulting 409 ends as a conflict for the user, not as an overwrite.
- [ ] Saving an item with a newly added photo does not conflict with itself.
- [ ] Templates and maintenance entries are checked for the same pattern (not reviewed here).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

