---
id: 01MAFYQT68YV28VVN15V39QS5C
title: Lists are not refreshed after a stopped or failed import
status: backlog
ready: false
creator: Kinan
goal: Everything an import wrote shows up at once.
context: |-
  Press Stop, or let the source fail, after some records were written. The lists in the app do not show them until they reload some other way.
  Cause: lib/features/migration/data/live_import_controller.dart:108-115 calls `_onChanged` only on success. Cancel is at :58-66.
  Fix: call it on stop and on error too, if something was written. Leaving the screen during an import needs its own answer, because the provider's `ref` is gone by then.
  Confirmed by reading.
definition-of-done: Stop during writing triggers the change callback once (test).
tags:
  - bug
  - severity-low
  - import
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:47Z
updated-at: 2026-12-22T22:42:47.001Z
updated-by: Kinan
---

# Lists are not refreshed after a stopped or failed import

## Definition of Done

- [ ] Stop during writing triggers the change callback once (test).
- [ ] A failed write does the same (test).
- [ ] Stop while reading, before anything was written, does not trigger it.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

