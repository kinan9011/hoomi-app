---
id: 01MAFYP9B8129R5VNKSA3M3H2B
title: "The wallet filter on 'All transactions' has no effect"
status: backlog
ready: false
creator: Kinan
goal: "Choosing a wallet filters the list, the totals and the export."
context: |-
  All transactions, pick a wallet: the dropdown shows the wallet, but the list, totals and CSV export still cover all wallets.
  Cause: the wallet id is removed in two places:
  - lib/features/expenses/data/transaction_list_controller.dart:198-212
  - lib/features/expenses/data/transactions_query_controller.dart:42-47 (`_pushToList`)
  Fixing only one changes nothing for the user.
  Fix: apply the pinned wallet id only when it is set, in one of the two places, and drop the other.
  Reproduced: the bar held `w1`, the repository call had `accountId=null`.
definition-of-done: "A test through `TransactionsQueryController.updateAccount('w1')` shows `accountId == 'w1'` in the repository call."
tags:
  - bug
  - severity-medium
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:57Z
updated-at: 2026-12-22T22:41:57.001Z
updated-by: Kinan
---

# The wallet filter on 'All transactions' has no effect

## Definition of Done

- [ ] A test through `TransactionsQueryController.updateAccount('w1')` shows `accountId == 'w1'` in the repository call.
- [ ] Choosing "All" clears it again.
- [ ] With a pinned wallet the pinned id still wins, and the bar does not show another wallet.
- [ ] Paging and export keep the chosen wallet.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

