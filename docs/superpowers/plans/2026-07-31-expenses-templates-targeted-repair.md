# Expenses Templates Targeted Repair Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Repair the existing expenses templates page so its controller, widgets, repository integration, routing behavior, and tests work coherently inside `lib/features/expenses`.

**Architecture:** Retain `TemplatesPageController` as the page state source and `TemplateFormSheet` as the create/edit surface. Fix integration boundaries rather than adding another detail page: cards edit expenses templates directly, the cached repository delegates tag writes, and transfer filters explicitly carry their primary account.

**Tech Stack:** Flutter, Dart, Riverpod StateNotifier, Dio, GoRouter, mocktail, Flutter widget tests.

## Global Constraints

- Preserve all existing modified and untracked work.
- Do not commit unless the user explicitly requests it.
- Do not add dependencies or new abstractions.
- Do not build or register a new expenses-template detail route.
- Do not refactor the legacy templates controller used by the transaction form.
- Use test-driven fixes and run targeted tests, formatting, and static analysis.

---

## File Structure

| File | Responsibility |
|---|---|
| `lib/features/expenses/data/expenses_templates_page_controller.dart` | Template page state, filters, mutations, and payload mapping |
| `lib/features/expenses/data/cached_expenses_repository.dart` | Delegation from cached repository to the expenses repository |
| `lib/features/expenses/ui/expenses_templates_screen.dart` | Page controls, including primary-account transfer filters |
| `lib/features/expenses/ui/widgets/expenses_template_card.dart` | Card rendering and edit/delete interactions |
| `lib/features/expenses/ui/widgets/expenses_template_form_sheet.dart` | Create/edit form and scheduled-state preservation |
| `test/features/expenses/templates_page_controller_test.dart` | Controller and payload regressions |
| `test/features/expenses/cached_expenses_repository_test.dart` | Cached tag-delegation regression |
| `test/features/expenses/expenses_templates_screen_test.dart` | Page provider and filter interactions |
| `test/features/expenses/template_form_sheet_test.dart` | Create/edit form behavior |
| `test/features/expenses/template_tools_dialogs_test.dart` | Expenses tools-dialog imports and behavior |

### Task 1: Establish a Compiling Test Baseline

**Files:**
- Modify: `test/features/expenses/templates_page_controller_test.dart:1-6`
- Modify: `test/features/expenses/template_form_sheet_test.dart` imports
- Modify: `test/features/expenses/template_tools_dialogs_test.dart` imports
- Modify: `test/features/expenses/expenses_templates_screen_test.dart` provider override

**Interfaces:**
- Consumes: `templatesPageControllerProvider`, `TemplatesPageController`, `TemplateFormSheet`, and tools dialogs from `features/expenses`.
- Produces: A runnable targeted test baseline that exercises the implementation under repair.

- [ ] **Step 1: Replace stale module imports**

Use these package imports wherever the tests currently reference `features/templates`:

```dart
import 'package:hoomi_app/features/expenses/data/expenses_templates_page_controller.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_template_form_sheet.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_template_tools_dialogs.dart';
```

Remove imports for non-existent `features/templates/data/templates_page_controller.dart` and mismatched item-template widgets.

- [ ] **Step 2: Override the page provider in the screen test**

Replace the legacy `templatesListControllerProvider` override with a `templatesPageControllerProvider` override backed by a test `TemplatesPageController` and mock repository. Stub all six load calls:

```dart
when(() => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => templates);
when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => const <AccountOut>[]);
when(() => repo.fetchCategories(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => const <CategoryOut>[]);
when(() => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => const <TagGroupOut>[]);
when(() => repo.fetchTags(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => const <TagOut>[]);
when(() => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')))
    .thenAnswer((_) async => const <ImportRuleOut>[]);
```

- [ ] **Step 3: Run the focused tests to capture real failures**

Run:

```bash
flutter test test/features/expenses/templates_page_controller_test.dart test/features/expenses/template_form_sheet_test.dart test/features/expenses/template_tools_dialogs_test.dart test/features/expenses/expenses_templates_screen_test.dart
```

Expected: tests compile against `features/expenses`; behavior regressions may fail, but there are no missing-import errors or real HTTP requests.

### Task 2: Repair Controller Filter and Schedule Semantics

**Files:**
- Modify: `test/features/expenses/templates_page_controller_test.dart:457-471`
- Modify: `lib/features/expenses/data/expenses_templates_page_controller.dart:644-671`

**Interfaces:**
- Consumes: `TemplatesPageController.setFilter`, `setTab`, and `clearFilters`.
- Produces: `clearFilters()` preserving `TemplatesPageState.tab`; transfer filters retaining an explicitly supplied `primaryAccountId`.

