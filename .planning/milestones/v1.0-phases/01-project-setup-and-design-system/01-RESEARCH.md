# Phase 01 Research: Project Setup and Design System

**Created:** 2026-05-09
**Phase:** 01 - Project Setup and Design System
**Status:** Research complete

## Research Question

What does the executor need to know to plan Phase 1 well without accidentally preserving stale app code or deleting fresh GSD planning state?

## Source Inputs

- `.planning/ROADMAP.md` defines six Phase 1 plan areas and maps `FOUND-01` to `FOUND-05`, `DSGN-01` to `DSGN-04`, and `L10N-01` to `L10N-02`.
- `.planning/REQUIREMENTS.md` makes cleanup, dependencies, tokens, widgets, and localization mandatory.
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md` overrides the old source-plan instruction to delete `.planning/`.
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md` approves the Phase 1 UI contract.
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` gives the original task breakdown.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` defines the feature-first architecture and package choices.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` defines Terracotta tokens, semantic status colors, density values, and card styles.

## Current Codebase Findings

### Existing structure

- `lib/src/features/` and `lib/src/routing/` contain stale product work from the previous roadmap and should be deleted for this fresh MVP plan.
- `packages/hoomi_api/` is still present as a generated OpenAPI package and is referenced by `pubspec.yaml`.
- `lib/src/theme/` already contains `app_theme.dart`, `hoomi_colors.dart`, `hoomi_spacing.dart`, and `hoomi_typography.dart`. These should be moved/refined rather than recreated from nothing.
- `lib/src/env.dart` and `lib/src/services/secure_storage_provider.dart` are keepers and should move under `lib/core/`.
- `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `l10n.yaml`, and generated localization files already exist.
- `test/features/` and `test/routing/` currently import stale feature/routing classes. Cleanup must either remove or replace those tests so `flutter test` and `flutter analyze` are not blocked by intentionally deleted code.

### Existing dependency state

`pubspec.yaml` currently includes older dependencies and a path dependency on `packages/hoomi_api`. Phase 1 needs to remove `hoomi_api` and `http`, retain Flutter/Riverpod/GoRouter/Dio/secure storage/localization/google fonts/shimmer/pinput/qr support, and add the MVP stack:

- `riverpod_annotation`
- `freezed_annotation`
- `json_annotation`
- `drift`
- `sqlite3_flutter_libs`
- `path_provider`
- `path`
- `in_app_purchase`
- `mobile_scanner`
- `fl_chart`
- `image_picker`
- `url_launcher`
- `cached_network_image`
- `connectivity_plus`
- dev: `build_runner`, `freezed`, `json_serializable`, `riverpod_generator`, `drift_dev`

## Implementation Strategy

1. Cleanup first.
   - Remove stale generated API, feature, routing, API client, and stale tests before dependency resolution.
   - Preserve `.planning/`, platform directories, assets, `analysis_options.yaml`, `l10n.yaml`, ARB files, `lib/src/env.dart`, `lib/src/services/secure_storage_provider.dart`, and theme files long enough to move/refine them.
   - Do not delete current `.planning/` even though the older source plan says to.

2. Move to feature-first skeleton.
   - Create `lib/core/api`, `lib/core/auth`, `lib/core/cache`, `lib/core/routing`, `lib/core/theme`, `lib/core/widgets`, and `lib/features`.
   - Move theme, env, and secure storage into `lib/core/`.
   - Replace old app/router boot with `lib/core/app.dart` and a minimal localized setup-complete screen.

3. Update dependencies and generated files.
   - Change `pubspec.yaml`, create `assets/images/`, run `flutter pub get`, then later run `flutter gen-l10n`.
   - Because dependency resolution touches `pubspec.lock` and platform generated registrants, the executor must review those changes and keep only expected updates.

