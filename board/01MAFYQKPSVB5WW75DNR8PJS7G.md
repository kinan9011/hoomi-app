---
id: 01MAFYQKPSVB5WW75DNR8PJS7G
title: "Retrying 'Wear this today' on a look counts pieces twice"
status: backlog
ready: false
creator: Kinan
goal: A retry logs only the pieces that failed.
context: |-
  Tap "Wear this today" on a look and one piece fails. The message says logging failed, so the user taps again. All pieces are sent again, and those that had worked count twice.
  Where: lib/features/wardrobe/ui/looks/wardrobe_look_detail_screen.dart:741-773.
  Fix: remember the succeeded and queued item ids until one run finishes without a failure, then clear them. Wearing a look twice in a day is legitimate.
  Out of scope: a timeout after the server already stored the wear; that needs server support.
  Confirmed by reading.
definition-of-done: "After a partial failure, the second tap sends only the failed pieces (widget test)."
tags:
  - bug
  - severity-medium
  - wardrobe
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:40Z
updated-at: 2026-12-22T22:42:41Z
updated-by: Kinan
---

# Retrying 'Wear this today' on a look counts pieces twice

## Definition of Done

- [ ] After a partial failure, the second tap sends only the failed pieces (widget test).
- [ ] Pieces queued offline are not sent again.
- [ ] After a complete success, a new tap logs all pieces again.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

