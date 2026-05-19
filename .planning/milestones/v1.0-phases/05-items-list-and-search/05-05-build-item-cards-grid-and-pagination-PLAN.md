---
phase: 5
plan: 05-05-build-item-cards-grid-and-pagination
type: execute
wave: 5
depends_on:
  - 05-04-build-items-list-shell-and-filters
files_modified:
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/items/ui/widgets/items_results_grid.dart
  - lib/features/items/ui/widgets/item_card.dart
  - lib/features/items/ui/widgets/items_pagination_footer.dart
  - lib/features/items/ui/widgets/items_inline_error.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/items/items_list_screen_test.dart
autonomous: true
requirements:
  - ITEM-03
  - ITEM-04
must_haves:
  truths:
    - "ITEM-04: Items screen shows grid/list item cards matching the design reference."
    - "D-01: Item results are adaptive cards: rich vertical on phones and denser grid on tablet/desktop."
    - "D-02: Cards prioritize thumbnail, name, location, quantity, tags, and value."
    - "D-03: Cards are not tappable for detail in Phase 5."
    - "D-10: Pagination is explicit Load More Items."
    - "D-13: Append errors show inline bottom retry while preserving cards."
  artifacts:
    - path: "lib/features/items/ui/widgets/items_results_grid.dart"
      provides: "Responsive results layout"
    - path: "lib/features/items/ui/widgets/item_card.dart"
      provides: "Display-only inventory card"
    - path: "lib/features/items/ui/widgets/items_pagination_footer.dart"
      provides: "Load more and append-error footer"
  key_links:
    - from: "lib/features/items/ui/items_list_screen.dart"
      to: "ItemsResultsGrid"
      via: "loaded state rendering"
      pattern: "ItemsResultsGrid"
    - from: "ItemsPaginationFooter"
      to: "ItemsController.loadMore"
      via: "button callback"
      pattern: "loadMore"
---

<objective>
Build the adaptive item result cards, responsive grid/list layout, context-aware empty/error states, and explicit load-more pagination footer.
</objective>

<requirements_addressed>
ITEM-03, ITEM-04
</requirements_addressed>

<threat_model>
<assets>
- visible item data
- item IDs
- pagination state
</assets>
<threats>
- T-05-11: LOW privacy risk if card semantics expose missing/null fields as confusing blanks.
- T-05-12: MEDIUM scope risk if card tap opens detail navigation before Phase 7.
- T-05-13: LOW availability risk if pagination errors hide already loaded results.
</threats>
<mitigations>
- Render localized fallbacks for missing fields.
- Do not attach detail navigation callbacks to `ItemCard`.
- Render append failures in `ItemsPaginationFooter` without clearing cards.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Build adaptive results grid and item card</title>
<files>lib/features/items/ui/items_list_screen.dart, lib/features/items/ui/widgets/items_results_grid.dart, lib/features/items/ui/widgets/item_card.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/theme/breakpoints.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx`
</read_first>
<behavior>
- Compact width renders one-column item cards.
- Medium/expanded widths render a responsive grid with at least 280px card width.
- Cards show thumbnail/placeholder, name, location fallback, quantity, tags, and value.
- Cards do not navigate or expose item detail tap behavior when not in selection mode.
- Empty inventory and empty query render distinct localized copy.
</behavior>
<action>
Create `ItemsResultsGrid` and `ItemCard`, then render them from `ItemsListScreen`.

`ItemsResultsGrid`:
- accepts `List<ItemSummary> items`, `Set<String> selectedItemIds`, `bool isSelectionMode`, `ValueChanged<String> onLongPressItem`, and `ValueChanged<String> onTapSelectedItem`;
- uses one column for compact;
- uses `SliverGridDelegateWithMaxCrossAxisExtent` or equivalent layout with `maxCrossAxisExtent` around 320 and minimum card readability around 280 on wider layouts;
- keeps gaps/padding on `HoomiSpacing` tokens.

`ItemCard`:
- uses `HoomiCard`;
- renders thumbnail if `thumbnailId` or `imageId` exists, otherwise neutral inventory icon placeholder;
- renders name, location or localized `No location`, quantity, up to two tag chips, and purchase/insurance value using locale-aware formatting;
- uses selected border/checkmark only for selection state;
- has no detail navigation callback, no item detail route, no edit, no delete, and no scanner action per D-03.
</action>
<verify>
<automated>flutter test test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/items_results_grid.dart` exits 0.
- `test -f lib/features/items/ui/widgets/item_card.dart` exits 0.
- `grep -q "HoomiCard" lib/features/items/ui/widgets/item_card.dart` exits 0.
- `grep -q "No location" lib/l10n/app_en.arb` exits 0.
- `! grep -q "goNamed" lib/features/items/ui/widgets/item_card.dart` exits 0.
- `! grep -q "context.go" lib/features/items/ui/widgets/item_card.dart` exits 0.
- `flutter test test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Add pagination footer and inline errors</title>
<files>lib/features/items/ui/items_list_screen.dart, lib/features/items/ui/widgets/items_pagination_footer.dart, lib/features/items/ui/widgets/items_inline_error.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart`
- `lib/core/widgets/error_view.dart`
- `lib/features/items/data/items_controller.dart`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
</read_first>
<behavior>
- Loaded state with `hasMore=true` shows `Load More Items`.
- Loading more shows `Loading more inventory items...`.
- Append failure shows `More inventory items could not load. The current results are still available.` and `Retry Loading More Items`.
- End of results shows `All matching inventory items are shown`.
- Existing cards remain visible during append error.
</behavior>
<action>
Create `ItemsPaginationFooter` and `ItemsInlineError`.

Wire footer to:
- `state.hasMore`
- `state.isLoadingMore`
- `state.appendError`
- `controller.loadMore`
- `controller.retryLoadMore`

Add localized strings for load more, loading more, append error, append retry, end of results, whole-screen error, whole-screen retry, inline query error, and query retry.

Per D-10 and D-13, do not add infinite scroll or numbered pages.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/items_pagination_footer.dart` exits 0.
- `test -f lib/features/items/ui/widgets/items_inline_error.dart` exits 0.
- `grep -q "Load More Items" lib/l10n/app_en.arb` exits 0.
- `grep -q "Retry Loading More Items" lib/l10n/app_en.arb` exits 0.
- `grep -q "appendError" lib/features/items/ui/items_list_screen.dart lib/features/items/ui/widgets/items_pagination_footer.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Item results render as adaptive cards.
- Cards remain display-only until Phase 7.
- Pagination is explicit and resilient to append failure.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-05-SUMMARY.md`.
</output>