4. Refine tokens against UI-SPEC.
   - Use Terracotta, not the existing blue seed.
   - Use `#FBFAF6`, `#FFFFFF`, `#F3F1EC`, `#B86B45`, `#2E7D32`, `#F9A825`, `#C62828`, and `#1565C0` as stable Flutter approximations.
   - Use Plus Jakarta Sans via `google_fonts`, with regular 400 and semibold 600 only for Phase 1 roles.
   - Density presets in the UI-SPEC supersede the raw 10/14/18 values from `tokens.jsx`: compact uses `sm`, comfortable uses `md`, cozy uses `lg`; list heights are 56, 64, 72.

5. Add minimal foundation widgets.
   - `LoadingView` accepts optional localized `message`.
   - `ErrorView` accepts required localized `message`, optional `onRetry`, and optional localized `retryLabel`.
   - `EmptyStateView` exposes icon/title/subtitle/action.
   - `HoomiCard` exposes child/style/padding/onTap only, defaults to elevated, and uses Material ink when tappable.

6. Extend localization.
   - Add Phase 1 placeholder strings plus auth, navigation, settings, common action, item count, and total value seed keys in English and Arabic.
   - Regenerate localization output with `flutter gen-l10n`.

## Risks and Mitigations

| Risk | Mitigation |
|------|------------|
| Deleting `.planning/` from the old source plan | Treat `D-03` in CONTEXT.md as locked. Plans must state `.planning/` is preserved. |
| Broken imports after deleting `lib/src/features` and `lib/src/routing` | Cleanup plan must remove stale tests and replace app boot imports in the same wave. |
| `pubspec.lock` mismatch after dependency changes | Run `flutter pub get` immediately after editing `pubspec.yaml`; verify `pubspec.lock` no longer references `hoomi_api`. |
| Generated l10n API drift | Run `flutter gen-l10n` and verify generated `app_localizations*.dart` expose new keys. |
| Hardcoded widget strings | Foundation widgets must take caller-provided localized strings; placeholder screen must read generated localization. |
| UI-SPEC typography conflicts with existing Inter theme | Replace Inter with Plus Jakarta Sans and normalize Phase 1 roles to 400/600 weights and zero custom letter spacing. |

## Validation Architecture

Phase 1 should be validated with deterministic checks before execution is marked complete:

- `test -d .planning` confirms GSD state survived cleanup.
- `test ! -d packages/hoomi_api` confirms generated API package removal.
- `test ! -d lib/src/features` and `test ! -d lib/src/routing` confirm stale feature/routing removal.
- `test -f lib/core/app.dart` and `test -f lib/main.dart` confirm the new app shell exists.
- `test -f lib/core/theme/app_theme.dart`, `hoomi_colors.dart`, `hoomi_spacing.dart`, `hoomi_typography.dart`, and `hoomi_shadows.dart` confirm token files exist.
- `test -f lib/core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart`, and `hoomi_card.dart` confirm foundation widgets exist.
- `grep -q "B86B45" lib/core/theme/hoomi_colors.dart` confirms Terracotta is the primary brand accent.
- `grep -q "enum HoomiDensity" lib/core/theme/hoomi_spacing.dart` confirms density presets exist.
- `grep -q "setupCompleteTitle" lib/l10n/app_en.arb` and `grep -q "setupCompleteTitle" lib/l10n/app_ar.arb` confirm placeholder localization exists in both locales.
- `grep -q "totalItems" lib/l10n/app_en.arb` and `grep -q "totalItems" lib/l10n/app_ar.arb` confirm item count localization seed keys exist.
- `flutter gen-l10n` succeeds.
- `dart run build_runner build --delete-conflicting-outputs` succeeds after dependency updates.
- `flutter analyze --no-fatal-infos` succeeds.
- `flutter test` succeeds or any intentionally deleted stale tests are absent.
- `flutter build linux --debug` succeeds when Linux build prerequisites are available.

## Research Complete

Phase 1 is plan-ready. The execution plan should be split into six plans that match the roadmap outline: cleanup, dependency/assets update, theme tokens, foundation widgets, localization, and final verification.

## RESEARCH COMPLETE
