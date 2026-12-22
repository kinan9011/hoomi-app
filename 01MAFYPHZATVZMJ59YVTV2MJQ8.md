---
id: 01MAFYPHZATVZMJ59YVTV2MJQ8
title: Due days are off by one around the spring clock change
status: backlog
ready: false
creator: Kinan
goal: Day counts are right on every day of the year.
context: |-
  A task due on Sunday 29 March 2026, viewed on Monday in Germany, says "Today" and is not in the Late group. Before the change, 10 March to 20 April counts 40 days instead of 41.
  Cause: days are computed from hours. Under lib/features/: maintenance/ui/widgets/maintenance_actions.dart:45, reports/ui/widgets/reports_summary_cards.dart:282-286, expenses/ui/expenses_transactions_all_screen.dart:470, expenses/ui/expenses_transaction_form_screen.dart:1335, expenses/ui/widgets/transaction_filter_bar.dart (`_formatRange`).
  Fix: use `daysUntilExpiry` from lib/core/utils/calendar_days.dart, and `DateTime(y, m, d - 1)` for "yesterday".
  Only labels are wrong; no data changes. Reproduced with TZ=Europe/Berlin.
definition-of-done: "With TZ=Europe/Berlin, a task due 29 March 2026 viewed on 30 March gives -1, and 10 March to 20 April gives 41 (test)."
tags:
  - bug
  - severity-low
  - maintenance
blocked-by: []
related:
  - 01MAFYP9B8129R5VNKSA3M3H2B
commits: []
created-at: 2026-12-22T22:42:06Z
updated-at: 2026-12-22T22:42:06.001Z
updated-by: Kinan
---

# Due days are off by one around the spring clock change

## Definition of Done

- [ ] With TZ=Europe/Berlin, a task due 29 March 2026 viewed on 30 March gives -1, and 10 March to 20 April gives 41 (test).
- [ ] The warranty card uses the same helper.
- [ ] "Yesterday" is right on the day after both clock changes.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

