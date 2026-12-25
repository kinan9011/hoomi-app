---
id: 01MAFYNAXFMYYS7T5HA1CQCV29
title: "Adding '1.5 kg flour' to a shopping list adds 5 x 'kg flour'"
status: backlog
ready: false
creator: Kinan
goal: Quick add keeps decimal quantities intact and never crashes.
context: |-
  Adding "1.5 kg flour" puts 5 x "kg flour" on the list, because "1." is removed as list numbering.
  Where: lib/features/shopping/ui/widgets/shopping_detail_inline_add.dart:228 (`_bullet`), :243 and :246 (`int.parse`).
  A line with a 20-digit number throws `FormatException`. `build()` calls the same parser (:137), so the whole widget fails.
  Fix: do not treat `<digits>.` as numbering when a digit follows, e.g. `\d+[.)](?!\d)`. Use `int.tryParse` and keep the line as the name when it fails.
  Do not require a space after the number: "1.Eggs" must keep working.
  Reproduced.
definition-of-done: "Test: \"1.5 kg flour\" and \"0.5 l Milk\" keep their full text with quantity 1."
tags:
  - bug
  - severity-medium
  - inventory
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:26Z
updated-at: 2026-12-22T22:41:26.001Z
updated-by: Kinan
---

# Adding '1.5 kg flour' to a shopping list adds 5 x 'kg flour'

## Definition of Done

- [ ] Test: "1.5 kg flour" and "0.5 l Milk" keep their full text with quantity 1.
- [ ] Test: "1. Eggs", "1.Eggs" and "2) Rice" still lose their numbering.
- [ ] Test: a 20-digit leading or trailing number does not throw.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

