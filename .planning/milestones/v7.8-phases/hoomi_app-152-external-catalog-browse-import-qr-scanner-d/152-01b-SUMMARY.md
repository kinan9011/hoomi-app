---
phase: 152
plan: 01b
subsystem: routing-platform-i18n
tags: [go_router, manifest, app_links, intent-filter, url-scheme, l10n, flutter-gen-l10n]

# Dependency graph
requires:
  - phase: 152-01a
    provides: ExternalFilament DTOs, browseCatalog + importCatalogEntry repository methods, extractSpoolUuid parser, externalCatalogEnabled setting field
provides:
  - printingCatalogRoute at /3d-printing/catalog (premium, child of printingRoot, back-button chrome, no drawer)
  - printingScanPrintingRoute at /scan/printing (root-level fullscreen, no drawer)
  - printingCatalog + printingScanPrinting RouteSpec entries (manifest.dart)
  - printingQRScanRoute GoRoute registration in standalone_routes.dart + app_router.dart
  - web+hoomi custom scheme registration on AndroidManifest.xml + Info.plist
  - 42 catalog/import/settings/scanner localization keys (en, ar, de) + regenerated AppLocalizations getters
affects:
  - 152-02 (catalog screen + controller + import sheet — will call Routes.printingCatalog_, AppLocalizations.printingCatalog*, AppLocalizations.printingImport*)
  - 152-03 (printing QR scanner screen + deep-link handler — will use Routes.printingScanPrinting_, AppLocalizations.printingScanSpool*, extractSpoolUuid)
  - convergence step (must add screen_factories.dart factory entries for printingCatalog + printingScanPrinting once both screen widgets exist; see Deviations)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "manual patch of generated manifest.dart for the route generator's v7.7 baseline failure (documented in CONTEXT.md)"
    - "GoRoute registrations defer screen widget imports until the screen widget exists; uses screenFactories[routeId]! runtime lookup matching the manifest.dart generator's pattern"
    - "non-standard URL scheme (web+hoomi) registered as a sibling intent-filter / CFBundleURLSchemes entry so the OS can resolve WEB+HOOMI:S-{uuid} payloads"

key-files:
  created: []
  modified:
    - lib/core/routing/generated/manifest.yaml
    - lib/core/routing/generated/manifest.dart
    - lib/core/routing/standalone_routes.dart
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_de.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
    - lib/l10n/app_localizations_de.dart
    - android/app/src/main/AndroidManifest.xml
    - ios/Runner/Info.plist

key-decisions:
  - "Patched manifest.dart by hand instead of running build_runner — the route generator has a known v7.7 baseline failure on the type 'String is not a subtype of type 'bool?' cast documented in CONTEXT.md. Patch mirrors the file's existing generator pattern (RouteRef + String static + RouteSpec)."
  - "Catalog route is a non-primary child of printingRoot with premium: true (D-05); /printing/catalog is intentionally NOT a second route entry."
  - "Printing QR route lives at /scan/printing (root-level fullscreen) so it cannot collide with /3d-printing/:id dynamic route (mirrors foodBarcodeScan rationale in manifest.yaml ponytail comment)."
  - "ARB localization uses the [ar] prefix for Arabic translations (project convention observed in app_ar.arb); German uses real translations (project convention observed in app_de.arb)."
  - "Deferred screen_factories.dart wiring (Task 2) until Plans 02 + 03 merge so the imports resolve cleanly; documented in Deviations section."

patterns-established:
  - "Pattern: catalog browsing routes declared in manifest.yaml with premium: true so the gated module guard can bounce unentitled users to /billing; print scanner route is fullscreen at /scan/printing to avoid dynamic-route collisions"
  - "Pattern: web+hoomi deep-link scheme co-located with hoomi:// entries in both Android intent-filter and iOS CFBundleURLSchemes arrays; custom-scheme payload parsed by the shared extractSpoolUuid helper"

