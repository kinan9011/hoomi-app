---
id: 01MAFYPFYC7FNCETMYT7277XWM
title: "'Log as expense' drops the currency"
status: backlog
ready: false
creator: Kinan
goal: "An amount logged as an expense keeps its currency, or the user is told it differs."
context: |-
  Log a USD 12.00 subscription as an expense: the form shows 12.00 on the first wallet, which may be in EUR. Saving books 12 EUR.
  Where: lib/features/expenses/data/expense_quick_log.dart:7. Callers: subscription_tracker_detail_screen.dart:289, meter_detail_payments_section.dart:147, shopping_list_detail_screen.dart:329.
  Fix: pass the source currency and preselect a wallet in that currency. If there is none, show the original amount and currency. Do not convert silently.
  Confirmed by reading.
definition-of-done: "`expenseCreateUri` carries the currency and all three callers pass it."
tags:
  - bug
  - severity-medium
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:04Z
updated-at: 2026-12-22T22:42:04.001Z
updated-by: Kinan
---

# 'Log as expense' drops the currency

## Definition of Done

- [ ] `expenseCreateUri` carries the currency and all three callers pass it.
- [ ] With a matching wallet it is preselected.
- [ ] Without one the form states the original amount and currency.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

