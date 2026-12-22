---
id: 01MAFYNF13EKWHAJT0QFPJ6NSN
title: "Offline bulk actions in a location say 'failed' although they are queued"
status: backlog
ready: false
creator: Kinan
goal: "Bulk actions report queued offline changes as saved, not failed."
context: |-
  Delete selected items in a location while offline: the app reports failure, but the deletes run at the next sync.
  Bulk "create maintenance" uses the same loop. A user who retries after the message creates duplicate entries.
  Cause: `_runBulk` in lib/features/locations/data/location_detail_controller.dart:640-690 counts `QueuedOfflineException` as a failure (:673). Message: location_bulk_action_sheet.dart:371-387.
  Fix: count it as saved offline and show `savedOfflineWillSync`.
  Deleted items stay visible until the ticket about offline edits looking lost is done.
  Confirmed by reading.
definition-of-done: "Test: offline bulk delete returns no failures and reports the queued count."
tags:
  - bug
  - severity-medium
  - inventory
blocked-by: []
related:
  - 01MAFYM8XZPVEDTANXWAXZGD2M
commits: []
created-at: 2026-12-22T22:41:30Z
updated-at: 2026-12-22T22:41:30.001Z
updated-by: Kinan
---

# Offline bulk actions in a location say 'failed' although they are queued

## Definition of Done

- [ ] Test: offline bulk delete returns no failures and reports the queued count.
- [ ] Test: the same for bulk maintenance.
- [ ] The snackbar says the change is saved and will sync.
- [ ] A real rejection (403, 422) still counts as failed.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