requirements-completed:
  - CAT-01
  - CAT-06
  - QR-05

# Metrics
duration: 5 min
completed: 2026-07-21
---

# Phase 152 Plan 01b: Routing + Platform + Localization Foundation Summary

**Routes + platform schemes + 42 localization keys for catalog browse, import sheet, external-catalog toggle, and printing QR scanner; screen factory wiring deferred to convergence step after Plans 02/03 merge.**

## Performance

- **Duration:** 5 min
- **Started:** 2026-07-21T17:29:45Z
- **Completed:** 2026-07-21T17:35:20Z
- **Tasks:** 1 completed (Task 2 deferred — see Deviations)
- **Files modified:** 13

## Accomplishments

- `Routes.printingCatalog_` resolves to `/3d-printing/catalog` (RouteRef + RouteSpec with `premium: true`, `parent: printingRoot`, back-button chrome, no drawer) and `Routes.printingScanPrinting_` resolves to `/scan/printing` (root-level fullscreen, `showBackButton: true`, no drawer).
- `printingQRScanRoute` is registered in `app_router.dart` routes list alongside `foodBarcodeRoute` so deep links to `/scan/printing` resolve; the GoRoute builder uses `screenFactories['printingScanPrinting']!` matching the manifest.dart generator's runtime pattern.
- `web+hoomi` is registered as a sibling `<intent-filter>` block in `AndroidManifest.xml` and as a second `<string>` inside the existing `CFBundleURLSchemes` array in `Info.plist`, so the OS can deliver `WEB+HOOMI:S-{uuid}` payloads.
- 42 ARB keys across `printingCatalog*` / `printingImport*` / `printingSettingsCatalog*` / `printingScanSpool*` namespaces exist in `app_en.arb`, `app_ar.arb`, and `app_de.arb`. `flutter gen-l10n` regenerated all four `app_localizations*.dart` files cleanly (`flutter analyze --no-pub` returns no new issues on the touched paths).
- Plan is sole-owner of `lib/core/routing/generated/manifest.dart` for Phase 152. Plans 02 and 03 will consume its exports but never edit it.

## Task Commits

1. **Task 1: Routes + platform + localization source + generated getters** — `01b708bf` (feat)

## Files Created/Modified

