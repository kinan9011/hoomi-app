---
id: 01MAFYNSRSC67ACVDZ4TW6HTXE
title: "'Retry' after a failed item save still runs when the form is closed"
status: backlog
ready: false
creator: Kinan
goal: The Retry message disappears with the form.
context: |-
  A save fails, the user leaves the form and discards, then taps Retry within 8 seconds. The callback runs on a closed screen and throws. Nothing is saved.
  Where: lib/features/items/ui/item_form_screen.dart:70, 104, 122.
  Fix: remove the message when the form closes. A bare `mounted` check would leave a Retry button that does nothing.
  Confirmed by reading.
definition-of-done: "Widget test: failed save, leave the form: the Retry message is gone."
tags:
  - bug
  - severity-low
  - inventory
blocked-by: []
related:
  - 01MAFYNH18V690V214NCD55W6J
commits: []
created-at: 2026-12-22T22:41:41Z
updated-at: 2026-12-22T22:41:41.001Z
updated-by: Kinan
---

# 'Retry' after a failed item save still runs when the form is closed

## Definition of Done

- [ ] Widget test: failed save, leave the form: the Retry message is gone.
- [ ] Widget test: Retry still works while the form is open.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

