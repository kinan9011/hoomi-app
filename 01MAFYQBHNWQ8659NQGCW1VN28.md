---
id: 01MAFYQBHNWQ8659NQGCW1VN28
title: Partly failed Grocy and recipe imports do not say what is missing
status: backlog
ready: false
creator: Kinan
goal: The summary names every record that was imported incompletely.
context: |-
  A request fails after the parent record was created. A second import skips the parent by name, so the missing part never arrives. Affected: second and later stock batches, remaining shopping-list entries, recipe photos.
  The failure is listed by name, but the message does not say the record exists in part.
  Where: lib/features/migration/data/grocy_source.dart:186-216, 223-245; recipe_import.dart:199-226; summary in live_import_screen.dart:350-356.
  Fix: say what is missing.
  Trap: do not complete existing records on a re-run. The app cannot tell a half-imported product from one the user made, and could add stock twice.
  Shares recipe_import.dart with the recipe-duration ticket.
  Confirmed by reading.
definition-of-done: "When a later batch, a list entry or a photo fails, the summary names the record and says it was created incompletely, with the number of missing parts (tests)."
tags:
  - bug
  - severity-low
  - import
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:32Z
updated-at: 2026-12-22T22:42:32.001Z
updated-by: Kinan
---

# Partly failed Grocy and recipe imports do not say what is missing

## Definition of Done

- [ ] When a later batch, a list entry or a photo fails, the summary names the record and says it was created incompletely, with the number of missing parts (tests).
- [ ] A re-run never adds stock or entries to a record that already existed (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

