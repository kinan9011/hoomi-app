---
id: 01MAFYQFPBGT2YKHYSQ01P9N5A
title: "Catalog 'Select all' picks hidden rows, and imported rows stay selected"
status: backlog
ready: false
creator: Kinan
goal: The selection always matches the rows the user sees and still has to import.
context: "1. Open a JSON preview, tap \"Select all\" and import: rows of the official catalog that are not on screen are imported, the previewed rows are not.\n   Where: lib/features/printing/data/printing_catalog_controller.dart:169-183; button printing_catalog_screen.dart:276-281.\n   Fix: pass the visible list (computed at printing_catalog_screen.dart:120) to the controller. Using `previewItems` is not enough, because the filter lives in the screen.\n2. After a bulk import with mixed results, the imported rows stay selected.\n   Cause: printing_catalog_controller.dart:189-200 compares external ids with row ids.\n   Fix: prune by the key the import sends: `externalId`, or `id` when it is empty (:591-593 of the screen).\nTests that call these: printing_repository_catalog_test.dart:1030, printing_catalog_printers_redesign_test.dart:706.\nBoth reproduced."
definition-of-done: "\"Select all\" in the preview selects exactly the rows on screen, also with a filter active (tests)."
tags:
  - bug
  - severity-medium
  - printing
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:36Z
updated-at: 2026-12-22T22:42:36.001Z
updated-by: Kinan
---

# Catalog 'Select all' picks hidden rows, and imported rows stay selected

## Definition of Done

- [ ] "Select all" in the preview selects exactly the rows on screen, also with a filter active (tests).
- [ ] The import sends only previewed rows.
- [ ] Official catalog: unchanged, limit of 100 included.
- [ ] After a mixed result only rows that were not imported remain selected (test).
- [ ] This also works for rows without an `externalId` (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

