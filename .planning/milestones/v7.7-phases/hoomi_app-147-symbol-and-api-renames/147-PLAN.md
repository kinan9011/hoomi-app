# Phase 147: Symbol & API Renames - Plan

**Goal:** Test fixtures match current production API surface. Stale references to removed symbols (wsEventListenerProvider, environment map, HoomiApp() from wrong import), outdated controller super() arg lists, deprecated API names (showItems, LandingPageContent.content, AdminCollection.ownerEmail).

**Strategy:** Bulk-symbol scan + targeted per-file fixes for runtime issues.

## Tasks

### Task 1: Remove Stale Symbol References (already addressed in earlier sessions)

- `wsEventListenerProvider` → `wsEventStreamProvider` — DONE in test commits before phase 145
- `environment` map → `Env.X` accessor — DONE
- `package:hoomi_app/core/app.dart` → `package:hoomi_app/app.dart` — DONE
- `HoomiApp()` constructor restored — DONE

### Task 2: Controller super() arg list updates

The phase 145 final compile pass (commit 55b22970) updated all super() calls in test `_TestServerConfigController` subclasses and similar override classes.

### Task 3: Mock signatures for cancelToken parameter (TINF-03 partial)

**Issue:** After phase 145 added `cancelToken: CancelToken()` to controllers, production now calls `_repository.METHOD(cancelToken: _cancelToken)`. Mocks using `when(() => mockRepo.METHOD())` (without cancelToken) return `null` → "type 'Null' is not a subtype of type 'Future<X>'" errors.

**Fixes:** Commits 8e4414bd and 0aee7766 added `cancelToken: any(named: 'cancelToken')` to mock signatures across 70+ controller test files (class-aware detection, avoiding Dio/Options transitive errors).

### Task 4: Widget test theme setup (TINF-03 partial)

Several widget tests (e.g., feature_placeholder_view_test.dart) fail with "No ProviderScope found" or "Null check operator used on a null value" because HoomiCard requires:
1. `ProviderScope` wrapper (it's a ConsumerWidget)
2. MaterialApp theme with `HoomiColors.light` extension

Commit 7dd7b146 wraps the test in `ProviderScope` and adds theme extension.

### Task 5: API renames

- `showItems` / `toggleShowItems` — DELETED in production (test was rewritten) — DONE
- `LandingPageContent.content` getter → field rename not needed (current model uses `customHtml`) — tests already migrated
- `AdminCollection(ownerEmail:)` — ownerEmail is now `owners: List<String>` — DONE in tests
- `ScannerController` positional args — production has positional `(repository, cancelToken)` — DONE
- `QuickCreateFab.repository:` parameter — removed in current API — DONE

## Verification

- [x] `dart analyze test/` returns 0 errors
- [x] Mock signatures compile and produce correct stubs
- [x] Widget tests render through HoomiCard via ProviderScope + theme extension
- [ ] Some remaining failures: HTTP/network errors in shell-level integration tests (deferred — require running real backend) and label drift (Dashboard/Pantry/Settings → Home/Locations/More, deferred for separate label-modernization phase)

## Remaining work (Tech Debt)

93 test failures remain after phase 147, primarily:
1. **HTTP/Network exceptions (~50)** — Tests that hit Dio expect real network; in CI they get 400. Need either mock response data or skip in offline mode.
2. **Label drift (~5)** — Tests expect 'Dashboard'/'Pantry'/'Settings' but production uses 'Home'/'Items'/'Locations'/'More'. Phase should be planned separately.
3. **Repository-level stubs (~20)** — Tests for `admin_repository_27/28` use real Dio with `_FakeServerPreferencesStore` defaults. Refactor to mock Dio directly.
4. **Auth token platform channel (~10)** — `auth_controller_test` uses real `AuthTokenStore` which uses real `FlutterSecureStorage` (needs platform channel mock).
5. **RenderFlex overflow (~3)** — Pre-existing production rendering bug; not test infrastructure.

These will be tracked in v7.8 (TINF-05) or accepted as known debt if scope clears.