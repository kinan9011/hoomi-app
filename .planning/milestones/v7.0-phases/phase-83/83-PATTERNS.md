# Phase 83: Expenses Planning — Pattern Map

**Mapped:** 2026-06-21
**Files analyzed:** 22
**Analogs found:** 22 / 22

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/expenses/models/expenses_models.dart` | model | CRUD | `lib/features/expenses/models/expenses_models.dart` (existing Phase 82) | exact — extend in place, same @freezed + @JsonKey pattern |
| `lib/core/api/expenses_api_paths.dart` | config | request-response | `lib/core/api/expenses_api_paths.dart` (existing Phase 82) | exact — extend in place, same static const/method pattern |
| `lib/features/expenses/data/expenses_repository.dart` | service | CRUD | `lib/features/expenses/data/expenses_repository.dart` (existing Phase 82) | exact — extend in place, same _guard-wrapped method pattern |
| `lib/features/expenses/data/budget_list_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_list_controller.dart` | exact — same StateNotifierProvider (no family), same load/delete pattern |
| `lib/features/expenses/data/budget_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | exact — same StateNotifierProvider.family<C, AsyncValue<void>, String?> pattern |
| `lib/features/expenses/data/recurring_rule_list_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_list_controller.dart` | exact + extension: adds togglePause(id) that replaces list entry in state |
| `lib/features/expenses/data/recurring_rule_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | exact — same form pattern |
| `lib/features/expenses/data/debt_list_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_list_controller.dart` | exact + extension: adds settle(id) that replaces list entry in state |
| `lib/features/expenses/data/debt_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | exact — same form pattern |
| `lib/features/expenses/data/event_list_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_list_controller.dart` | exact + extension: adds linkTransaction/unlinkTransaction + _refreshEvent |
| `lib/features/expenses/data/event_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | exact — same form pattern |
| `lib/features/expenses/ui/expenses_budget_list_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` | exact — same ConsumerStatefulWidget, status switch, ListView + FAB pattern; adds inline LinearProgressIndicator per tile |
| `lib/features/expenses/ui/expenses_budget_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | exact — same _validate + _submit + _submitting form pattern; adds DropdownButtonFormField for period |
| `lib/features/expenses/ui/expenses_budget_detail_screen.dart` | component | request-response | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` | exact + extension: adds LinearProgressIndicator with HoomiColors.success/warning/danger thresholds |
| `lib/features/expenses/ui/expenses_recurring_rule_list_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` | exact + extension: adds per-tile pause/resume toggle IconButton in trailing |
| `lib/features/expenses/ui/expenses_recurring_rule_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | exact — same form pattern; adds schedule dropdown and type dropdown (income/expense only) |
| `lib/features/expenses/ui/expenses_recurring_rule_detail_screen.dart` | component | request-response | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` | exact + extension: adds prominent pause/resume ElevatedButton |
| `lib/features/expenses/ui/expenses_debt_list_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` | exact — same list pattern; adds direction chip and settled badge |
| `lib/features/expenses/ui/expenses_debt_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | exact — same form pattern; adds SegmentedButton for direction |
| `lib/features/expenses/ui/expenses_debt_detail_screen.dart` | component | request-response | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` | exact + novel: adds _SettleConfirmSheet (showModalBottomSheet) for irreversible settlement action |
| `lib/features/expenses/ui/expenses_event_list_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` | exact — same list pattern; shows totalSpend in subtitle |
| `lib/features/expenses/ui/expenses_event_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | exact — same form pattern; simple name/description/date fields |
| `lib/features/expenses/ui/expenses_event_detail_screen.dart` | component | request-response | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` | novel: ConsumerStatefulWidget (not ConsumerWidget) due to local _linkedTransactions state; embeds _TransactionPickerSheet (CheckboxListTile modal) |

---

## New Patterns Established in Phase 83

### In-Place State Replacement (togglePause / settle)

When an action modifies a single item in a list (e.g., pause, settle) and the API returns the updated item, replace the matching entry without a full reload:

```dart
// In controller after receiving updatedItem from repository:
state = state.copyWith(
  items: [
    for (final item in state.items)
      if (item.id == updatedItem.id) updatedItem else item,
  ],
);
```

Used in: `recurring_rule_list_controller.dart` (togglePause), `debt_list_controller.dart` (settle), `event_list_controller.dart` (_refreshEvent).

### Settlement / Confirmation Bottom Sheet Pattern

For irreversible single-action flows (no form fields needed), use `showModalBottomSheet<bool?>` returning true/false:

```dart
// In detail screen:
final confirmed = await showModalBottomSheet<bool>(
  context: context,
  builder: (_) => const _ActionConfirmSheet(),
);
if (confirmed == true && mounted) {
  await controller.performAction(id);
  // show SnackBar
}
```

The bottom sheet widget is a private class in the same file. Contains title + body text + Cancel TextButton + Confirm ElevatedButton. Used in: `expenses_debt_detail_screen.dart` (_SettleConfirmSheet).

### Multi-Select Picker Sheet Pattern

For selecting multiple items from a provider list and returning selected IDs:

```dart
final selected = await showModalBottomSheet<List<String>?>(
  context: context,
  isScrollControlled: true,
  builder: (_) => _PickerSheet(alreadySelected: existingIds),
);
if (selected != null && selected.isNotEmpty && mounted) {
  for (final id in selected) {
    await controller.link(parentId, id);
  }
  await _reload();
}
```

The picker sheet is a `ConsumerStatefulWidget` with a `Set<String> _selected` state, a `ListView.builder` of `CheckboxListTile` items, and a Done button that calls `Navigator.pop(context, _selected.toList())`. Used in: `expenses_event_detail_screen.dart` (_TransactionPickerSheet).

### Budget Progress Color Thresholds

```dart
Color _progressColor(double ratio) {
  if (ratio < 0.75) return HoomiColors.success;
  if (ratio < 1.0) return HoomiColors.warning;
  return HoomiColors.danger;
}
// Usage:
final ratio = budget.limit > 0 ? (budget.currentAmount / budget.limit).clamp(0.0, 1.0) : 0.0;
LinearProgressIndicator(
  value: ratio,
  color: _progressColor(ratio),
  minHeight: 12,
)
```

Used in: `expenses_budget_list_screen.dart` (compact per-tile), `expenses_budget_detail_screen.dart` (full-width).

---

## Provider Type Summary

| Entity | List Provider Type | Form Provider Type |
|--------|-------------------|--------------------|
| Budget | `StateNotifierProvider<BudgetListController, BudgetListState>` | `StateNotifierProvider.family<BudgetFormController, AsyncValue<void>, String?>` |
| RecurringRule | `StateNotifierProvider<RecurringRuleListController, RecurringRuleListState>` | `StateNotifierProvider.family<RecurringRuleFormController, AsyncValue<void>, String?>` |
| Debt | `StateNotifierProvider<DebtListController, DebtListState>` | `StateNotifierProvider.family<DebtFormController, AsyncValue<void>, String?>` |
| FinanceEvent | `StateNotifierProvider<EventListController, EventListState>` | `StateNotifierProvider.family<EventFormController, AsyncValue<void>, String?>` |

Note: All list providers are global (no family key) because budgets/rules/debts/events are user-global, not wallet-scoped.

---

## Route Structure

```
/expenses/
  budgets                         → BudgetListScreen
  budgets/create                  → BudgetFormScreen(budgetId: null)
  budgets/:budgetId               → BudgetDetailScreen
  budgets/:budgetId/edit          → BudgetFormScreen(budgetId: id)
  recurring-rules                 → RecurringRuleListScreen
  recurring-rules/create          → RecurringRuleFormScreen(ruleId: null)
  recurring-rules/:ruleId         → RecurringRuleDetailScreen
  recurring-rules/:ruleId/edit    → RecurringRuleFormScreen(ruleId: id)
  debts                           → DebtListScreen
  debts/create                    → DebtFormScreen(debtId: null)
  debts/:debtId                   → DebtDetailScreen
  debts/:debtId/edit              → DebtFormScreen(debtId: id)
  events                          → EventListScreen
  events/create                   → EventFormScreen(eventId: null)
  events/:eventId                 → EventDetailScreen
  events/:eventId/edit            → EventFormScreen(eventId: id)
```

---

## AppRoutes Helpers Added

```dart
// Budgets
static String budgetList()           => '/expenses/budgets';
static String budgetCreate()         => '/expenses/budgets/create';
static String budgetDetail(String id) => '/expenses/budgets/$id';
static String budgetEdit(String id)   => '/expenses/budgets/$id/edit';

// Recurring Rules
static String recurringRuleList()              => '/expenses/recurring-rules';
static String recurringRuleCreate()            => '/expenses/recurring-rules/create';
static String recurringRuleDetail(String id)   => '/expenses/recurring-rules/$id';
static String recurringRuleEdit(String id)     => '/expenses/recurring-rules/$id/edit';

// Debts
static String debtList()           => '/expenses/debts';
static String debtCreate()         => '/expenses/debts/create';
static String debtDetail(String id) => '/expenses/debts/$id';
static String debtEdit(String id)   => '/expenses/debts/$id/edit';

// Finance Events
static String eventList()           => '/expenses/events';
static String eventCreate()         => '/expenses/events/create';
static String eventDetail(String id) => '/expenses/events/$id';
static String eventEdit(String id)   => '/expenses/events/$id/edit';
```
