---
id: 01MAFYPTP1QP9MFEQJKMK41F4H
title: The amount calculator ignores operator precedence
status: backlog
ready: false
creator: Kinan
goal: The calculator gives the arithmetically correct result.
context: |-
  In the transaction form, `2+3×4` fills in 20 although the whole expression is on screen, and that amount can be saved. `12×` fills in 0, which is refused on save except for balance corrections.
  Where: lib/features/expenses/ui/expenses_transaction_form_screen.dart:2072-2121.
  Fix: multiply and divide first, and ignore a trailing operator.
  Confirmed by reading.
definition-of-done: "`2+3×4` gives 14 and `10−4÷2` gives 8."
tags:
  - bug
  - severity-low
  - expenses
blocked-by: []
related:
  - 01MAFYPFYC7FNCETMYT7277XWM
commits: []
created-at: 2026-12-22T22:42:15Z
updated-at: 2026-12-22T22:42:15.001Z
updated-by: Kinan
---

# The amount calculator ignores operator precedence

## Definition of Done

- [ ] `2+3×4` gives 14 and `10−4÷2` gives 8.
- [ ] `12×` and `12+` give 12.
- [ ] A leading minus and division by zero have a test.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

