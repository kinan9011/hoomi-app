---
phase: "83"
plan: "04"
subsystem: expenses/events
status: complete
tags: [flutter, riverpod, events, finance, modal-bottom-sheet]
dependency_graph:
  requires:
    - 83-01 (FinanceEventOut, FinanceEventCreate, FinanceEventUpdate models)
    - 83-02 (budget screens pattern)
    - 83-03 (debt detail screen w/ bottom sheet pattern)
  provides:
    - eventListControllerProvider (StateNotifierProvider, global)
    - eventFormControllerProvider (StateNotifierProvider.family<_, AsyncValue<void>, String?>)
    - ExpensesEventListScreen
    - ExpensesEventFormScreen
    - ExpensesEventDetailScreen + _TransactionPickerSheet
    - GoRoutes: expenses/events, events/create, events/:eventId, events/:eventId/edit
    - AppRoutes: eventList(), eventCreate(), eventDetail(id), eventEdit(id)
  affects:
    - lib/core/routing/app_router.dart (routes + AppRoutes class)
tech_stack:
  added: []
  patterns:
    - Multi-select picker sheet (ConsumerStatefulWidget + CheckboxListTile + Set<String> _selected)
    - In-place state replacement (_refreshEvent after link/unlink)
    - Sequential async link calls (for each txId in selected: await linkTransaction)
key_files:
  created:
    - lib/features/expenses/data/event_list_controller.dart
    - lib/features/expenses/data/event_form_controller.dart
    - lib/features/expenses/ui/expenses_event_list_screen.dart
    - lib/features/expenses/ui/expenses_event_form_screen.dart
    - lib/features/expenses/ui/expenses_event_detail_screen.dart
  modified:
    - lib/core/routing/app_router.dart
decisions:
  - "_TransactionPickerSheet loads transactions from all wallets (flat list) via walletListControllerProvider + transactionListControllerProvider(walletId) — simpler than a wallet-first tab UI"
  - "linkTransaction/unlinkTransaction rethrow on error so callers (detail screen) can show SnackBar with the correct error key"
  - "DraggableScrollableSheet used for picker to support variable content height (many transactions)"
metrics:
  duration: "5 minutes"
  completed: "2026-06-21"
  tasks_completed: 2
  tasks_total: 2
  files_created: 5
  files_modified: 1
requirements:
  - EXP-08
---

# Phase 83 Plan 04: Finance Events — Controllers + Screens + Routes Summary

Finance events feature (EXP-08) fully delivered: EventListController with linkTransaction/unlinkTransaction/refreshEvent, EventFormController with saveCreate/saveEdit, EventListScreen, EventFormScreen with date range validation, EventDetailScreen with totalSpend card and linked transactions, _TransactionPickerSheet ConsumerStatefulWidget with CheckboxListTile multi-select and alreadyLinked filtering.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | EventListController + EventFormController | 3872729 | event_list_controller.dart, event_form_controller.dart |
| 2 | 3 event screens + TransactionPickerSheet + routes | 7b95fb1 | expenses_event_list_screen.dart, expenses_event_form_screen.dart, expenses_event_detail_screen.dart, app_router.dart |

## Key Implementation Details

### EventListController (no family)
- `StateNotifierProvider<EventListController, EventListState>` — global scope
- `load()`, `delete()`, `linkTransaction(eventId, txId)`, `unlinkTransaction(eventId, txId)`
- `_refreshEvent(eventId)` — calls `fetchEvent(id)` and replaces matching entry in-place (updates `totalSpend`)
- linkTransaction/unlinkTransaction rethrow to let detail screen handle SnackBar

### EventFormController (String? family)
- `StateNotifierProvider.family<EventFormController, AsyncValue<void>, String?>`
- `saveCreate(FinanceEventCreate)` + `saveEdit(String id, FinanceEventUpdate)`

### EventDetailScreen
- `ConsumerStatefulWidget` with local `_linkedTransactions` and `_loadingLinked` state
- Loads linked transactions via `expensesRepositoryProvider.fetchEventTransactions(eventId)` in `initState`
- Summary card: totalSpend, optional date range, optional description
- Linked transaction list: `ListTile` per tx with trailing `IconButton(Icons.link_off)` → `_unlink()`
- FAB: `FloatingActionButton.extended` → `_openTransactionPicker()`

### _TransactionPickerSheet
- `ConsumerStatefulWidget` with `Set<String> _selected`
- Watches `walletListControllerProvider` + `transactionListControllerProvider(walletId)` for each wallet
- Flat list of all transactions excluding `alreadyLinked` (T-83-12 mitigation)
- `DraggableScrollableSheet` at 70% initial height
- Done button: `Navigator.pop(context, _selected.toList())`

### Route Structure Added
```
expenses/events                → EventListScreen
expenses/events/create         → EventFormScreen(eventId: null)
expenses/events/:eventId       → EventDetailScreen
expenses/events/:eventId/edit  → EventFormScreen(eventId: id)
```

## Deviations from Plan

None — plan executed exactly as written.

Pre-existing infos in app_router.dart (lines 209, 1119, 1123: curly_braces_in_flow_control_structures, unnecessary_underscores) are out-of-scope — not caused by Plan 04 changes and present before this plan ran.

## Threat Model Compliance

| Threat | Status |
|--------|--------|
| T-83-11: endDate before startDate | Mitigated — `_validate()` in EventFormScreen rejects `endDate < startDate` |
| T-83-12: already-linked txId in picker | Mitigated — `alreadyLinked` Set passed to `_TransactionPickerSheet`, filters picker list |
| T-83-13: picker shows all wallet transactions | Accepted — user owns all wallets shown |
| T-83-14: sequential link calls for large selection | Accepted — 1-10 items typical |

## Threat Flags

No new security-relevant surface introduced. All new routes are under the existing auth shell.

## Known Stubs

None. EventDetailScreen loads real data from `fetchEventTransactions(eventId)`. TransactionPickerSheet loads real wallet transactions from `transactionListControllerProvider`. totalSpend reflects live API data via `_refreshEvent`.

## Self-Check: PASSED

- All 5 files exist on disk ✓
- Commit 3872729: EventListController + EventFormController ✓
- Commit 7b95fb1: 3 screens + TransactionPickerSheet + routes ✓
- flutter analyze on 5 new Plan 04 files: No issues found ✓
- Verification spot-checks all passed ✓