- [ ] **Step 1: Write failing controller regressions**

Replace the old clear-filter expectation and add account persistence:

```dart
test('clearFilters preserves the selected tab', () {
  final controller = make();
  controller.setTab(TemplatesPageTab.scheduled);
  controller.setQuery('Coffee');
  controller.setFilter(TemplatesFilter.expense);
  controller.setSort(TemplatesSort.amount, dir: TemplatesSortDir.desc);

  controller.clearFilters();

  expect(controller.state.query, isEmpty);
  expect(controller.state.filter, TemplatesFilter.none);
  expect(controller.state.sort, TemplatesSort.name);
  expect(controller.state.sortDir, TemplatesSortDir.asc);
  expect(controller.state.tab, TemplatesPageTab.scheduled);
});

test('transfer filter stores and clears its primary account', () {
  final controller = make();

  controller.setFilter(
    TemplatesFilter.transferOut,
    primaryAccountId: 'account-1',
  );
  expect(controller.state.primaryAccountId, 'account-1');

  controller.setFilter(TemplatesFilter.none);
  expect(controller.state.primaryAccountId, isNull);
});
```

- [ ] **Step 2: Verify the tab test fails**

Run:

```bash
flutter test test/features/expenses/templates_page_controller_test.dart --plain-name 'clearFilters preserves the selected tab'
```

Expected: FAIL because `clearFilters()` currently resets the tab to normal.

- [ ] **Step 3: Make the minimal controller change**

Remove the tab assignment from `clearFilters`:

```dart
void clearFilters() {
  state = state.copyWith(
    query: '',
    filter: TemplatesFilter.none,
    sort: TemplatesSort.name,
    sortDir: TemplatesSortDir.asc,
    clearPrimaryAccountId: true,
  );
}
```

Keep `setFilter` accepting `primaryAccountId`; the UI task supplies it for transfer filters.

- [ ] **Step 4: Run controller tests**

Run:

```bash
flutter test test/features/expenses/templates_page_controller_test.dart
```

Expected: PASS.

### Task 3: Repair Cached Template-Tag Delegation

**Files:**
- Modify: `test/features/expenses/cached_expenses_repository_test.dart`
- Modify: `lib/features/expenses/data/cached_expenses_repository.dart:1011-1014`

**Interfaces:**
- Consumes: `ExpensesRepository.setTemplateTags(String, AssignTagsRequest, {CancelToken?})`.
- Produces: A cached repository method with the same behavior and cancellation token propagation.

- [ ] **Step 1: Add a failing delegation test**

Add a mock-inner verification following the existing cached repository test setup:

```dart
test('setTemplateTags delegates to inner repository', () async {
  const request = AssignTagsRequest(tagIds: ['tag-1']);
  when(
    () => inner.setTemplateTags(
      'template-1',
      request,
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async {});

  await repository.setTemplateTags(
    'template-1',
    request,
    cancelToken: cancelToken,
  );

  verify(
    () => inner.setTemplateTags(
      'template-1',
      request,
      cancelToken: cancelToken,
    ),
  ).called(1);
});
```

Use the actual fixture variable names already present in the test file.

- [ ] **Step 2: Verify the test fails**

Run:

```bash
flutter test test/features/expenses/cached_expenses_repository_test.dart --plain-name 'setTemplateTags delegates to inner repository'
```

Expected: FAIL with `UnimplementedError`.

- [ ] **Step 3: Delegate instead of throwing**

```dart
@override
Future<void> setTemplateTags(
  String id,
  AssignTagsRequest request, {
  CancelToken? cancelToken,
}) => _inner.setTemplateTags(id, request, cancelToken: cancelToken);
```

- [ ] **Step 4: Run cached repository tests**

Run:

```bash
flutter test test/features/expenses/cached_expenses_repository_test.dart
```

Expected: PASS.

### Task 4: Keep Card Interaction Inside Expenses

**Files:**
- Modify: `test/features/expenses/expenses_templates_screen_test.dart`
- Modify: `lib/features/expenses/ui/widgets/expenses_template_card.dart:1-13,115-120`

**Interfaces:**
- Consumes: `TemplateFormSheet.show(context, template: template)`.
- Produces: Card activation opening the expenses edit sheet; no item-template route dependency.

- [ ] **Step 1: Add a failing card interaction test**

Pump a loaded `ExpensesTemplatesScreen`, tap the template name/card, and assert:

```dart
await tester.tap(find.text('Rent'));
await tester.pumpAndSettle();

expect(find.byKey(const Key('templateForm.name')), findsOneWidget);
expect(find.text('Rent'), findsWidgets);
```

