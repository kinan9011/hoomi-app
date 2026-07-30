# SDD Progress Ledger — Expenses All-Transactions

* Started: 2026-07-30
* Plan: docs/superpowers/plans/2026-07-30-expenses-all-transactions.md
* Spec: docs/superpowers/specs/2026-07-30-expenses-all-transactions-design.md

## Tasks

- [x] Task 1: TransactionQuery model + enums (commits 63f89434..e17c3ff3, review clean)
- [x] Task 2: TransactionListOut model (commits e17c3ff3..8fd74d21, review clean after import fix)
- [x] Task 3: Repository.fetchTransactions typed (commits 8fd74d21..ace8322f, review clean; out-of-scope compile errors expected for Tasks 4, 7)
- [x] Task 4: TransactionListController rewrite (commits ace8322f..f5e1b3ec, review approved with 3 documented deviations: stale-while-revalidate, _runFetch uses captured query, selection cleared unconditionally)
- [x] Task 5: TransactionsQueryController (commits f5e1b3ec..1c523b4a, review clean)
- [x] Task 6: TransactionCalendarController (commits 1c523b4a..93527ce0, review approved with fix: mounted guard + stronger error test)
- [x] Task 7: CachedExpensesRepository cache key fix (commits 93527ce0..6050784e, review clean; Minor semantic concern about page-keyed entries for Tasks 11/14)
- [x] Task 8: TransactionTagPicker widget (commits 6050784e..3d503f2e, review clean; overflow semantics changed from "total tags" to "selected tags not visible", downstream Tasks 9/10/14 must confirm)
- [x] Task 9: TransactionFilterBar widget (commits 3d503f2e..9da52717, review approved with fix: cancel stale debounce on didUpdateWidget)
- [x] Task 10: TransactionsFilterSheet (commits 9da52717..1be0532b, review clean; bar layout overflow masked by horizontal-scroll wrapper, real fix in Task 11)
- [x] Task 11: List row + table + totals + selection + pagination (commits 1be0532b..0bc6baf7, review approved with fixes: dedupe table selection, totals test gap closed)
- [x] Task 12: TransactionCalendarView + day (commits 0bc6baf7..7eb72ee2, review clean)
- [x] Task 13: ExportDialog (commits 7eb72ee2..e664c323, review clean; CSV result-surfacing deferred to Task 14 screen)
- [x] Task 14: All-transactions screen + route swap (commits e664c323..1733f293, review approved with fix: localized today/yesterday labels)
- [x] Task 15: ARB keys + analytics (commits 1733f293..17861cf0, review approved with fix: German Clear = Auswahl aufheben)
- [ ] Task 2: TransactionListOut model
- [ ] Task 3: Repository.fetchTransactions typed
- [ ] Task 4: TransactionListController rewrite
- [ ] Task 5: TransactionsQueryController
- [ ] Task 6: TransactionCalendarController
- [ ] Task 7: CachedExpensesRepository cache key fix
- [ ] Task 8: TransactionTagPicker widget
- [ ] Task 9: TransactionFilterBar widget
- [ ] Task 10: TransactionsFilterSheet
- [ ] Task 11: List row + table + totals + selection + pagination
- [ ] Task 12: TransactionCalendarView + day
- [ ] Task 13: ExportDialog
- [ ] Task 14: All-transactions screen + route swap
- [ ] Task 15: ARB keys + analytics
- [ ] Task 16: Final verification