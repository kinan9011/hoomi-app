---
phase: 7
plan: 07-06-wire-routing-entrypoints-and-refresh
type: execute
wave: 5
depends_on:
  - 07-03-build-item-detail-screen
  - 07-04-build-create-edit-item-form
  - 07-05-add-photo-and-attachment-flows
files_modified:
  - lib/core/routing/app_router.dart
  - lib/features/items/ui/widgets/item_card.dart
  - lib/features/items/ui/widgets/items_results_grid.dart
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/dashboard/ui/widgets/recent_items_section.dart
  - lib/features/dashboard/ui/dashboard_screen.dart
  - test/core/routing/app_router_test.dart
  - test/features/items/items_list_screen_test.dart
  - test/features/dashboard/dashboard_screen_test.dart
autonomous: true
requirements:
  - INTG-01
  - INTG-02
  - INTG-03
  - CRUD-02
  - CRUD-03
  - CRUD-04
must_haves:
  truths:
    - "INTG-01: Dashboard recent items link to item detail after Phase 7."
    - "INTG-02: Item filters and create/edit forms consume locations and tags after Phase 6."
    - "INTG-03: Location screens display item counts from items data and must be refreshable after item mutations."
    - "D-15: Delete returns to the items list and refreshes previous list/dashboard surfaces."
    - "D-16: Use one canonical shared `/items/:id` detail route for item cards and dashboard recent items."
    - "D-17: After create or edit succeeds, open the saved item detail."
  artifacts:
    - path: "lib/core/routing/app_router.dart"
      provides: "Canonical item detail, create, and edit routes"
---

<objective>
Wire canonical item detail/create/edit routes into the authenticated shell, make item cards and dashboard recent rows navigate to `/items/:id`, preserve long-press selection behavior, and refresh list/dashboard/taxonomy surfaces after create/edit/delete/media mutations.
</objective>

<requirements_addressed>
INTG-01, INTG-02, INTG-03, CRUD-02, CRUD-03, CRUD-04
</requirements_addressed>

<threat_model>
<assets>
- authenticated item routes
- item IDs in navigation
- list/dashboard/taxonomy freshness
- selection-mode behavior
</assets>
<threats>
- T-07-16: HIGH access-control risk if dynamic item routes bypass auth redirect checks.
- T-07-17: MEDIUM behavior regression risk if normal tap navigation breaks long-press selection mode.
- T-07-18: MEDIUM stale-data risk if dashboard recent items, item list, or taxonomy counts are not refreshed after mutations.
</threats>
<mitigations>
- Router tests cover authenticated and unauthenticated `/items/:id`, `/items/new`, and `/items/:id/edit`.
- Widget tests assert long-press enters selection and normal tap navigates only when not in selection mode.
- Mutation handlers call refresh hooks for `ItemsController`, dashboard controller, and taxonomy controller where available.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add canonical item routes inside authenticated shell</title>
<files>lib/core/routing/app_router.dart, test/core/routing/app_router_test.dart</files>
<read_first>
- `lib/core/routing/app_router.dart`
- `test/core/routing/app_router_test.dart`
- `lib/features/items/ui/item_detail_screen.dart`
- `lib/features/items/ui/item_form_screen.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-SUMMARY.md`
</read_first>
<action>
Add route constants or helpers for:
- `/items/:id`
- `/items/new`
- `/items/:id/edit`

