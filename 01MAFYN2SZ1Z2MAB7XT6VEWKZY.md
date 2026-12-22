---
id: 01MAFYN2SZ1Z2MAB7XT6VEWKZY
title: A running pull can hide or revert an item saved at the same time
status: backlog
ready: false
creator: Kinan
goal: A pull never replaces something newer than itself.
context: |-
  Save or create an item while a multi-page pull is running. The pull writes the older version back, or hides the new item until the next fetch. The next edit can raise a false conflict.
  Cause: lib/core/offline/sync_engine.dart:1192-1218 reads the exclusions once, after the last page. Rows already synced or being sent directly are not in that list.
  Fix: exclude everything written since the pull started.
  First re-check what is left once the cache-shape ticket is done: a pull will no longer touch detail rows, so probably only list rows remain.
  Confirmed by reading.
definition-of-done: An item saved during a pull keeps its newer version (test).
tags:
  - bug
  - severity-low
  - offline
blocked-by:
  - 01MAFYM0Y2PS30BAVJJ0C89DF1
related: []
commits: []
created-at: 2026-12-22T22:41:18Z
updated-at: 2026-12-22T22:41:18.001Z
updated-by: Kinan
---

# A running pull can hide or revert an item saved at the same time

## Definition of Done

- [ ] An item saved during a pull keeps its newer version (test).
- [ ] An item created during a pull stays visible offline (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

