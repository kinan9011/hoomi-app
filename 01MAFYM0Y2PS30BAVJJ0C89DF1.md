---
id: 01MAFYM0Y2PS30BAVJJ0C89DF1
title: "Sync overwrites full cached items with short list rows, and the next offline save blanks fields"
status: backlog
ready: false
creator: Kinan
goal: "A pull never damages cached item details, so an offline edit cannot empty fields the user did not touch."
context: |-
  Editing an item offline after a reconnect can send empty serial number, notes, manufacturer and custom fields to the server.
  The version check passes, so no conflict appears.
  Cause: list summaries, full details and helper rows all use the entity type `item` in the offline cache.
  - lib/core/offline/sync_reconciler.dart:52-69 replaces the full cached item with the list summary on every pull.
  - The form then loads that row (lib/features/items/data/item_form_controller.dart:553-570) and saves a full PUT (:1107-1163).
  - lib/core/offline/sync_reconciler.dart:83-90 also marks helper rows (`path:<id>`, `maintenance:<id>`, `lending:<id>` and five more) as deleted. `_writeJson` in lib/features/items/data/cached_items_repository.dart:176-193 never revives them, so a viewed item no longer opens offline.
  Fix both in one ticket. Repairing only the helper rows makes the blank-field bug much easier to reach.
  Fix: give summaries their own entity type, never write one over a detail, sweep only summaries, and write `deleted: 0` on every cache upsert.
  Do NOT merge the summary into the cached detail. That pairs a new version with old notes, and the next PUT reverts another member's change.
  Also covers: cached_items_repository.dart:588 (online create) and the replayed create in lib/core/offline/sync_engine.dart:896-900. Offline search (`_searchItems`) must read the new type.
  Two hunters found this independently, and both the blank save and the unopenable item were reproduced against a fake server.
  Assumption: the server stores empty strings and lists as sent.
definition-of-done: "After detail load, pull, offline edit of the name only, the queued PUT still carries serial, notes and custom fields (test)."
tags:
  - bug
  - severity-critical
  - offline
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:40:43Z
updated-at: 2026-12-22T22:40:43.001Z
updated-by: Kinan
---

# Sync overwrites full cached items with short list rows, and the next offline save blanks fields

## Definition of Done

- [ ] After detail load, pull, offline edit of the name only, the queued PUT still carries serial, notes and custom fields (test).
- [ ] An item with only a summary cached cannot be saved as a full PUT from the edit form (test).
- [ ] Offline list and search still show pulled items and offline-created items (test).
- [ ] Summary rows from an older app version are never read as details after upgrade.
- [ ] All eight kinds of row stay readable offline after a pull (test).
- [ ] Every cache upsert writes `deleted: 0`, so rows already damaged on user devices recover on the next read (test).
- [ ] Test: view an item online, reconnect, go offline: the detail controller reaches `loaded`.
- [ ] An item missing on the server is still swept.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

