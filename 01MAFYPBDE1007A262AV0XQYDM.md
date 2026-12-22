---
id: 01MAFYPBDE1007A262AV0XQYDM
title: Meter readings and payments show UTC times and the wrong day
status: backlog
ready: false
creator: Kinan
goal: Utilities dates and times are shown in local time and survive an unchanged edit.
context: |-
  In Germany a reading taken at 14:30 is listed as 12:30, and a payment dated 10 July as 9 July. Opening and confirming the pickers in the reading edit sheet moves the reading by the UTC offset.
  Where: parser lib/features/utilities/models/utilities_models.dart:571, 577. Display: meter_detail_readings_section.dart:263, 365, 409; utilities_reading_history_screen.dart:239; meter_detail_payments_section.dart:249, 399; utilities_stats_screen.dart:1531.
  Fix: a separate converter for `readingAt`, and treat `paidAt` as a calendar day, as prepayments already do. Payments stored earlier hold 22:00Z or 23:00Z, so read them with `calendarDate` from lib/core/utils/calendar_days.dart.
  Trap: do not convert inside the shared `_dateTimeFromJson`. Contract dates use it too and would move back a day in the Americas on every save.
  Assumption: the backend accepts midnight UTC for `paidAt`.
  Shares the meter section files with the meter-refresh ticket: do not work both at once.
definition-of-done: "With `TZ=Europe/Berlin`, `12:30Z` shows 14:30 in the section, the history and the delete dialog."
tags:
  - bug
  - severity-medium
  - utilities
blocked-by: []
related:
  - 01MAFYP25AV06DCV4FHBC3SXVJ
commits: []
created-at: 2026-12-22T22:41:59Z
updated-at: 2026-12-22T22:41:59.001Z
updated-by: Kinan
---

# Meter readings and payments show UTC times and the wrong day

## Definition of Done

- [ ] With `TZ=Europe/Berlin`, `12:30Z` shows 14:30 in the section, the history and the delete dialog.
- [ ] Confirming both pickers unchanged leaves `readingAt` unchanged.
- [ ] A payment dated 10 July shows 10 July in Berlin and in New York, also after an edit.
- [ ] A contract saved unchanged in New York keeps its dates.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

