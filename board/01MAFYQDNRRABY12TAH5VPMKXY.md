---
id: 01MAFYQDNRRABY12TAH5VPMKXY
title: The batch spool form creates 0 g spools for rows scrolled out of view
status: backlog
ready: false
creator: Kinan
goal: No spool is created from an invalid row.
context: |-
  Add five rows, leave the weight of row 1 empty and submit while row 1 is out of view. No error appears, and a spool with weight 0 is requested. An invalid price also becomes 0.
  Cause: the list is lazy (lib/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart:172), so `validate` (:58) only sees rows on screen, and :256-257 falls back to `0.0`.
  Fix: check the row states in `_submit`, next to the existing filament check, and tell the user which row is wrong.
  Reproduced: weights sent were `[0.0, 500, 500, 500, 500]`.
definition-of-done: Submitting with an empty or zero weight in a row out of view sends nothing and names the row (widget test).
tags:
  - bug
  - severity-medium
  - printing
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:34Z
updated-at: 2026-12-22T22:42:34.001Z
updated-by: Kinan
---

# The batch spool form creates 0 g spools for rows scrolled out of view

## Definition of Done

- [ ] Submitting with an empty or zero weight in a row out of view sends nothing and names the row (widget test).
- [ ] The same for an invalid price.
- [ ] A valid batch of five rows is still sent completely.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

