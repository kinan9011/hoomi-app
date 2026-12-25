---
id: 01MAFYMVPWJYNB7J9BV2X4YG61
title: Maintenance or sub-items added to an item created offline never sync
status: backlog
ready: false
creator: Kinan
goal: Everything attached to an offline-created item follows it to the server.
context: |-
  Create an item offline, open it, add a maintenance entry, reconnect. The item syncs, but the entry is still posted to `/items/client-.../maintenance` and is lost as a failed row.
  Cause: the id remap in lib/core/offline/outbox_controller.dart:544-578 only rewrites `id`. The maintenance payload uses `itemId` (cached_items_repository.dart:918-923), and a sub-item uses `request.parentId` (item_detail_screen.dart:642).
  Fix: rewrite `itemId` and `request.parentId` too.
  The kept temporary id was reproduced. That the server rejects it is an assumption.
  Shares outbox_controller.dart with the write-ordering ticket: do not work both at once.
definition-of-done: "After the item create syncs, queued maintenance of it targets the server id (test)."
tags:
  - bug
  - severity-medium
  - offline
blocked-by: []
related:
  - 01MAFYMBJS86NGPT630CGH9BXD
commits: []
created-at: 2026-12-22T22:41:10Z
updated-at: 2026-12-22T22:41:10.001Z
updated-by: Kinan
---

# Maintenance or sub-items added to an item created offline never sync

## Definition of Done

- [ ] After the item create syncs, queued maintenance of it targets the server id (test).
- [ ] The same for a sub-item's `parentId` (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

