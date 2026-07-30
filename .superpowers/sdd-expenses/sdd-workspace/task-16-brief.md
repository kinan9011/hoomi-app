## Task 16: Final verification

**Files:** none (verification only).

- [ ] **Step 1: Run dart fix**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart fix --apply`
Expected: 0 changes (already clean).

- [ ] **Step 2: Run analyzer**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart analyze`
Expected: 0 errors. Warnings acceptable only if pre-existing.

- [ ] **Step 3: Run all expenses tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses test/routing`
Expected: All PASS.

- [ ] **Step 4: Build debug APK**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter build apk --debug`
Expected: Build succeeds.

- [ ] **Step 5: Manual smoke checklist**

Open the app and verify:
- `/expenses/transactions` opens the new screen (not the placeholder).
- `/expenses/wallets/:id/transactions` opens the new screen pinned to that account.
- Filtering by account/category/type/date range/tag triggers debounced reload.
- Sorting by date/amount/type works and toggles asc/desc.
- Pagination: prev/next + page size dropdown work.
- Selection: select-all toggles current page; batch delete dialog removes transactions.
- View mode toggle: switch to calendar, see month grid, tap a day → switches to list with that day's date range.
- Add button opens create form; edit/delete open the right screens.
- Export opens the dialog and calls the repository.
- Pull-to-refresh reloads.

- [ ] **Step 6: Final commit (if any analyzer-driven fixes)**

```bash
cd /home/kinan/Other/Develope/hoomi_app && git status --short
# If anything to commit:
git add -A && git commit -m "chore(expenses): analyzer + smoke-test fixes"
```

---

## Self-Review

**Spec coverage:**

| Spec requirement | Task |
| --- | --- |
| Shared global + wallet-scoped screen | 14 |
| TransactionListOut + totals parsing | 2 |
| TransactionQuery + enums + page sizes | 1 |
| Cache key by canonical query JSON minus page, no cancel-token hash | 7 |
| Sealed TransactionListState + controller sequencing | 4 |
| TransactionsQueryController + view mode + page reset | 5 |
| TransactionCalendarController | 6 |
| Filter bar (inline) | 9 |
| Filter sheet (mobile) | 10 |
| Tag picker + mode | 8 |
| List row, table, totals card, selection bar, pagination | 11 |
| Calendar view + day cell | 12 |
| Export dialog | 13 |
| Vue parity: search/account/category/type/date/tags/sort/sortDir/pageSize/page | 4, 5, 9 |
| Vue parity: selection / batch delete / edit / delete row | 11, 14 |
| Vue parity: list/calendar view toggle | 5, 12, 14 |
| Vue parity: empty state CTAs | 14 |
| Vue parity: currency badge per row | 11 |
| Responsive (mobile sliver / tablet table / desktop sidebar) | 14 |
| Localization keys | 15 |
| Analytics standard events | 15 |
| Tests: models / repo / cache / controllers / widgets / screen | 1–14 |
| Verification: analyze + test + build | 16 |

**Placeholder scan:** No "TBD" / "TODO" / "implement later" / "fill in details" / generic "appropriate error handling" / "similar to Task N" steps. Every code step shows full code.

**Type consistency:**
- `TransactionListState` is sealed; subclasses: `TransactionListInitial`, `TransactionListLoading`, `TransactionListReady`, `TransactionListError` — used consistently across Tasks 4, 5, 11, 14.
- `TransactionsQueryState` — Task 5 defines; Tasks 9, 10, 14 consume.
- `TransactionCalendarState` — Task 6 defines; Task 12 consumes.
- `TransactionQuery` — Task 1 defines; Tasks 2, 3, 4, 5, 6, 7, 8, 9, 10, 14 use it.
- `TransactionListOut` — Task 2 defines; Tasks 4, 7, 9, 11, 14 use it.
- `transactionListControllerProvider(String? initialAccountId)` — Task 4; Tasks 5, 14 consume.
- `transactionsQueryControllerProvider(String? initialAccountId)` — Task 5; Tasks 9, 10, 14 consume.
- `transactionCalendarControllerProvider(String? initialAccountId)` — Task 6; Tasks 12, 14 consume.

No inconsistencies found.
