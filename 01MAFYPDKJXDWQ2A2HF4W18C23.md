---
id: 01MAFYPDKJXDWQ2A2HF4W18C23
title: Subscription renewal dates drift at the end of the month
status: backlog
ready: false
creator: Kinan
goal: "Renewal dates stay on the original day, or on the last day of shorter months."
context: |-
  Import a monthly subscription that started on 31 January without a next-billing column: the next payment lands on the 3rd of a month. On 29-31 January the create form proposes a date in March.
  Where: lib/features/subscription_tracker/ui/widgets/subscription_form_utils.dart:141-156 (used by the import screen, :229) and subscription_tracker_create_screen.dart:100.
  Fix: compute each date from the original start day plus n periods, clamped to the end of the month. Use the same helper for the create default.
  Reproduced: from 2026-01-31 with today 2026-06-01 the result is 2026-06-03.
  Shares subscription_form_utils.dart with the contract-price ticket.
definition-of-done: "Monthly from 31 January gives 28 February, 31 March, 30 April."
tags:
  - bug
  - severity-medium
  - expenses
blocked-by: []
related:
  - 01MAFYNVT1GDMHED1AVJQ18BE5
commits: []
created-at: 2026-12-22T22:42:01Z
updated-at: 2026-12-22T22:42:02Z
updated-by: Kinan
---

# Subscription renewal dates drift at the end of the month

## Definition of Done

- [ ] Monthly from 31 January gives 28 February, 31 March, 30 April.
- [ ] Quarterly from 30 November and yearly from 29 February are clamped and do not drift.
- [ ] The create form opened on 31 January proposes 28 (or 29) February.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

