---
id: 01MAFYPM3X6764G30D2BP52KHN
title: The calendar hides a source that failed and keeps the gap until restart
status: backlog
ready: false
creator: Kinan
goal: A month with missing data says so and loads again.
context: |-
  Open the calendar offline, then reconnect: renewals and outfits are missing for that month without a hint, and coming back to the month does not load them. One source answering 500 has the same effect. Starting the app offline on Home is enough, because the Home widget uses the same controller.
  Where: lib/features/calendar/data/calendar_repository.dart:80-108 and calendar_controller.dart (`loadMonth`, `loadedMonths`).
  Fix: return which sources failed or were skipped, show a small notice, and do not mark such a month as loaded. Avoid a request on every frame while offline.
  Keep: sources failing independently is deliberate and tested. Only the silence and the caching are wrong.
  Confirmed by reading.
definition-of-done: A month with a failed or skipped source is fetched again on the next visit (test).
tags:
  - bug
  - severity-medium
  - calendar
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:08Z
updated-at: 2026-12-22T22:42:08.001Z
updated-by: Kinan
---

# The calendar hides a source that failed and keeps the gap until restart

## Definition of Done

- [ ] A month with a failed or skipped source is fetched again on the next visit (test).
- [ ] The screen names the missing source.
- [ ] The events that did load stay visible, and the existing partial-failure test passes.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

