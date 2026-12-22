---
id: 01MAFYNXWWA6ZA8M8SCSNJSHYW
title: "Budgets, tags, explorers, statistics and meters keep the old household's data after a switch"
status: backlog
ready: false
creator: Kinan
goal: Switching household reloads every Expenses and Utilities list.
context: |-
  Open Budgets or Utilities in household A, switch to B and open it again: A's data is shown as B's until pull-to-refresh.
  Cause: these providers do not watch the active group. The first six, under lib/features/:
  - expenses/data/budget_list_controller.dart:46
  - expenses/data/tag_groups_list_controller.dart:59
  - expenses/data/tags_list_controller.dart:54
  - expenses/data/explorers_list_controller.dart:46
  - expenses/data/statistics_controller.dart:79
  - utilities/data/utilities_meters_controller.dart:64
  Three more are keyed by id and only go stale: explorer_results_controller.dart:49, transaction_detail_controller.dart:10, transaction_pictures_controller.dart:54.
  Fix: `ref.watch(activeGroupIdProvider)` in each, as calendar and maintenance do. Make sure nothing loads while the id is null.
  Same mistake as in the recipes and stores ticket, but in separate code.
  Reproduced for budgets and meters; the others were read.
definition-of-done: "For each of the first six providers, a test shows a second fetch after the group changes."
tags:
  - bug
  - severity-high
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:45Z
updated-at: 2026-12-22T22:41:45.001Z
updated-by: Kinan
---

# Budgets, tags, explorers, statistics and meters keep the old household's data after a switch

## Definition of Done

- [ ] For each of the first six providers, a test shows a second fetch after the group changes.
- [ ] After a switch no row of the old group is visible, also while loading.
- [ ] The three id-keyed providers watch the group or are autoDispose.
- [ ] When the active group id becomes null, all nine providers drop their data and send no request (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

