# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

**hoomi_app** is a Flutter client (Dart ^3.11.3) for a self-hosted home-inventory backend: items, locations, tags, pantry/food, recipes, supplies, shopping, wardrobe, utilities, expenses, maintenance, calendar, printing, reports, subscription tracker, admin panels. Targets Android, iOS, web, Linux, macOS, Windows. The backend is a separate repo; contract drift shows up as `docs/` / `.planning/BACKEND-*.md` handoff notes. Store builds ship **without** a built-in server (`DEFAULT_BASE_URL` empty) and users enter their own server URL.

## Commands

Task runner is `Taskfile.yml` (`task --list`); plain `flutter`/`dart` work too. The deploy/brand/installer tasks in it are not used day to day.

```bash
cp configs/env.example.props configs/env.props     # or: task env:setup  (git-ignored; documents every key)
flutter run --dart-define-from-file=configs/env.props     # or: task run -- -d <device>
dart run build_runner build                                # full codegen (~75 s); task codegen
dart format .                                      # CI: dart format --set-exit-if-changed .
flutter analyze --fatal-infos                      # CI gate (task ci:check = format + analyze + test)
flutter test -j 2                                  # full suite ~15 min; default parallelism OOMs (exit 137)
flutter test test/routing/shell_navigation_test.dart --reporter expanded   # single file; expanded shows test names
flutter test --update-goldens test/redesign        # after intentional UI changes (goldens in test/redesign/goldens)
dart run tool/routing/validate_manifest.dart       # manifest schema check
```

Gotchas:
- Codegen stack (since 2026-10-31, Flutter 3.47 / Dart 3.13): analyzer 14, freezed 4 (classes must be `abstract`/`sealed`), json_serializable 6.15, drift_dev 2.35; no riverpod_generator (no `@riverpod` in the codebase). build_runner 2.17 ignores `--delete-conflicting-outputs`. Old analyzer 7.x crashes on Dart 3.13 dot shorthands (`visitDotShorthandPropertyAccess`) and hangs the build.
- **Never `build_runner --build-filter`**: it deletes every other `.g.dart`/`.freezed.dart`. Always run a full build, then `dart format lib/core/routing/generated/manifest.dart` (the generator writes it unformatted; the committed one is formatted). Afterwards `git status --short | grep '^ D'` should show nothing unexpected.
- Generated files (`*.g.dart`, `*.freezed.dart`, `manifest.dart`, `app_localizations*.dart`) are **committed**, not ignored.
- Never `git stash` while a subagent may be editing the tree; use `git worktree` for baselines. Cap parallel subagents at ~4.
- Full suite was fully green on 2026-10-31 (7280 pass, ~15 min with `-j 2`); any failure is new.
- `graphify-out/` is a generated knowledge graph; run `graphify update .` after code changes (see root CLAUDE.md).

## Architecture

Feature-first: `lib/features/<feature>/{models,data,ui}` (`@freezed` models → `@riverpod` controllers + repositories → `ConsumerWidget` screens). Cross-cutting code is in `lib/core/`. `lib/features/_shared/` holds module taxonomy and cross-feature providers; `lib/features/shell/` is the app chrome and customization. Features should not import each other (go through core or `_shared`) — the known exception is `core/offline/sync_engine.dart`, which imports the feature repositories it syncs.

### Routing (manifest-driven)
- Source of truth is `lib/core/routing/generated/manifest.yaml` (~217 routes plus a `modules:` section). The custom builder `lib/route_generator.dart` (wired in `build.yaml`, `build_to: source`) turns it into `manifest.dart`. **Regeneration is via `build_runner`, not `flutter pub get`.** Edit the YAML, never `manifest.dart`.
- `app_router.dart`, `screen_factories.dart`, `shell_factory.dart`, `adaptive_shell.dart` consume it. Routes outside shell branches live in `standalone_routes.dart`; every screen route must be under a `primary: true` root or registered there (`test/routing/shell_navigation_test.dart` and `route_reachability_test.dart` enforce it). `test/redesign/route_ids_baseline.txt` pins route ids.
- Chrome flags per route: `show_drawer` / `show_back_button` make the **shell** draw a `GlassTopBar`. A screen that draws its own bar (`shellTopBar(context, ...)`, `GlassFormTopBar` for forms/selection) must set both to `false`, or two bars appear. Keep a top bar in loading/error/empty states. Validator requires both flags on every route.
- Bottom bar (`GlassBottomBar`) shows at tab roots on compact windows only; medium uses a 76 px `DeskSidebar` rail, wide an expanded one. Hidden on `/scan`, `/notifications`.

### Modules and gating
`HoomiModule` (`features/_shared/module_definitions.dart`) is the module taxonomy; ids are persisted by the backend — **append only, never reorder or rename**. Visible modules = core ∪ user-enabled (device-local `enabledModulesControllerProvider`) filtered by the user's permission in the active collection (`permittedModulesProvider`); drawer, More, Home and the route guard read it. Permission names are real backend ones (e.g. `:create`/`:edit`, not `:write`).

