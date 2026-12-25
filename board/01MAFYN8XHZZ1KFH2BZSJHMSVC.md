---
id: 01MAFYN8XHZZ1KFH2BZSJHMSVC
title: German number fields misread their own thousands separator (food 1.000 becomes 1)
status: backlog
ready: false
creator: Kinan
goal: The number shown in a quantity field is the number that is saved.
context: |-
  In German, open a food item at 999 and tap +. The field shows "1.000", and submitting records 1. From 1500, "1.501" is recorded as 1.501.
  Where: lib/features/food/ui/food_item_detail_screen.dart:1321-1344.
  Supplies has the opposite fault: typing "1.5" is read as 15 (lib/features/supplies/ui/widgets/supplies_formatters.dart:13-28).
  Fix: turn grouping off in the editable field, and use a separate field formatter because `formatSupplyQuantity` is shared.
  Trap: switching supplies to `parsePantryNumber` alone creates the food bug there. Change formatter and parser together.
  The format and parse functions were tested; the button path was read. English and Arabic round-trip correctly.
definition-of-done: "Test (de): food field at 999, tap +, submit sends 1000; 1500, tap +, sends 1501."
tags:
  - bug
  - severity-medium
  - inventory
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:24Z
updated-at: 2026-12-22T22:41:24.001Z
updated-by: Kinan
---

# German number fields misread their own thousands separator (food 1.000 becomes 1)

## Definition of Done

- [ ] Test (de): food field at 999, tap +, submit sends 1000; 1500, tap +, sends 1501.
- [ ] Test (de): supplies "1.5" shows the whole-number error, in restock and in consume.
- [ ] Test (de): the supplies consume stepper above 999 sends the number shown.
- [ ] Stock of 0.6667 can be consumed completely from the prefilled value.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

