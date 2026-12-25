---
id: 01MAFYQY5CEWS2Z3XNK989JX4V
title: "Resetting a location's colour or icon is not shown until reload"
status: backlog
ready: false
creator: Kinan
goal: A reset is visible at once.
context: |-
  Open the customisation dialog of a printing location, tap reset and save. The old colour and icon stay on screen until the list is reloaded.
  Cause: `copyWith` in lib/features/printing/data/printing_kanban_controller.dart:37-38 cannot set null; used at :280-286.
  Fix: build the `PrintingLocationColumn` directly in `setLocationCustomizations`. It is the only place that changes these fields.
  Confirmed by reading.
definition-of-done: "After reset and save, colour and icon are null in the state at once (test)."
tags:
  - bug
  - severity-low
  - printing
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:51Z
updated-at: 2026-12-22T22:42:51.001Z
updated-by: Kinan
---

# Resetting a location's colour or icon is not shown until reload

## Definition of Done

- [ ] After reset and save, colour and icon are null in the state at once (test).
- [ ] Resetting only the colour keeps the icon.
- [ ] Moving a spool between columns keeps both.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

