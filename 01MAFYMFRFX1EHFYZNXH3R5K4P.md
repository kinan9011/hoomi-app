---
id: 01MAFYMFRFX1EHFYZNXH3R5K4P
title: "Background reminders and background sync never work: the token is sent as 'Bearer Bearer'"
status: backlog
ready: false
creator: Kinan
goal: "Background reminders and background sync work, and store data under the right collection."
context: |-
  Expiry and lending reminders never appear, and background sync never pulls anything.
  Cause: lib/background/background_tasks.dart:103 and :362 add `Bearer ` to a stored token that already has the prefix. Both tasks swallow the 401.
  Fix three faults in this one file together:
  1. The double prefix.
  2. The pull (:357-371) sends no `X-Tenant`, so once 1 is fixed it would store the default collection's items under the active collection. The loop (:227-244) also lacks the empty-page stop that sync_engine.dart:1200-1204 has.
  3. Reminders (:142-160) compare with the current time: food expiring today is skipped, and tomorrow is announced as "today". Use `daysUntilExpiry` from lib/core/utils/calendar_days.dart.
  Must follow the cache-shape ticket. Otherwise a working background pull damages the item cache every 15 minutes.
  To decide in this ticket: do reminders cover only the active collection, or all of them?
  Confirmed by reading; not run on a device. The existing background tests inject their own Dio and so miss this.
definition-of-done: "The Dio of both tasks is built by one testable function, and a test checks that a stored `Bearer x` is sent as `Bearer x`."
tags:
  - bug
  - severity-high
  - offline
blocked-by:
  - 01MAFYM0Y2PS30BAVJJ0C89DF1
related: []
commits: []
created-at: 2026-12-22T22:40:58Z
updated-at: 2026-12-22T22:40:58.001Z
updated-by: Kinan
---

# Background reminders and background sync never work: the token is sent as 'Bearer Bearer'

## Definition of Done

- [ ] The Dio of both tasks is built by one testable function, and a test checks that a stored `Bearer x` is sent as `Bearer x`.
- [ ] The pull sends `X-Tenant` for the group it stores under (test).
- [ ] An empty page ends the loop even if `total` is larger (test).
- [ ] Today gives "today", tomorrow "in 1 day", yesterday nothing, at any time of day (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