### Multi-tenancy
"Collection"/group = tenant. Active group is sent on every request by `GroupHeaderInterceptor` (`X-Tenant`) and WebSocket connect; switching groups must not leave stale providers (user/group-scoped providers should be autoDispose or watch the active group). Other Dio interceptors: auth/refresh, error mapping, logging; `custom_headers.dart` for user-defined headers; optional cert pinning only when a built-in `DEFAULT_BASE_URL` is set. API path constants are split per area in `lib/core/api/*_api_paths.dart`.

### Offline layer (`lib/core/offline/`, Drift `AppDatabase`, schemaVersion 7)
Offline-first writes and cached reads:
- **Reads**: `Cached<Feature>Repository` decorators (mixin `CachedReadDecorator`) wrap network repos with read-through cache in `CachedEntities` and background refresh; some features use network-first with a last-known cache.
- **Writes**: `OutboxController` records mutations durably (FIFO, idempotency key, group/session captured at enqueue). `SyncEngine` flushes the outbox and pulls deltas; `SyncReconciler` merges. Entity `version` + `If-Match` give optimistic concurrency; 409s go to `conflict_*` (record store, resolver, review UI). `pending_sync_*` guard UI against editing rows with unsynced changes; attachment uploads have their own queue/worker.
- Deploy order matters: version/If-Match/idempotency need the backend deployed first.
- Tests need the in-memory DB overrides in `test/helpers/test_database.dart` (`hoomiAppTestOverrides`) because `NetworkBanner` reads the outbox.

### Realtime / background
`lib/core/websocket/` (auto-reconnect + backoff, suspend/resume with app lifecycle) feeds a topic → provider-reload map; features reload on events via a shared helper. `lib/core/events/` is an in-app mutation event bus. `lib/background/background_tasks.dart` runs Workmanager periodic work (24 h notification sync) with no UI-layer code.

### Glass design system and shell customization
- Screens are built on `GlassScreen` + glass rows/cards/sheets from `lib/core/widgets/glass/` (import `glass.dart`), never raw Material cards. Tokens: `context.glass` (`HoomiGlass`, `lib/core/theme/hoomi_glass.dart`); appearance axes (accent hue, blur, card style, radius, text size, bar style, density) in `appearance_notifier.dart`. Gallery route: `glass_gallery_screen.dart`.
- Glass fills (`GlassSurface`, sheet/dialog frames) wrap content in `GlassInk` (transparent Material) so ListTile ink paints above the fill; Flutter 3.47 asserts on a ListTile under a coloured DecoratedBox. Custom sheets with a coloured `Container` background must use `Material(color:, borderRadius:)` instead.
- **Blur budget**: wrap long lists/grids of glass cards in `GlassBlurBudget(itemCount: ...)`; past `kGlassBlurBudget` (24) cards drop per-card blur. Group blurs with `BackdropGroup`.
- `ShellLayout` (`features/shell/models/shell_layout.dart`) = per-user bottom-bar shortcuts (max 3), sidebar pins/order/hidden, Home blocks. Persisted in SharedPreferences `shell_layout_v1` and mirrored best-effort to server `preferences.dashboard_layout['shell_v1']`; newer copy wins. Per user, not per collection. Home widgets live in `features/dashboard/home/` (`home_widget_registry.dart`, `kHomeExtraWidgetIds`).

### Config, auth, payments
- Build config is `--dart-define` (use `--dart-define-from-file=configs/env.props`); all keys are read in `lib/core/env.dart` (`DEFAULT_BASE_URL`, `PINNED_CERT_SHA256`, `APP_ENV`, `SENTRY_DSN`, `ENABLE_ANALYTICS/CRASH_REPORTING/PUSH/SUPPORT_PAGE`, `DEV_UNLOCK_ALL`, ...). Sentry and Analytics are per-user opt-in. CI writes `env.props` from the `ENV_PROPS` secret.
- Auth: email/password, 2FA, social/OIDC login (`data/social_login.dart`), optional biometric unlock; tokens in `flutter_secure_storage`; state machine in `features/auth/auth_controller.dart`.
- `Env.paymentsEnabled` is a `const false`, so subscription gating currently always grants access; IAP code exists but is dormant.

### Localization
ARB files `lib/l10n/app_{en,ar,de}.arb` (en is the template, `l10n.yaml`); add keys to all three, regenerate, use `AppLocalizations.of(context)!.key`. Arabic means RTL — `test/redesign/rtl_layout_test.dart` and `test/a11y/` cover layout.

## Testing notes
- Unit/widget tests override providers with `ProviderContainer`/`ProviderScope` overrides. Helpers in `test/helpers/` (`shell_route_harness`, `screen_matrix`, `glass_scroll`, `fake_network_image_http`, `still_background`). SharedPreferences needs `setMockInitialValues` first.
- Top/bottom bars overlay content, so taps on scrolled widgets need `ensureCentered` from `test/helpers/glass_scroll.dart`.
- `test/integration/` hits a live server round trip; `integration_test/` runs on Linux desktop in CI (`continue-on-error`).
- `.planning/` (ROADMAP, STATE, BACKEND-* handoffs) tracks phases and backend gaps; `docs/` holds design handoffs and plans.


## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

Rules:

- For codebase questions, first run `graphify query "<question>"` when graphify-out/graph.json exists. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).

