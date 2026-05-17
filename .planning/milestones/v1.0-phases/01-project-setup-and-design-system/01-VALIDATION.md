# Phase 01 Validation Strategy

**Created:** 2026-05-09
**Phase:** 01 - Project Setup and Design System

## Validation Scope

Validate that Phase 1 leaves a clean, minimal, runnable Flutter foundation with the new feature-first directory structure, dependency stack, design tokens, foundation widgets, and English/Arabic localization seeds.

## Critical Checks

| Area | Check | Expected |
|------|-------|----------|
| Planning safety | `test -d .planning` | `.planning/` remains present |
| Cleanup | `test ! -d packages/hoomi_api` | generated API package removed |
| Cleanup | `test ! -d lib/src/features` | stale feature code removed |
| Cleanup | `test ! -d lib/src/routing` | stale routing code removed |
| Structure | `test -d lib/core/theme && test -d lib/core/widgets && test -d lib/features` | new structure exists |
| App shell | `test -f lib/core/app.dart && test -f lib/main.dart` | minimal app shell exists |
| Dependencies | `grep -q "riverpod_annotation:" pubspec.yaml` | Riverpod codegen dependency present |
| Dependencies | `! grep -q "hoomi_api" pubspec.yaml` | generated API dependency absent |
| Tokens | `grep -q "0xFFB86B45" lib/core/theme/hoomi_colors.dart` | Terracotta token present |
| Tokens | `grep -q "enum HoomiDensity" lib/core/theme/hoomi_spacing.dart` | density presets present |
| Widgets | `test -f lib/core/widgets/hoomi_card.dart` | card primitive exists |
| Localization | `grep -q "setupCompleteTitle" lib/l10n/app_en.arb` | English setup title exists |
| Localization | `grep -q "setupCompleteTitle" lib/l10n/app_ar.arb` | Arabic setup title exists |

## Command Validation

Run these commands in order during Phase 1 verification:

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test
flutter build linux --debug
```

If `flutter build linux --debug` is blocked by missing system packages, record the exact missing package/tool output in the Phase 1 summary and run `flutter run -d linux` only after the prerequisite is resolved.