The test must not configure `/templates/:id`; it should prove the interaction remains within the expenses form.

- [ ] **Step 2: Verify the test fails**

Run:

```bash
flutter test test/features/expenses/expenses_templates_screen_test.dart --plain-name 'tapping a template opens the expenses edit sheet'
```

Expected: FAIL because the card currently pushes `Routes.templateDetail_` from the unrelated item-template feature.

- [ ] **Step 3: Remove the unrelated routing dependency**

Delete:

```dart
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
```

Change card activation to:

```dart
onTap: () => _showEditSheet(context, ref),
```

Remove the unused `_TemplateAction` enum unless the rest of the file uses it after inspection.

- [ ] **Step 4: Run the screen test**

Run:

```bash
flutter test test/features/expenses/expenses_templates_screen_test.dart
```

Expected: PASS without item-template navigation.

### Task 5: Make Transfer Filters Usable

**Files:**
- Modify: `test/features/expenses/expenses_templates_screen_test.dart`
- Modify: `lib/features/expenses/ui/expenses_templates_screen.dart:400-467`

**Interfaces:**
- Consumes: `TemplatesPageState.accounts` and `TemplatesPageController.setFilter(filter, primaryAccountId: id)`.
- Produces: A filter sheet that requires an account for transfer-in/out and applies that account to the controller.

- [ ] **Step 1: Add failing widget coverage**

Seed two accounts in page state. Open the filter sheet, select transfer out, select the first account, apply, then assert:

```dart
final state = container.read(templatesPageControllerProvider);
expect(state.filter, TemplatesFilter.transferOut);
expect(state.primaryAccountId, 'account-1');
```

Add the equivalent assertion for transfer in if the sheet uses the same account control.

- [ ] **Step 2: Verify the test fails**

Run:

```bash
flutter test test/features/expenses/expenses_templates_screen_test.dart --plain-name 'transfer filter applies the selected primary account'
```

Expected: FAIL because the current sheet calls `setFilter(value)` without an account.

- [ ] **Step 3: Add one conditional account selector**

Inside the existing filter sheet state, retain a nullable selected account initialized from `state.primaryAccountId`. Show the selector only for transfer filters:

```dart
if (selectedFilter == TemplatesFilter.transferOut ||
    selectedFilter == TemplatesFilter.transferIn)
  DropdownButtonFormField<String>(
    value: selectedAccountId,
    items: state.accounts
        .map(
          (account) => DropdownMenuItem(
            value: account.id,
            child: Text(account.name),
          ),
        )
        .toList(),
    onChanged: (value) => setState(() => selectedAccountId = value),
  ),
```

Apply with:

```dart
notifier.setFilter(
  selectedFilter,
  primaryAccountId: selectedAccountId,
);
```

Disable the apply action for transfer filters while `selectedAccountId == null`; reuse existing localized account/filter labels rather than adding copy.

- [ ] **Step 4: Run screen tests**

Run:

```bash
flutter test test/features/expenses/expenses_templates_screen_test.dart
```

Expected: PASS.

### Task 6: Preserve Form Scheduling and Repair Form Tests

**Files:**
- Modify: `test/features/expenses/template_form_sheet_test.dart`
- Modify: `lib/features/expenses/ui/widgets/expenses_template_form_sheet.dart:30-126`

**Interfaces:**
- Consumes: `TemplateOut.templateType` and all recurrence fields.
- Produces: Edit forms whose scheduled toggle and payload match the stored template; normal-create defaults that do not imply a visible monthly schedule.

- [ ] **Step 1: Add scheduled-edit and normal-create regressions**

For a template with `templateType: 'scheduled'`, `scheduleType: ScheduleType.weekly`, and recurrence fields, assert the scheduled switch is on and the frequency controls are visible:

```dart
expect(
  tester.widget<SwitchListTile>(
    find.byKey(const Key('templateForm.isScheduled')),
  ).value,
  isTrue,
);
expect(find.byKey(const Key('templateForm.frequency')), findsOneWidget);
```

For a fresh normal form, assert the scheduled switch is off and schedule controls are absent.

- [ ] **Step 2: Run form tests and inspect failures**

Run:

```bash
flutter test test/features/expenses/template_form_sheet_test.dart
```

Expected: imports compile; scheduled edit and normal-create behavior pass or reveal a concrete mapping failure.

- [ ] **Step 3: Keep one scheduling source of truth**

Retain edit derivation from `templateType`:

```dart
_isScheduled = widget.template == null
    ? widget.isScheduled
    : widget.template!.templateType != 'normal';
```

Change the empty form schedule default to the neutral backend mapping already used for normal templates:

