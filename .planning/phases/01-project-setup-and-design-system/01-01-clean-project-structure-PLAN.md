---
phase: 1
plan: 01-01-clean-project-structure
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/main.dart
  - lib/core/app.dart
  - lib/core/env.dart
  - lib/core/auth/secure_storage_provider.dart
  - lib/core/theme/
  - lib/features/
  - packages/hoomi_api/
  - lib/src/features/
  - lib/src/routing/
  - lib/src/services/
  - lib/src/common_widgets/
  - test/features/
  - test/routing/
autonomous: true
requirements:
  - FOUND-01
  - FOUND-02
  - FOUND-04
  - FOUND-05
---

<objective>
Remove stale generated API, feature, routing, and old test code while preserving current GSD planning state and leaving a minimal runnable Flutter app skeleton under `lib/core/` and `lib/features/`.
</objective>

<requirements_addressed>
FOUND-01, FOUND-02, FOUND-04, FOUND-05
</requirements_addressed>

<must_haves>
<truths>
- D-01: Remove existing uncommitted feature and routing code under `lib/src/features/` and `lib/src/routing/`.
- D-02: Delete `packages/hoomi_api/`; later phases use hand-crafted Dio repositories.
- D-03: Preserve current `.planning/`.
- D-04: Remove stale support directories only after verifying they are not needed by the new MVP app.
- D-05: Leave a minimal runnable app shell.
</truths>
</must_haves>

<threat_model>
<assets>
- GSD planning artifacts in `.planning/`
- platform project directories
- localization ARB files
- preserved theme/env/secure-storage files
</assets>
<threats>
- HIGH: Accidentally deleting `.planning/` would destroy the active roadmap and phase artifacts.
- MEDIUM: Leaving stale tests or imports would make analysis fail after intentional source deletion.
- MEDIUM: Removing platform or l10n files would widen Phase 1 beyond its cleanup boundary.
</threats>
<mitigations>
- Check `.planning/` exists after cleanup.
- Remove stale tests that import removed feature/routing code.
- Preserve platform directories, `analysis_options.yaml`, `l10n.yaml`, `assets/`, and `lib/l10n/`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Remove stale generated and feature code</title>
<read_first>
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md`
- `.planning/ROADMAP.md`
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`
- `pubspec.yaml`
- `lib/main.dart`
- `lib/src/app.dart`
- `lib/src/services/secure_storage_provider.dart`
- `lib/src/env.dart`
- `lib/src/theme/app_theme.dart`
</read_first>
<action>
Delete these stale paths: `packages/hoomi_api/`, `lib/src/features/`, `lib/src/routing/`, `lib/src/services/api_client_provider.dart`, `lib/src/services/dio_provider.dart`, `lib/src/common_widgets/`, `lib/src/app.dart`, `lib/src/app_init.dart`, `lib/generated/assets.dart`, `flutter_analyze.txt`, `test/features/`, and `test/routing/`.

Do not delete `.planning/`, `.planning.backup-20260508-224335/`, platform directories, `assets/`, `analysis_options.yaml`, `l10n.yaml`, or `lib/l10n/`.
</action>
<acceptance_criteria>
- `test -d .planning` exits 0.
- `test ! -d packages/hoomi_api` exits 0.
- `test ! -d lib/src/features` exits 0.
- `test ! -d lib/src/routing` exits 0.
- `test ! -d test/features` exits 0.
- `test ! -d test/routing` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Create feature-first directory skeleton and move preserved core files</title>
<read_first>
- `lib/src/theme/app_theme.dart`
- `lib/src/theme/hoomi_colors.dart`
- `lib/src/theme/hoomi_spacing.dart`
- `lib/src/theme/hoomi_typography.dart`
- `lib/src/env.dart`
- `lib/src/services/secure_storage_provider.dart`
- `lib/src/utils/breakpoints.dart`
</read_first>
<action>
Create `lib/core/api/`, `lib/core/auth/`, `lib/core/cache/`, `lib/core/routing/`, `lib/core/theme/`, `lib/core/widgets/`, and `lib/features/`.

Move:
- `lib/src/theme/app_theme.dart` to `lib/core/theme/app_theme.dart`
- `lib/src/theme/hoomi_colors.dart` to `lib/core/theme/hoomi_colors.dart`
- `lib/src/theme/hoomi_spacing.dart` to `lib/core/theme/hoomi_spacing.dart`
- `lib/src/theme/hoomi_typography.dart` to `lib/core/theme/hoomi_typography.dart`
- `lib/src/env.dart` to `lib/core/env.dart`
- `lib/src/services/secure_storage_provider.dart` to `lib/core/auth/secure_storage_provider.dart`
- `lib/src/utils/breakpoints.dart` to `lib/core/theme/breakpoints.dart` if the file exists

Remove empty `lib/src/` once preserved files are moved and no required code remains there.
</action>
<acceptance_criteria>
- `test -d lib/core/api` exits 0.
- `test -d lib/core/auth` exits 0.
- `test -d lib/core/cache` exits 0.
- `test -d lib/core/routing` exits 0.
- `test -d lib/core/theme` exits 0.
- `test -d lib/core/widgets` exits 0.
- `test -d lib/features` exits 0.
- `test -f lib/core/env.dart` exits 0.
- `test -f lib/core/auth/secure_storage_provider.dart` exits 0.
- `test -f lib/core/theme/app_theme.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Replace old routed app boot with minimal localized shell</title>
<read_first>
- `lib/main.dart`
- `lib/core/app.dart`
- `lib/core/theme/app_theme.dart`
- `lib/l10n/app_localizations.dart`
- `l10n.yaml`
</read_first>
<action>
Replace `lib/main.dart` with a minimal Riverpod boot:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: HoomiApp()));
}
```

Create `lib/core/app.dart` as a `ConsumerWidget` that returns `MaterialApp`, not `MaterialApp.router`. It must use `AppLocalizations.localizationsDelegates`, `AppLocalizations.supportedLocales`, `AppTheme.lightTheme`, `AppTheme.darkTheme`, `onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle`, and a `Scaffold` body that displays localized setup placeholder strings. Use localization getters `setupCompleteTitle` and `setupCompleteBody`; these keys are added by the localization plan.
</action>
<acceptance_criteria>
- `grep -q "core/app.dart" lib/main.dart` exits 0.
- `grep -q "ProviderScope(child: HoomiApp())" lib/main.dart` exits 0.
- `grep -q "class HoomiApp extends ConsumerWidget" lib/core/app.dart` exits 0.
- `grep -q "MaterialApp(" lib/core/app.dart` exits 0.
- `! grep -q "MaterialApp.router" lib/core/app.dart` exits 0.
- `grep -q "setupCompleteTitle" lib/core/app.dart` exits 0.
- `grep -q "setupCompleteBody" lib/core/app.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `test -d .planning`
- `test ! -d packages/hoomi_api`
- `test ! -d lib/src/features`
- `test ! -d lib/src/routing`
- `test -f lib/core/app.dart`
- `test -f lib/core/theme/app_theme.dart`
</verification>

<success_criteria>
- Current planning state survives.
- Stale generated API, feature, routing, and stale test code are removed.
- New `lib/core/` and `lib/features/` skeleton exists.
- App boot no longer depends on stale routing.
</success_criteria>
