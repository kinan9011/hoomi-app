---
id: 01MAFYP48TAFDJRC9PQ62ST3G3
title: "Expenses reads stale cached data: edits overwrite newer changes, new categories never appear"
status: backlog
ready: false
creator: Kinan
goal: Expenses shows server data when online and uses the cache only offline.
context: |-
  1. View a transaction, another member changes it, open Edit and save. The form was filled from the cache and writes the old values back over the newer ones. Wallets behave the same.
  2. Another member adds a category or tag. It never appears here, not even after pull-to-refresh or a restart, until this device writes something in Expenses.
  Where: lib/features/expenses/data/cached_expenses_repository.dart: `fetchAccount` 173-187, `fetchCategories` 199-225, `fetchTransaction` 264-282, `fetchTags` 293-324. Form: expenses_transaction_form_screen.dart:300-301.
  Fix: make all four network-first with the cache as offline fallback, as `fetchAccounts` and `fetchTransactions` in the same file already are.
  Assumption: the server applies the update as sent; the client sends no version.
  Confirmed by reading.
definition-of-done: "With a cached row and a newer server row, `fetchTransaction` and `fetchAccount` return the server row (test)."
tags:
  - bug
  - severity-medium
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:52Z
updated-at: 2026-12-22T22:41:52.001Z
updated-by: Kinan
---

# Expenses reads stale cached data: edits overwrite newer changes, new categories never appear

## Definition of Done

- [ ] With a cached row and a newer server row, `fetchTransaction` and `fetchAccount` return the server row (test).
- [ ] When the network fails, the cached row is returned.
- [ ] The existing test "cache hit returns cached value without network round-trip" is changed on purpose, not deleted.
- [ ] A second `fetchCategories` or `fetchTags` returns a row added on the server (test).
- [ ] Offline, both return the last known list.
- [ ] The corrupt-cache test (`cached_expenses_categories_fallback_test.dart`) still passes.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

