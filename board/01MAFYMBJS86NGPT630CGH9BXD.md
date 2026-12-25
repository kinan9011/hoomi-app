---
id: 01MAFYMBJS86NGPT630CGH9BXD
title: "Writes to the same entity are not ordered: old edits win and quick + taps conflict"
status: backlog
ready: false
creator: Kinan
goal: Writes to one entity reach the server in the order the user made them.
context: "Two symptoms, one cause: nothing orders writes to the same entity.\n1. Edit A is still queued, the user saves edit B online, then A is replayed and silently overwrites B.\n   `_advanceVersions` (lib/core/offline/outbox_controller.dart:273-291) raises the version of every queued row, older ones included, so A passes the version check.\n2. Tap + twice quickly on an item quantity. Both PATCHes carry the same version, the second gets a 409, and the user has a conflict with themselves.\n   See lib/features/items/data/item_detail_controller.dart:414-437.\nAffected: items, maintenance, recipes, templates, supplies, floor-plan markers. Shopping already guards against it (`_mustQueue`, cached_shopping_repository.dart:688).\nFix in the shared layer (`dispatch`, outbox_controller.dart:460-479): queue a new write behind an older pending one and start a flush at once.\nCautions:\n- `hasPendingForEntity` (:378-388) also counts the row just enqueued and is not limited to the active group.\n- A write that is merely in flight must not be reported as \"saved offline\".\n- `markDispatching` (:53-65) is a set, not a counter: with two parallel writes, the first to finish exposes the other to a second send.\n- `clamp(1, 9999)` at item_detail_controller.dart:418 turns a quantity of 20000 into 9999 on one tap.\nBoth symptoms were reproduced. The window for symptom 1 is short when the server's return is noticed, and up to 2 minutes (flush timer, lib/core/routing/adaptive_shell.dart:186) after a plain timeout.\nAssumption: the server enforces `If-Match` on PUT and PATCH."
definition-of-done: "With an older pending row, a new write of the same entity is sent after it, in creation order (test)."
tags:
  - bug
  - severity-high
  - offline
blocked-by:
  - 01MAFYM8XZPVEDTANXWAXZGD2M
related: []
commits: []
created-at: 2026-12-22T22:40:54Z
updated-at: 2026-12-22T22:40:54.001Z
updated-by: Kinan
---

# Writes to the same entity are not ordered: old edits win and quick + taps conflict

## Definition of Done

- [ ] With an older pending row, a new write of the same entity is sent after it, in creation order (test).
- [ ] `_advanceVersions` never changes a row older than the synced one (test).
- [ ] Two quick online writes are not reported as queued offline (test).
- [ ] Test: two taps during one pending request end at +2 on a server that enforces `If-Match`, with no conflict row.
- [ ] Test: a failed request returns the UI to the last value the server confirmed.
- [ ] An item with quantity above 9999 changes by exactly one per tap.
- [ ] Test: A pending, B saved online, flush: the server ends with B, for items, supplies, recipes and floor-plan markers.
- [ ] Test: B is sent promptly after A, not after the 2-minute timer.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

