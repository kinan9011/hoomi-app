---
phase: 5
plan: 05-07-wire-localization-and-verify
type: execute
wave: 7
depends_on:
  - 05-06-add-bulk-selection-and-actions
files_modified:
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/items/models/item_models.freezed.dart
  - lib/features/items/models/item_models.g.dart
  - test/features/items/items_list_screen_test.dart
autonomous: true
requirements:
  - ITEM-01
  - ITEM-02
  - ITEM-03
  - ITEM-04
  - ITEM-05
must_haves:
  truths:
    - "ITEM-01 through ITEM-05 have focused automated tests."
    - "All Phase 5 visible copy is localized in English and Arabic."
    - "Generated localization and model files are current."
    - "Flutter analysis passes."
  artifacts:
    - path: "lib/l10n/app_localizations.dart"
      provides: "Generated localization API"
    - path: "test/features/items/items_list_screen_test.dart"
      provides: "End-to-end widget coverage for Phase 5 UI states"
  key_links:
    - from: "lib/l10n/app_en.arb"
      to: "lib/l10n/app_localizations_en.dart"
      via: "flutter gen-l10n"
      pattern: "itemsInventoryTitle"
---

<objective>
Finish Phase 5 by completing localization generation, generated model code, focused items tests, Flutter analysis, and full test verification.
</objective>

<requirements_addressed>
ITEM-01, ITEM-02, ITEM-03, ITEM-04, ITEM-05
</requirements_addressed>

<threat_model>
<assets>
- generated localization code
- generated model code
- Phase 5 regression test suite
</assets>
<threats>
- T-05-17: LOW integrity risk if ARB keys are added but generated localization files are stale.
- T-05-18: LOW regression risk if Phase 5 tests pass in isolation but break app-wide tests.
</threats>
<mitigations>
- Run `flutter gen-l10n` and build runner before analysis.
- Run focused `test/features/items` and full `flutter test`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Regenerate localization and model code</title>
<files>lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart, lib/features/items/models/item_models.freezed.dart, lib/features/items/models/item_models.g.dart</files>
<read_first>
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
</read_first>
<action>
Run:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```

Verify generated localization files expose Phase 5 keys including `itemsInventoryTitle`, `itemsSearchHint`, `itemsLoadMore`, `itemsSelectedCount`, and `itemsBulkApply`.
</action>
<verify>
<automated>flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs</automated>
</verify>
<acceptance_criteria>
- `grep -q "itemsInventoryTitle" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "itemsSearchHint" lib/l10n/app_localizations_en.dart` exits 0.
- `grep -q "itemsBulkApply" lib/l10n/app_localizations_ar.dart` exits 0.
- `test -f lib/features/items/models/item_models.freezed.dart` exits 0.
- `test -f lib/features/items/models/item_models.g.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Run focused and full verification</title>
<files>test/features/items/item_models_test.dart, test/features/items/items_repository_test.dart, test/features/items/items_controller_test.dart, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `.planning/phases/05-items-list-and-search/05-VALIDATION.md`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
- `test/features/items/item_models_test.dart`
- `test/features/items/items_repository_test.dart`
- `test/features/items/items_controller_test.dart`
- `test/features/items/items_list_screen_test.dart`
</read_first>
<action>
Run the Phase 5 verification suite:

```bash
flutter analyze --no-fatal-infos
flutter test test/features/items
flutter test
```

If Linux desktop smoke testing is available, also run:

```bash
flutter run -d linux
```

Record any unavailable smoke test as a verification note in the plan summary rather than silently omitting it.
</action>
<verify>
<automated>flutter analyze --no-fatal-infos && flutter test test/features/items && flutter test</automated>
</verify>
<acceptance_criteria>
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test test/features/items` exits 0.
- `flutter test` exits 0.
- `test -f .planning/phases/05-items-list-and-search/05-07-SUMMARY.md` exits 0 after execution summary is written.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test test/features/items`
- `flutter test`
- `flutter run -d linux` when feasible
</verification>

<success_criteria>
- Generated files are current.
- All focused Phase 5 tests pass.
- Full Flutter tests pass.
- Phase 5 is ready for implementation verification.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-07-SUMMARY.md`.
</output>
