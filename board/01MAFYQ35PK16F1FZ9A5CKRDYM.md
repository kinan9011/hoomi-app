---
id: 01MAFYQ35PK16F1FZ9A5CKRDYM
title: Homebox import drops photos with the same title but counts them as copied
status: backlog
ready: false
creator: Kinan
goal: "Every attachment is copied, or listed as failed."
context: |-
  A live Homebox import copies an item with two attachments titled `image.jpg`. Only the first is uploaded, both count as copied, and no failure is listed. The user may delete the source believing it is complete.
  Where: lib/features/migration/data/homebox_import_controller.dart:203-224 and `_fileName` :270-279.
  Fix: give equal names within one item a stable suffix by order (`image.jpg`, `image (2).jpg`) before comparing with existing titles.
  Keep: skipping titles that already exist on a second run is deliberate and tested.
  Reproduced: 1 upload, done=2, failures=0.
  Same file as the ticket about the import hanging after Stop.
definition-of-done: "Two attachments with the same title are both uploaded, with different names (test)."
tags:
  - bug
  - severity-medium
  - import
blocked-by:
  - 01MAFYQ158GRWS1FQFHVYX7GJ8
related: []
commits: []
created-at: 2026-12-22T22:42:24Z
updated-at: 2026-12-22T22:42:24.001Z
updated-by: Kinan
---

# Homebox import drops photos with the same title but counts them as copied

## Definition of Done

- [ ] Two attachments with the same title are both uploaded, with different names (test).
- [ ] A second run uploads neither again (test).
- [ ] The existing test "already attached files are not uploaded again" stays green.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

