---
id: 01MAFYMPNXGB70ZYWGPRBZZ35N
title: The sync diagnostics screen freezes after its first load
status: backlog
ready: false
creator: Kinan
goal: The diagnostics screen always shows the current queue.
context: |-
  Open the sync diagnostics screen: after the first load, pending, failed and conflict lists never update, and a retry seems to do nothing. Leaving and reopening does not help.
  Cause: lib/core/offline/diagnostics_provider.dart:232-234 stores the `whenComplete` future but compares it with the inner one, so the "refresh running" guard never clears.
  Fix: one line, compare the same future. The existing `_refreshAgain` loop then works as intended.
  Reproduced: outbox had 1 row, diagnostics showed 0 after an explicit `refresh()`.
definition-of-done: A row enqueued after the first load appears without reopening the screen (test).
tags:
  - bug
  - severity-medium
  - offline
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:05Z
updated-at: 2026-12-22T22:41:05.001Z
updated-by: Kinan
---

# The sync diagnostics screen freezes after its first load

## Definition of Done

- [ ] A row enqueued after the first load appears without reopening the screen (test).
- [ ] "Retry all" also resets rows that failed after the first load (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

