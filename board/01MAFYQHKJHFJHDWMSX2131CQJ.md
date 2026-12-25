---
id: 01MAFYQHKJHFJHDWMSX2131CQJ
title: A failed refresh replaces wardrobe lists with an error page
status: backlog
ready: false
creator: Kinan
goal: A failed refresh keeps the data on screen and says it failed.
context: |-
  A pull-to-refresh or background reload fails while looks, rules, lending or reports are on screen. An error page replaces the list until Retry works. Nothing is lost.
  Where, under lib/features/wardrobe/controllers/: wardrobe_looks_controller.dart:218-230, wardrobe_rules_controller.dart:135-147, wardrobe_lending_controller.dart:174-189, wardrobe_reports_controller.dart:122-134.
  Fix: use the `_fail` pattern of wardrobe_wishlist_controller.dart:226-233, and still report the failure in a snackbar.
  Reproduced for looks; the other three have the same code.
definition-of-done: "For all four: a failed refresh with data on screen keeps the data (tests)."
tags:
  - bug
  - severity-low
  - wardrobe
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:38Z
updated-at: 2026-12-22T22:42:38.001Z
updated-by: Kinan
---

# A failed refresh replaces wardrobe lists with an error page

## Definition of Done

- [ ] For all four: a failed refresh with data on screen keeps the data (tests).
- [ ] The user is told that the refresh failed.
- [ ] A failed first load still shows the error page.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

