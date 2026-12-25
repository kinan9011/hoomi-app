---
id: 01MAFYMSBQXJM38AKWC2NZYNHJ
title: Changes the server rejects during sync disappear without notice
status: backlog
ready: false
creator: Kinan
goal: The user can see and act on every change the server refused.
context: |-
  The server permanently rejects a queued change. The banner shows a sync error once, then the next flush or a tap on Retry clears it. The change is still failed and will never be sent.
  Cause: `BannerSnapshot` (lib/core/network/network_banner.dart:79-133, 161-183) counts failed attachments but not failed outbox rows. The banner's Retry does not reset failed rows either.
  Fix: count failed rows and offer opening the list from the banner.
  Fix in the same class: a change arriving while the banner reads its counts is missed (:221-238). Diagnostics has `_refreshAgain` for this. An offline collection switch also leaves the old count.
  Follows the diagnostics ticket, because the banner should lead to a list that updates.
  Confirmed by reading.
definition-of-done: With a failed row and no other error the banner stays visible and leads to the list (test).
tags:
  - bug
  - severity-medium
  - offline
blocked-by:
  - 01MAFYMPNXGB70ZYWGPRBZZ35N
related: []
commits: []
created-at: 2026-12-22T22:41:08Z
updated-at: 2026-12-22T22:41:08.001Z
updated-by: Kinan
---

# Changes the server rejects during sync disappear without notice

## Definition of Done

- [ ] With a failed row and no other error the banner stays visible and leads to the list (test).
- [ ] It disappears once the row is retried successfully (test).
- [ ] Two quick outbox changes end in the right count (test).
- [ ] An offline collection switch updates the count (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

