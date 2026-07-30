## Task 15: Add ARB keys + analytics

**Files:**
- Modify: `lib/l10n/app_en.arb` (add keys)
- Modify: `lib/l10n/app_ar.arb` (add Arabic translations)
- Modify: `lib/l10n/app_de.arb` (add German translations for new keys)
- Modify: `lib/features/expenses/ui/expenses_transactions_all_screen.dart` (call `AnalyticsService` events)

**Keys to add** (in alphabetical order, before the closing `}` of each ARB):

```
"expensesTransactionsAllEmptyHeading": "No transactions match",
"expensesTransactionsAllExport": "Export",
"expensesTransactionsAllListView": "List",
"expensesTransactionsAllCalendarView": "Calendar",
"expensesTransactionsAllSearch": "Search transactions",
"expensesTransactionsAllFiltersTitle": "Filters",
"expensesTransactionsAllApply": "Apply",
"expensesTransactionsAllReset": "Reset filters",
"expensesTransactionsAllPageSize": "{count} / page",
"expensesTransactionsAllShowing": "Showing {start}-{end} of {total}",
"expensesTransactionsAllSelected": "{count} selected",
"expensesTransactionsAllClear": "Clear",
"expensesTransactionsAllDeleteSelected": "Delete ({count})",
"expensesTransactionsAllFilteredNet": "Filtered net",
"expensesTransactionsAllSelectedCount": "Selected",
"expensesTransactionsAllViewMode": "View mode",
"expensesTransactionsAllTagMatchAny": "Match any tag",
"expensesTransactionsAllTagMatchAll": "Match all tags",
"expensesTransactionsAllTagExcludeAny": "Exclude matching tags",
"expensesTransactionsAllTagExcludeAll": "Exclude all selected tags",
"expensesTransactionsAllDateRangeError": "End date must be after start date. Date filter is not applied until fixed.",
"expensesTransactionsAllSortDate": "Date",
"expensesTransactionsAllSortAmount": "Amount",
"expensesTransactionsAllSortType": "Type",
"expensesTransactionsAllSortAsc": "Ascending",
"expensesTransactionsAllSortDesc": "Descending",
"expensesTransactionsAllDeleteTitle": "Delete transactions",
"expensesTransactionsAllDeleteBody": "Are you sure you want to delete the selected transactions?",
"expensesTransactionsAllDeleteError": "Could not delete. Try again.",
```

Arabic translations (mirror English):
"expensesTransactionsAllEmptyHeading": "لا توجد معاملات مطابقة",
"expensesTransactionsAllListView": "قائمة",
"expensesTransactionsAllCalendarView": "تقويم",
"expensesTransactionsAllApply": "تطبيق",
"expensesTransactionsAllReset": "إعادة تعيين المرشحات",
"expensesTransactionsAllExport": "تصدير",
"expensesTransactionsAllFilteredNet": "الصافي المفلتر",
... (mirror all keys).

German translations (only where currently missing):
"expensesTransactionsAllListView": "Liste",
"expensesTransactionsAllCalendarView": "Kalender",
"expensesTransactionsAllApply": "Anwenden",
"expensesTransactionsAllReset": "Filter zurücksetzen",
"expensesTransactionsAllExport": "Exportieren",
"expensesTransactionsAllFilteredNet": "Gefilterter Saldo",
... (mirror all keys).

- [ ] **Step 1: Update each ARB file**

Use `Edit` (or `Write` if necessary). Place new keys alphabetically to match the existing convention. Don't reorder existing keys.

- [ ] **Step 2: Run `flutter gen-l10n` (or equivalent)**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter gen-l10n`
Expected: Generated Dart files update with new keys.

- [ ] **Step 3: Wire ARB keys in the screen**

In `expenses_transactions_all_screen.dart`, replace hard-coded English strings with `l10n.expensesTransactionsAll*` accessors.

- [ ] **Step 4: Add analytics events**

```dart
import '../../../core/analytics/analytics_service.dart'; // path may differ

// On filter change:
ref.read(analyticsProvider).log('expenses_transactions_filter_changed',
    {'key': key, 'hasValue': value != null});
// On view mode toggle:
ref.read(analyticsProvider).log('expenses_transactions_view_mode', {'mode': view.name});
// On bulk delete:
ref.read(analyticsProvider).log('expenses_transactions_bulk_delete', {'count': ids.length});
// On export:
ref.read(analyticsProvider).log('expenses_transactions_export', {});
```

Find the analytics provider used elsewhere (search `analyticsProvider` in `lib/`) and use the matching API.

- [ ] **Step 5: Run analyzer + tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart analyze lib/features/expenses`
Expected: 0 errors.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses`
Expected: All PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/l10n/app_en.arb lib/l10n/app_ar.arb lib/l10n/app_de.arb lib/l10n/*.dart lib/features/expenses/ui/expenses_transactions_all_screen.dart
git commit -m "feat(expenses): ARB keys + analytics for transactions page"
```

---

