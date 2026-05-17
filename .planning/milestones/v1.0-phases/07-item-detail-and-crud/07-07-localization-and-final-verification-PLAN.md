---
phase: 7
plan: 07-07-localization-and-final-verification
type: execute
wave: 6
depends_on:
  - 07-01-add-full-item-models-and-repository
  - 07-02-add-item-detail-and-form-controllers
  - 07-03-build-item-detail-screen
  - 07-04-build-create-edit-item-form
  - 07-05-add-photo-and-attachment-flows
  - 07-06-wire-routing-entrypoints-and-refresh
files_modified:
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/items/item_models_test.dart
  - test/features/items/items_repository_test.dart
  - test/features/items/item_detail_controller_test.dart
  - test/features/items/item_form_controller_test.dart
  - test/features/items/item_detail_screen_test.dart
  - test/features/items/item_form_screen_test.dart
  - test/features/items/item_media_test.dart
  - test/core/routing/app_router_test.dart
autonomous: true
requirements:
  - CRUD-01
  - CRUD-02
  - CRUD-03
  - CRUD-04
  - INTG-01
  - INTG-02
  - INTG-03
must_haves:
  truths:
    - "All Phase 7 visible labels, tooltips, statuses, validation errors, dialogs, sheets, empty states, retry actions, media actions, attachment actions, and mutation notes are localized in English and Arabic."
    - "INTG-05 applies to Phase 7: run code generation, Flutter analysis, and Linux smoke run when feasible."
    - "D-13: Functional Phase 7 actions are edit, delete, share, and media actions only."
    - "D-14: Duplicate, QR, move, and lend stay disabled/deferred and non-functional."
    - "D-18: Final verification must not find `full-path` route usage in app source or tests."
  artifacts:
    - path: "lib/l10n/app_en.arb"
      provides: "English Phase 7 copy"
    - path: "lib/l10n/app_ar.arb"
      provides: "Arabic Phase 7 copy"
---

<objective>
Add all Phase 7 localized copy, regenerate localization and model code, run focused and full verification, and produce the final Phase 7 execution summary.
</objective>

<requirements_addressed>
CRUD-01, CRUD-02, CRUD-03, CRUD-04, INTG-01, INTG-02, INTG-03
</requirements_addressed>

<threat_model>
<assets>
- localized destructive and validation copy
- generated code
- full Phase 7 behavior
- app-wide regression surface
</assets>
<threats>
- T-07-19: MEDIUM localization risk if destructive or validation strings are hardcoded or missing Arabic translations.
- T-07-20: MEDIUM generated-code risk if Freezed or localization outputs are stale.
- T-07-21: MEDIUM regression risk if Phase 7 breaks prior dashboard, list, taxonomy, routing, or auth behavior.
</threats>
<mitigations>
- Add ARB keys for every UI-SPEC copy item and run `flutter gen-l10n`.
- Run build runner after model changes.
- Run focused Phase 7 tests, cross-feature routing/dashboard/list tests, analyzer, full `flutter test`, and Linux smoke run when feasible.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add Phase 7 localization keys and regenerate l10n</title>
<files>lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/features/items/ui/item_detail_screen.dart`
- `lib/features/items/ui/item_form_screen.dart`
- `lib/features/items/ui/widgets/item_attachment_sheet.dart`
</read_first>
<action>
Add English and Arabic ARB keys for every Phase 7 UI-SPEC copywriting item, including detail titles, create/edit titles, CTAs, loading/refreshing/error/not-found states, no-photo copy, media actions, attachment actions, maintenance timeline, form field labels, required-field errors, media partial success, delete item dialog, delete attachment dialog, share unavailable state, and deferred action label.

Run `flutter gen-l10n` and ensure generated localization classes expose the new getters/methods.
</action>
<verify>
<automated>flutter gen-l10n</automated>
</verify>
<acceptance_criteria>
- `grep -q "Item Details" lib/l10n/app_en.arb` exits 0.
- `grep -q "Save Item Changes" lib/l10n/app_en.arb` exits 0.
- `grep -q "Delete {itemName}" lib/l10n/app_en.arb` exits 0.
- `grep -q "Preview Attachment" lib/l10n/app_en.arb` exits 0.
- `grep -q "itemDetails" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "itemDetails" lib/l10n/app_localizations_ar.dart` exits 0.
- `flutter gen-l10n` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Run generated code, focused tests, analyzer, and full test suite</title>
<files>lib/features/items/models/item_models.freezed.dart, lib/features/items/models/item_models.g.dart</files>
<read_first>
- `pubspec.yaml`
- `.planning/phases/07-item-detail-and-crud/07-VALIDATION.md`
- all Phase 7 summaries created before this plan
</read_first>
<action>
Run these commands in order:
1. `flutter gen-l10n`
2. `dart run build_runner build --delete-conflicting-outputs`
3. `flutter analyze --no-fatal-infos`
4. `flutter test test/features/items`
5. `flutter test test/core/routing/app_router_test.dart test/features/dashboard/dashboard_screen_test.dart`
6. `flutter test`

Fix any Phase 7 regressions found by those commands. Do not loosen tests or remove assertions to make failures pass.
</action>
<verify>
<automated>flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs && flutter analyze --no-fatal-infos && flutter test test/features/items && flutter test test/core/routing/app_router_test.dart test/features/dashboard/dashboard_screen_test.dart && flutter test</automated>
</verify>
<acceptance_criteria>
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test test/features/items` exits 0.
- `flutter test test/core/routing/app_router_test.dart test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `flutter test` exits 0.
- `grep -R "full-path" lib test` exits 1.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Run smoke check when feasible and write final summary</title>
<files>.planning/phases/07-item-detail-and-crud/07-07-SUMMARY.md, .planning/phases/07-item-detail-and-crud/07-SUMMARY.md</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-VALIDATION.md`
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `.planning/phases/07-item-detail-and-crud/07-RESEARCH.md`
</read_first>
<action>
If Linux desktop is available, run `flutter run -d linux` long enough to confirm the app builds and launches. If not feasible, record the reason.

Write `07-07-SUMMARY.md` and update or create `07-SUMMARY.md` with delivered behavior, changed files by category, verification command results, Linux smoke result or skip reason, deviations, and any follow-up notes.
</action>
<verify>
<automated>test -f .planning/phases/07-item-detail-and-crud/07-07-SUMMARY.md && test -f .planning/phases/07-item-detail-and-crud/07-SUMMARY.md</automated>
</verify>
<acceptance_criteria>
- `test -f .planning/phases/07-item-detail-and-crud/07-07-SUMMARY.md` exits 0.
- `test -f .planning/phases/07-item-detail-and-crud/07-SUMMARY.md` exits 0.
- `grep -q "flutter test" .planning/phases/07-item-detail-and-crud/07-SUMMARY.md` exits 0.
- `grep -q "Linux" .planning/phases/07-item-detail-and-crud/07-SUMMARY.md` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test test/features/items`
- `flutter test test/core/routing/app_router_test.dart test/features/dashboard/dashboard_screen_test.dart`
- `flutter test`
- `flutter run -d linux` when feasible
</verification>

<success_criteria>
- All Phase 7 copy is localized and generated.
- Focused and full verification passes.
- No stale `full-path` route usage remains in app source or tests.
- Execution summaries capture verification and any manual smoke limitations.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-07-SUMMARY.md` and `.planning/phases/07-item-detail-and-crud/07-SUMMARY.md`.
</output>
