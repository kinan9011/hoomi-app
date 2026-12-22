---
id: 01MAFYNK24HR21DJQB041AWGW6
title: A rejected floor-plan marker stays on screen
status: backlog
ready: false
creator: Kinan
goal: The floor plan only shows markers the server accepted or that are queued.
context: |-
  Place two markers quickly while the server rejects both. The first stays on screen although it was never saved, until the plan is reloaded.
  Cause: lib/features/locations/data/floor_plan_controller.dart:245-299. The second rollback restores a state that already contains the first marker.
  Fix: keep the last confirmed marker list and roll back to that. Update it on every success, including queued offline saves.
  Confirmed by reading.
definition-of-done: "Test: two rejected edits leave the original markers."
tags:
  - bug
  - severity-low
  - inventory
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:34Z
updated-at: 2026-12-22T22:41:34.001Z
updated-by: Kinan
---

# A rejected floor-plan marker stays on screen

## Definition of Done

- [ ] Test: two rejected edits leave the original markers.
- [ ] Test: first accepted, second rejected leaves the first marker.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

