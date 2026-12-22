---
id: 01MAFYPP60ATYGFRNKTVT2Z2GX
title: Maintenance actions opened from Home show no error when they fail
status: backlog
ready: false
creator: Kinan
goal: The result of a maintenance action is shown wherever the task was opened.
context: |-
  Open a task from Home before visiting Maintenance, and tap "Mark as done" or "Next week". The page closes. If the server refuses, nobody is told; on success there is no Undo.
  Cause: the only listener for the message is lib/features/maintenance/ui/maintenance_screen.dart:177-183, and that screen is not built in this case. Detail page: maintenance_task_detail_screen.dart:192-206.
  Fix: listen at shell level, or show the result from the detail page through a messenger captured before the pop. Do not show it twice when the Maintenance screen is alive.
  Confirmed by reading, including go_router 17.5.0.
definition-of-done: "A failed \"Mark as done\" from a page opened from Home shows one error."
tags:
  - bug
  - severity-low
  - maintenance
blocked-by: []
related:
  - 01MAFYPHZATVZMJ59YVTV2MJQ8
commits: []
created-at: 2026-12-22T22:42:10Z
updated-at: 2026-12-22T22:42:10.001Z
updated-by: Kinan
---

# Maintenance actions opened from Home show no error when they fail

## Definition of Done

- [ ] A failed "Mark as done" from a page opened from Home shows one error.
- [ ] A success shows the message with Undo where undo is allowed.
- [ ] Opened from the Maintenance list, still exactly one message appears.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

