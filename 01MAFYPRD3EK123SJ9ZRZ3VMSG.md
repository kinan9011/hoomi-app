---
id: 01MAFYPRD3EK123SJ9ZRZ3VMSG
title: Statistics ignores the fiscal-year start on the first load
status: backlog
ready: false
creator: Kinan
goal: "Statistics uses the fiscal-year setting, or does not claim to."
context: |-
  Opening Statistics always sends the first request without `fiscalYearStart`, and nothing reloads when the setting arrives.
  Where: lib/features/expenses/data/statistics_controller.dart:89-94, 137-143; expenses_statistics_screen.dart:49, 56, 252-263.
  Unproven: that the user sees wrong data. The screen always asks for monthly buckets, and the code comment says the setting only changes yearly ones.
  First step: find out whether the backend's `/statistics/monthly` answers differently for monthly buckets.
  If it does, await the setting before the first load. If not, the "(Fiscal)" title is misleading.
  Shares statistics_controller.dart with the household-switch ticket.
definition-of-done: "The backend's behaviour for monthly granularity with `fiscalYearStart` is written on the ticket."
tags:
  - bug
  - severity-low
  - expenses
blocked-by: []
related:
  - 01MAFYNXWWA6ZA8M8SCSNJSHYW
commits: []
created-at: 2026-12-22T22:42:13Z
updated-at: 2026-12-22T22:42:13.001Z
updated-by: Kinan
---

# Statistics ignores the fiscal-year start on the first load

## Definition of Done

- [ ] The backend's behaviour for monthly granularity with `fiscalYearStart` is written on the ticket.
- [ ] If it matters: the first request carries the value (test with a delayed preference).
- [ ] If it does not: the "(Fiscal)" title is removed for this chart.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

