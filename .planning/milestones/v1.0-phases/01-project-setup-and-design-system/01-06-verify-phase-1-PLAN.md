---
phase: 1
plan: 01-06-verify-phase-1
type: execute
wave: 5
depends_on:
  - 01-02-update-dependencies-assets
  - 01-03-refine-theme-tokens
  - 01-04-add-foundation-widgets
  - 01-05-extend-localization
files_modified:
  - lib/
  - test/
  - pubspec.yaml
  - pubspec.lock
autonomous: true
requirements:
  - FOUND-01
  - FOUND-02
  - FOUND-03
  - FOUND-04
  - FOUND-05
  - DSGN-01
  - DSGN-02
  - DSGN-03
  - DSGN-04
  - L10N-01
  - L10N-02
---

<objective>
Run final Phase 1 verification, fix any cleanup fallout, and prove the new project setup and design-system foundation are ready for Phase 2.
</objective>

<requirements_addressed>
FOUND-01, FOUND-02, FOUND-03, FOUND-04, FOUND-05, DSGN-01, DSGN-02, DSGN-03, DSGN-04, L10N-01, L10N-02
</requirements_addressed>

<must_haves>
<truths>
- All Phase 1 requirements must be covered before execution is complete.
- The app must be minimal and runnable, not a preserved auth/navigation/dashboard shell.
- Verification failures caused by intentional cleanup should be fixed by removing stale imports/tests or updating them to the new foundation.
</truths>
</must_haves>

<threat_model>
<assets>
- final executable state
- generated localization/codegen outputs
- Phase 2 readiness
</assets>
<threats>
- HIGH: Reporting completion without running analyzer/tests would hide broken imports after cleanup.
- MEDIUM: Linux build may fail because of machine prerequisites rather than app code.
</threats>
<mitigations>
- Run generation, analyzer, and tests.
- Run Linux debug build when prerequisites are installed; otherwise capture the exact external blocker.
- Record any deviation in the phase summary during execute-phase.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Run structural verification checks</title>
<read_first>
- `.planning/phases/01-project-setup-and-design-system/01-VALIDATION.md`
- `.planning/REQUIREMENTS.md`
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md`
</read_first>
<action>
Run the structural checks from `01-VALIDATION.md`:

```bash
test -d .planning
test ! -d packages/hoomi_api
test ! -d lib/src/features
test ! -d lib/src/routing
test -d lib/core/theme
test -d lib/core/widgets
test -d lib/features
test -f lib/core/app.dart
test -f lib/core/widgets/hoomi_card.dart
grep -q "0xFFB86B45" lib/core/theme/hoomi_colors.dart
grep -q "enum HoomiDensity" lib/core/theme/hoomi_spacing.dart
grep -q "setupCompleteTitle" lib/l10n/app_en.arb
grep -q "setupCompleteTitle" lib/l10n/app_ar.arb
```
</action>
<acceptance_criteria>
- Every command in the action exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Run generation and static checks</title>
<read_first>
- `pubspec.yaml`
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `analysis_options.yaml`
</read_first>
<action>
Run:

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
```

If `build_runner` reports no builders or exits successfully without producing files, that is acceptable. Fix any analyzer failures caused by broken imports, stale tests, or missing generated localization getters.
</action>
<acceptance_criteria>
- `flutter pub get` exits 0.
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter analyze --no-fatal-infos` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Run tests and platform smoke build</title>
<read_first>
- `test/`
- `pubspec.yaml`
- `lib/main.dart`
- `lib/core/app.dart`
</read_first>
<action>
Run:

```bash
flutter test
flutter build linux --debug
```

If `flutter build linux --debug` fails because the host lacks Linux desktop build prerequisites, do not fake success. Record the exact missing prerequisite output in the execution summary and keep all prior checks passing.
</action>
<acceptance_criteria>
- `flutter test` exits 0.
- `flutter build linux --debug` exits 0, or the Phase 1 summary records the exact external prerequisite blocker.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Confirm requirement and decision coverage</title>
<read_first>
- `.planning/REQUIREMENTS.md`
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md`
- `.planning/phases/01-project-setup-and-design-system/*-PLAN.md`
</read_first>
<action>
Review all Phase 1 requirements and context decisions. Confirm every requirement ID `FOUND-01` through `FOUND-05`, `DSGN-01` through `DSGN-04`, and `L10N-01` through `L10N-02` appears in at least one plan frontmatter `requirements` list and that decisions `D-01` through `D-17` are represented in plan `must_haves` or task actions.
</action>
<acceptance_criteria>
- `grep -R "FOUND-01" .planning/phases/01-project-setup-and-design-system/*-PLAN.md` exits 0.
- `grep -R "FOUND-05" .planning/phases/01-project-setup-and-design-system/*-PLAN.md` exits 0.
- `grep -R "DSGN-04" .planning/phases/01-project-setup-and-design-system/*-PLAN.md` exits 0.
- `grep -R "L10N-02" .planning/phases/01-project-setup-and-design-system/*-PLAN.md` exits 0.
- `grep -R "D-17" .planning/phases/01-project-setup-and-design-system/*-PLAN.md` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter pub get`
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- `flutter build linux --debug`
</verification>

<success_criteria>
- Phase 1 structural, dependency, token, widget, and localization checks pass.
- Analyzer and tests pass.
- Linux smoke build passes or an external prerequisite blocker is explicitly documented.
- Phase 2 can start from a clean foundation.
</success_criteria>