```dart
scheduleType: ScheduleType.daily,
scheduleInterval: 0,
scheduleNextTime: '0',
```

When the scheduled switch is turned on and the interval is zero, initialize only the minimum valid visible schedule state:

```dart
setState(() {
  _isScheduled = value;
  if (value && _form.scheduleInterval == 0) {
    _form = _form.copyWith(
      scheduleInterval: 1,
      scheduleType: ScheduleType.monthly,
    );
  }
});
```

Do not reset recurrence fields when toggling off; payload flattening already prevents normal templates from sending active schedule semantics.

- [ ] **Step 4: Run form tests**

Run:

```bash
flutter test test/features/expenses/template_form_sheet_test.dart
```

Expected: PASS.

### Task 7: Validate Tools Tests and Remove Locale-Dependent Preset Lookup

**Files:**
- Modify: `test/features/expenses/template_tools_dialogs_test.dart`
- Modify: `lib/features/expenses/ui/widgets/expenses_template_tools_dialogs.dart:578-675`

**Interfaces:**
- Consumes: Explicit `TagGroupOut.id` selected by the user and `TemplatesPageController.createPreset`.
- Produces: Preset creation independent of translated display text.

- [ ] **Step 1: Add a regression for non-English group names**

Create a state with a group whose ID is stable but whose name does not equal the translated preset label. Select that group and apply a preset. Verify `createPreset` receives the selected group ID rather than attempting a localized-name lookup.

- [ ] **Step 2: Run the focused tools test**

Run:

```bash
flutter test test/features/expenses/template_tools_dialogs_test.dart
```

Expected: the new test fails if preset application still resolves a group by localized display name.

- [ ] **Step 3: Use the existing selected group ID directly**

Remove `_findGroup(localizedName)` matching. Pass the group selected in the existing dialog/dropdown directly:

```dart
await ref
    .read(templatesPageControllerProvider.notifier)
    .createPreset(groupId: selectedGroupId, names: preset.names);
```

If the UI currently has no group selector, add a single `DropdownButtonFormField<String>` populated from `state.tagGroups`; do not infer backend identity from localized names.

- [ ] **Step 4: Run tools tests**

Run:

```bash
flutter test test/features/expenses/template_tools_dialogs_test.dart
```

Expected: PASS.

### Task 8: Final Verification and Focused Review

**Files:**
- Format only changed Dart files.
- No commits.

**Interfaces:**
- Consumes: All repaired expenses-template files and tests.
- Produces: Evidence that the targeted module compiles, passes tests, and introduces no analyzer errors.

- [ ] **Step 1: Format changed Dart files**

Run `dart format` with the exact changed files from Tasks 1-7, not the entire dirty repository.

- [ ] **Step 2: Run targeted tests**

```bash
flutter test \
  test/features/expenses/templates_page_controller_test.dart \
  test/features/expenses/cached_expenses_repository_test.dart \
  test/features/expenses/expenses_templates_screen_test.dart \
  test/features/expenses/template_form_sheet_test.dart \
  test/features/expenses/template_tools_dialogs_test.dart \
  test/features/expenses/templates_contract_test.dart \
  test/features/expenses/templates_list_controller_test.dart
```

Expected: PASS.

- [ ] **Step 3: Run static analysis**

```bash
flutter analyze
```

Expected: no errors introduced by the expenses templates repair. If unrelated pre-existing warnings remain, record their exact paths and do not alter them.

- [ ] **Step 4: Review the final diff**

Run:

```bash
git diff -- lib/features/expenses test/features/expenses docs/superpowers/specs/2026-07-31-expenses-templates-targeted-repair-design.md docs/superpowers/plans/2026-07-31-expenses-templates-targeted-repair.md
```

Confirm the diff preserves unrelated work, contains no generated secrets, and stays within the approved targeted scope.

- [ ] **Step 5: Request focused code review**

Dispatch a reviewer for the final uncommitted diff with these requirements: expenses-only templates flow, no new detail route, cached tag delegation, primary-account transfer filters, scheduled edit preservation, and corrected tests. Fix Critical and Important findings, then rerun Steps 1-3.

## Self-Review

- Spec coverage: controller behavior is Task 2; repository delegation is Task 3; card interaction is Task 4; transfer filters are Task 5; scheduling is Task 6; tools are Task 7; all tests and analysis are Task 8.
- Placeholder scan: no TBD/TODO steps or unspecified implementation behavior remain.
- Type consistency: all tasks use `templatesPageControllerProvider`, `TemplatesPageController`, `TemplateFormSheet`, `AssignTagsRequest`, and `setTemplateTags` from `features/expenses`.
- Scope check: no detail-page implementation, broad refactor, dependency addition, or commit is included.