- `lib/core/routing/generated/manifest.yaml` — added `printingCatalog` (under `printingRoot`, premium) and `printingScanPrinting` (standalone root) entries
- `lib/core/routing/generated/manifest.dart` — manually patched `Routes.printingCatalog`, `Routes.printingScanPrinting` and matching `RouteSpec` entries (v7.7 route-generator workaround documented in CONTEXT.md)
- `lib/core/routing/standalone_routes.dart` — declared `printingQRScanRoute` GoRoute using `Routes.printingScanPrinting_`
- `lib/core/routing/app_router.dart` — registered `printingQRScanRoute` in the routes list
- `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `lib/l10n/app_de.arb` — 42 catalog/import/settings/scanner keys per D-18
- `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_en.dart`, `lib/l10n/app_localizations_ar.dart`, `lib/l10n/app_localizations_de.dart` — regenerated via `flutter gen-l10n`
- `android/app/src/main/AndroidManifest.xml` — added `<intent-filter>` for `web+hoomi` scheme
- `ios/Runner/Info.plist` — added `<string>web+hoomi</string>` to existing `CFBundleURLSchemes` array

## Decisions Made

- **Manual `manifest.dart` patch instead of `build_runner` build:** the project has a known v7.7 baseline failure on the route generator (`type 'String' is not a subtype of type 'bool?' in type cast`, see CONTEXT.md and 152-01a-SUMMARY.md). Patching mirrors the file's existing generator pattern (RouteRef + String static + RouteSpec); the next time `build_runner` runs cleanly, it should produce identical output.
- **Catalog route is a non-primary child of `printingRoot` with `premium: true`:** matches D-05 ("non-primary child of printingRoot, back-button chrome, no drawer entry"); `/printing/catalog` is intentionally NOT a second route.
- **Printing QR route is fullscreen at `/scan/printing`:** avoids the `/3d-printing/:id` dynamic collision, mirrors the existing `foodBarcodeScan` rationale (see ponytail comment in `foodBarcodeScan` manifest entry).
- **ARB localization uses `[ar]` prefix for Arabic translations** (project convention observed across existing `app_ar.arb` entries) and real German translations (project convention in `app_de.arb`). Both ar + de keys preserve placeholder types (`String`, `int`) so the regenerated Dart getters are non-nullable + typed.
- **Task 2 (screen factory convergence) deferred:** Task 2's acceptance criteria require `PrintingCatalogScreen` (Plan 02) and `PrintingQRScanScreen` (Plan 03) to exist. Both are being created in parallel wave 3 worktrees; this plan's worktree cannot import them without breaking the analyzer. See Deviations for the post-merge follow-up.

## Deviations from Plan

### Auto-fixed Issues

None.

### Deferred Issues

**1. [Plan Sequencing] Task 2 (screen_factories.dart convergence) deferred to post-merge follow-up**

- **Found during:** Task 2 verification gate.
- **Issue:** Task 2's acceptance criteria require `screen_factories.dart` to import `PrintingCatalogScreen` (created in Plan 02) and `PrintingQRScanScreen` (created in Plan 03) and register two factory entries. Both screen widgets are being created in parallel wave 3 worktrees that haven't merged yet; adding the imports in this worktree would break the analyzer with "Target of URI doesn't exist".
- **Mitigation:** Task 1 deliberately ships without the screen factory wiring (plan: "Do not import PrintingCatalogScreen or PrintingQRScanScreen here; those imports belong to final convergence after both screens exist"). Plan explicitly identifies this plan as "the only owner of screen_factories.dart changes" — meaning a separate convergence step must run after Plans 02 + 03 merge.
- **Action for orchestrator / follow-up agent:** Once Plans 02 + 03 have been merged to master (or are visible in the current worktree), add to `lib/core/routing/screen_factories.dart`:

  ```dart
  import '../../features/printing/ui/printing_catalog_screen.dart';
  import '../../features/scanner/ui/printing_qr_scan_screen.dart';

  // inside screenFactories map:
  'printingCatalog': (c, s) => const PrintingCatalogScreen(),
  'printingScanPrinting': (c, s) => const PrintingQRScanScreen(),
  ```

  Then re-run the plan verification: `flutter analyze --no-pub lib/core/routing/screen_factories.dart lib/core/routing/standalone_routes.dart lib/core/routing/app_router.dart`.

- **Acceptance criteria status (Task 2):**
  - ❌ `screen_factories.dart` contains both imports — **NOT MET** (deferred; would break analyzer pre-merge)
  - ❌ `screen_factories.dart` contains both exact factory keys — **NOT MET** (deferred)
  - ✅ No missing-class analyzer errors — **MET** (no changes made; existing analyzer state is clean except for 2 pre-existing unused-import warnings in unrelated files)
- **Impact on plan:** Plan 01b's Task 1 produces a working route + localization foundation; runtime navigation to `/3d-printing/catalog` or `/scan/printing` will throw `StateError: No screen factory registered for route "printingCatalog"` (or `'printingScanPrinting'`) until Task 2 lands. This is by design — those routes are only reachable from screen UIs that Plans 02/03 build, so end users cannot trigger the error in normal flow.

**2. [Plan Sequencing] Manifest generator workaround documented in commit message**

- **Found during:** Task 1 (route metadata generation).
- **Issue:** `dart run build_runner build` errors on the `route_generator` package due to the documented v7.7 baseline `type 'String' is not a subtype of type 'bool?' in type cast` failure (see CONTEXT.md, 152-01a-SUMMARY.md, and pre-existing branch state).
- **Mitigation:** Applied the documented workaround — manual patch of `manifest.dart` mirroring the file's existing generator pattern. Patch locations:
  - `Routes.printingCatalog` + `printingCatalog_` between `printingLocations` and `printingSpoolDetail` (line 196).
  - `Routes.printingScanPrinting` + `printingScanPrinting_` between `foodBarcodeScan` entries (line 82).
  - `RouteSpec` for `printingScanPrinting` between `foodBarcodeScan` and `pantrySupplies` (line 952).
  - `RouteSpec` for `printingCatalog` between `printingLocations` and `printingSpoolDetail` (line 1476).
- **Verification:** `flutter analyze --no-pub lib/core/routing/` returns no new issues. The patch mirrors the generator's exact output format, so the next successful `build_runner build` should produce a byte-identical (or near-identical) regenerated file.
- **Committed in:** `01b708bf` (folded into Task 1 commit).

---

**Total deviations:** 1 deferred (Task 2 convergence step), 1 documented workaround (manifest generator).
**Impact on plan:** Both deviations are by design — the plan is intentionally split between this plan (foundation) and Plans 02/03 (screens) to keep the analyzer clean in each worktree. The orchestrator must run a convergence follow-up after Plans 02 + 03 merge to wire `screen_factories.dart`.

## Issues Encountered

- `flutter gen-l10n` reported `"ar": 668 untranslated message(s).` and `"de": 3165 untranslated message(s).` — this is the expected untranslated-message count **across the entire app**, not specific to Phase 152 keys. The new keys for Phase 152 are translated (en has real strings, ar has `[ar] <English>` prefix matching existing ar convention, de has real German translations).

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plans 02 (catalog UI/screen/controller/import sheet + materials action + filament form button + settings toggle + tests) and 03 (printing QR scanner screen + scanner fallback action + dashboard FAB + deep-link handler + tests) can run independently — both depend on 01a + 01b. They consume `Routes.printingCatalog_`, `Routes.printingScanPrinting_`, and `AppLocalizations.printingCatalog*`/`printingImport*`/`printingSettingsCatalog*`/`printingScanSpool*` getters.
- After Plans 02 + 03 merge, the orchestrator must run a follow-up convergence step to add `screen_factories.dart` entries:
  ```dart
  'printingCatalog': (c, s) => const PrintingCatalogScreen(),
  'printingScanPrinting': (c, s) => const PrintingQRScanScreen(),
  ```
  plus the two imports. Until then, hitting `/3d-printing/catalog` or `/scan/printing` throws `StateError: No screen factory registered`.

## Self-Check: PASSED

- ✅ `Routes.printingCatalog` + `printingCatalog_` exist in `manifest.dart` (line 196).
- ✅ `Routes.printingScanPrinting` + `printingScanPrinting_` exist in `manifest.dart` (line 82).
- ✅ `RouteSpec` for `printingCatalog` (line 1476) and `printingScanPrinting` (line 952) exist with `screenFactories[...]!` lookup matching the generator's pattern.
- ✅ `manifest.yaml` contains `printingCatalog` (line 569) and `printingScanPrinting` (line 237).
- ✅ `printingQRScanRoute` declared in `standalone_routes.dart` (line 322) and registered in `app_router.dart`.
- ✅ `web+hoomi` present in `AndroidManifest.xml` and `Info.plist`.
- ✅ 42 keys exist in `app_en.arb`, `app_ar.arb`, `app_de.arb`; regenerated Dart getters present in all three `app_localizations*.dart` files.
- ✅ `flutter analyze --no-pub lib/core/routing/standalone_routes.dart lib/core/routing/app_router.dart` returns no new issues.
- ⚠️ Task 2 acceptance criteria intentionally deferred — see Deviations.

---

*Phase: 152*
*Completed: 2026-07-21*
