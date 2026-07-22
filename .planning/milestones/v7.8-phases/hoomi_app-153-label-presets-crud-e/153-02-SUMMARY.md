---
phase: 153
plan: 02
type: execute-summary
wave: 2
completed_at: "2026-07-21T22:55:00Z"
depends_on:
  - 153-01
files_modified:
  - lib/features/printing/data/printing_label_presets_controller.dart
  - lib/features/printing/ui/printing_label_presets_screen.dart
  - lib/features/printing/ui/widgets/printing_label_preset_form_dialog.dart
  - lib/features/printing/ui/printing_settings_screen.dart
  - lib/core/routing/generated/manifest.yaml
  - lib/core/routing/generated/manifest.dart
  - lib/core/routing/screen_factories.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_de.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - lib/l10n/app_localizations_de.dart
  - test/features/printing/data/printing_label_presets_controller_test.dart
  - test/features/printing/ui/printing_label_presets_screen_test.dart
  - test/features/printing/ui/printing_settings_screen_label_presets_link_test.dart
autonomous: true

must_haves:
  truths:
    - List screen renders loading / empty / error / loaded states via existing primitives, exposes FAB that opens the create form
    - List rows show name + paper-size chip + template; trailing popup menu offers Delete
    - Pull-to-refresh wired through controller.refresh()
    - Controller state includes status enum + presets list + error
    - Settings screen has new Label presets OutlinedButton.icon tile that pushes /3d-printing/label-presets
    - Route registered in manifest.yaml + generated manifest.dart + screen_factories.dart
    - 35 new ARB keys added to en/ar/de with regenerated localization getters
  artifacts:
    - path: lib/features/printing/data/printing_label_presets_controller.dart
      provides: "StateNotifier + state + status for list lifecycle"
    - path: lib/features/printing/ui/printing_label_presets_screen.dart
      provides: "Route screen with list + FAB + popup menu + tap-to-edit"
    - path: lib/features/printing/ui/printing_settings_screen.dart
      provides: "OutlinedButton.icon tile for /printing/label-presets"
    - path: lib/core/routing/generated/manifest.yaml
      provides: "printingLabelPresets route metadata"

requirements_addressed:
  - LBL-05
  - LBL-06
  - LBL-07
  - LBL-13
  - LBL-14
  - LBL-15
  - LBL-17
  - LBL-18

commits:
  - id: "<this commit>"
    type: feat
    message: "feat(153-02): add label-preset controller, list screen, settings tile, and route"

verification:
  flutter_analyze:
    lib_features_printing: "0 errors"
    lib_core_routing: "0 errors"
  flutter_test:
    passed: 12
    failed: 0
    files:
      - printing_label_presets_controller_test.dart (6)
      - printing_settings_screen_label_presets_link_test.dart (2)
      - printing_label_presets_screen_test.dart (4)

deferred:
  - Phase 153 Plan 03 — form dialog polish + screen wiring verification + remaining widget tests

notes:
  - Plan 03's PrintingLabelPresetFormDialog landed in this plan because the screen wouldn't compile without it. Plan 03 will refine the dialog and add the remaining widget tests.