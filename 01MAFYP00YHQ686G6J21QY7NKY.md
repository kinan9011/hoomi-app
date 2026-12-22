---
id: 01MAFYP00YHQ686G6J21QY7NKY
title: "Failed meter, payment and prepayment saves are shown as success"
status: backlog
ready: false
creator: Kinan
goal: "A failed utilities write is always reported, and the typed data is kept."
context: |-
  Delete a meter offline: "deleted" is shown, the page closes, and the meter still exists. Add a payment offline: the typed amount and note vanish without an error, so the entry is lost.
  Cause: the controllers swallow the error, so the `catch` blocks in the UI never run. All under lib/features/utilities/data/:
  - utilities_meter_form_controller.dart:148-183 (delete)
  - utilities_payment_list_controller.dart and utilities_prepayment_list_controller.dart (`add`, `delete`, `patch`)
  - utilities_reading_history_controller.dart:204 (`deleteReading`), which shows an error and a success message together
  Fix: rethrow after the rollback, as `createMeter` and `updateMeter` already do. Remove the second message for readings. The CSV sheet (utilities_csv_import_sheet.dart:145) needs its own message when nothing was imported.
  Reproduced for `add`; the others were read.
  Shares the meter section files with the contract-price ticket: do that one first.
definition-of-done: A failed meter delete keeps the page open and shows the error only.
tags:
  - bug
  - severity-high
  - utilities
blocked-by:
  - 01MAFYNVT1GDMHED1AVJQ18BE5
related: []
commits: []
created-at: 2026-12-22T22:41:48Z
updated-at: 2026-12-22T22:41:48.001Z
updated-by: Kinan
---

# Failed meter, payment and prepayment saves are shown as success

## Definition of Done

- [ ] A failed meter delete keeps the page open and shows the error only.
- [ ] A failed payment or prepayment add keeps the typed text and shows an error.
- [ ] A failed edit keeps the sheet open; a failed delete restores the row and shows one message.
- [ ] A CSV import with 0 imported rows does not report success.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