Register routes inside the authenticated shell branch that contains `/items`, so detail and form routes keep the Phase 3 shell. Update protection logic so dynamic item paths are considered protected. Unauthenticated access to `/items/abc`, `/items/new`, and `/items/abc/edit` must redirect to login with a `from` query.
</action>
<verify>
<automated>flutter test test/core/routing/app_router_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "ItemDetailScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "ItemFormScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "items/:id" lib/core/routing/app_router.dart` exits 0.
- `grep -q "items/new" lib/core/routing/app_router.dart` exits 0.
- `grep -q "items/.*/edit" test/core/routing/app_router_test.dart` exits 0.
- `flutter test test/core/routing/app_router_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Make item cards and dashboard recent items navigate to detail</title>
<files>lib/features/items/ui/widgets/item_card.dart, lib/features/items/ui/widgets/items_results_grid.dart, lib/features/items/ui/items_list_screen.dart, lib/features/dashboard/ui/widgets/recent_items_section.dart, test/features/items/items_list_screen_test.dart, test/features/dashboard/dashboard_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/item_card.dart`
- `lib/features/items/ui/widgets/items_results_grid.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- `.planning/phases/04-dashboard/04-CONTEXT.md`
</read_first>
<action>
Add normal tap navigation from `ItemCard` to canonical `/items/:id` only when `isSelectionMode == false`. Preserve long-press selection entry and selected-item tap toggling exactly.

Add navigation callbacks to dashboard recent item rows so each row opens the same `/items/:id` route. The dashboard recent section must remain display-safe during partial failures and must not require full item detail data to render the row.
</action>
<verify>
<automated>flutter test test/features/items/items_list_screen_test.dart test/features/dashboard/dashboard_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "context.go" lib/features/items/ui/items_list_screen.dart lib/features/items/ui/widgets/items_results_grid.dart lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `grep -q "isSelectionMode" lib/features/items/ui/widgets/items_results_grid.dart lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "long" test/features/items/items_list_screen_test.dart` exits 0.
- `grep -q "/items/" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `flutter test test/features/items/items_list_screen_test.dart test/features/dashboard/dashboard_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Refresh list, dashboard, and taxonomy surfaces after mutations</title>
<files>lib/features/items/ui/item_detail_screen.dart, lib/features/items/ui/item_form_screen.dart, lib/features/dashboard/ui/dashboard_screen.dart, test/features/items/item_detail_screen_test.dart, test/features/items/item_form_screen_test.dart, test/features/items/items_controller_test.dart</files>
<read_first>
- `lib/features/items/data/item_detail_controller.dart`
- `lib/features/items/data/item_form_controller.dart`
- `lib/features/items/data/items_controller.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
</read_first>
<action>
After create, edit, delete, photo upload/delete, and attachment upload/delete/update success, refresh or invalidate relevant surfaces:
- call `ItemsController.refreshAfterItemMutation()` for item list data;
- refresh dashboard data so recent items update after create/edit/delete;
- refresh taxonomy data when location-related counts may change after create/edit/delete.

Delete success must navigate back to `/items`. Create/edit success must navigate to `/items/:id`. Failed delete keeps the user on detail with retryable localized error.
</action>
<verify>
<automated>flutter test test/features/items/item_detail_screen_test.dart test/features/items/item_form_screen_test.dart test/features/items/items_controller_test.dart test/features/dashboard/dashboard_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "refreshAfterItemMutation" lib/features/items/ui/item_detail_screen.dart lib/features/items/ui/item_form_screen.dart lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "DashboardController" lib/features/items/ui/item_detail_screen.dart lib/features/items/ui/item_form_screen.dart` exits 0.
- `grep -q "taxonomyControllerProvider" lib/features/items/ui/item_detail_screen.dart lib/features/items/ui/item_form_screen.dart` exits 0.
- `grep -q "context.go(AppRoutes.items" lib/features/items/ui/item_detail_screen.dart` exits 0.
- `flutter test test/features/items/item_detail_screen_test.dart test/features/items/item_form_screen_test.dart test/features/items/items_controller_test.dart test/features/dashboard/dashboard_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/core/routing/app_router_test.dart test/features/items/items_list_screen_test.dart test/features/dashboard/dashboard_screen_test.dart test/features/items/item_detail_screen_test.dart test/features/items/item_form_screen_test.dart`
</verification>

<success_criteria>
- `/items/:id` is the canonical shared detail route.
- `/items/new` and `/items/:id/edit` are authenticated and shell-wrapped.
- Item cards and dashboard recent rows navigate without breaking selection mode.
- Mutations refresh list, dashboard, and taxonomy surfaces.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-06-SUMMARY.md`.
</output>
