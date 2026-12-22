---
id: 01MAFYNCZQWHTWE3NF9Q9WPAXF
title: Two simultaneous offline check-offs can lose one tick in the cached shopping list
status: backlog
ready: false
creator: Kinan
goal: Overlapping check-offs both stay visible offline.
context: |-
  Two offline check-offs that overlap exactly lose the first tick in the cached list. Both writes stay queued, so the server ends up correct.
  Where: lib/features/shopping/data/cached_shopping_repository.dart:736-766 (read, change, write without a transaction).
  Unproven: that a person can tap that fast. In a test the tick was lost only when both calls started in the same instant; 1 ms apart was fine. A slow phone was not measured.
  Fix: wrap the read and write in `db.transaction`.
definition-of-done: "Test: two `toggleItem` calls started together leave both items checked in the cache."
tags:
  - bug
  - severity-low
  - inventory
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:28Z
updated-at: 2026-12-22T22:41:28.001Z
updated-by: Kinan
---

# Two simultaneous offline check-offs can lose one tick in the cached shopping list

## Definition of Done

- [ ] Test: two `toggleItem` calls started together leave both items checked in the cache.
- [ ] Existing tests in `cached_shopping_offline_writes_test.dart` stay green.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

