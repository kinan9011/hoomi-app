---
id: 01MAFYQ7DRHTY2APVFXY562EJ1
title: A wear logged offline gets the wrong day and is reported as failed
status: backlog
ready: false
creator: Kinan
goal: "An offline wear counts once, on the day it was worn, and is reported as saved."
context: "1. Log a wear offline on Monday and reconnect on Wednesday: it is recorded for Wednesday. History, calendar and \"last worn\" are wrong.\n   Cause: the queued request carries no date (lib/features/wardrobe/data/cached_wardrobe_items_repository.dart:209-218, 281-287). Per test/features/wardrobe/fixtures/contracts/wear.md:27 the server then uses the current time.\n   Fix: set `wornOn` in `logWear` for the queued copy only, taken before the network call. Online calls must stay without a client clock value; that is deliberate.\n2. On the item detail screen the queued wear is shown as failed, so a second tap stores a second wear.\n   Cause: `logWear` in lib/features/wardrobe/controllers/wardrobe_item_detail_controller.dart:738-746 catches everything and returns false. The Today and look screens handle `WardrobeQueuedOfflineException`.\nConfirmed by reading."
definition-of-done: "A wear queued offline carries the time of the tap in `worn_on`, UTC (extend `cached_wardrobe_items_repository_test.dart`)."
tags:
  - bug
  - severity-medium
  - wardrobe
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:28Z
updated-at: 2026-12-22T22:42:28.001Z
updated-by: Kinan
---

# A wear logged offline gets the wrong day and is reported as failed

## Definition of Done

- [ ] A wear queued offline carries the time of the tap in `worn_on`, UTC (extend `cached_wardrobe_items_repository_test.dart`).
- [ ] An online wear still sends no `worn_on` (test).
- [ ] An explicit `wornOn` from a caller is kept.
- [ ] Offline, the detail screen shows the "queued" message and stores exactly one wear (test).
- [ ] Real errors still show the error message.
- [ ] The callers of move, status and update are checked for the same mistake.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

