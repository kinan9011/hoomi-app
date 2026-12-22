---
id: 01MAFYN4V8CD8KH7EXCWVMZ7QD
title: "Recipes, recipe tags and stores still show the old collection after a switch"
status: backlog
ready: false
creator: Kinan
goal: "Switching collection reloads recipes, recipe tags and stores."
context: |-
  Open Recipes in collection A, switch to B, open Recipes again: A's recipes are still listed. Recipe tags and shopping stores behave the same.
  Cause: these providers do not watch the active group:
  - lib/features/recipes/data/recipe_list_controller.dart:72-111
  - lib/features/recipes/data/recipe_tags_controller.dart:66-81
  - lib/features/shopping/data/shopping_stores_controller.dart:140-148
  Fix: `ref.watch(activeGroupIdProvider)`, as in shopping_lists_controller.dart:122.
  Also check `recipePickerControllerProvider` and `recipeDetailControllerProvider`, which have the same gap while their screen stays open.
  Same mistake in Expenses and Utilities, separate ticket. Agree on one approach and one test helper.
  Confirmed by reading.
definition-of-done: "Test per provider: changing `activeGroupIdProvider` triggers a new fetch and the old rows are gone."
tags:
  - bug
  - severity-high
  - recipes
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:20Z
updated-at: 2026-12-22T22:41:20.001Z
updated-by: Kinan
---

# Recipes, recipe tags and stores still show the old collection after a switch

## Definition of Done

- [ ] Test per provider: changing `activeGroupIdProvider` triggers a new fetch and the old rows are gone.
- [ ] Setting the same group id again does not trigger a fetch.
- [ ] Recipe detail and the recipe picker also reload, or the ticket says why not.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

