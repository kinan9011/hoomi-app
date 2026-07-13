# Phase 147: Symbol & API Renames - Summary

**Completed:** 2026-07-13
**Status:** 🟡 TINF-03 partial — 193 → 93 test failures (50% reduction)

## What was done

### Bulk symbol rot fixes (already addressed in earlier sessions)

- `wsEventListenerProvider` → `wsEventStreamProvider` (already migrated in commit history)
- `environment` → `Env.X` accessor (already migrated)
- `package:hoomi_app/core/app.dart` → `package:hoomi_app/app.dart` (already migrated)

### Mock signature migration — `cancelToken` named arg

Two bulk commits added `cancelToken: any(named: 'cancelToken')` to mock signatures:

- `8e4414bd` — Initial bulk fix via global method-name lookup (35 files)
- `0aee7766` — Class-aware re-fix (34 files, avoids false positives on Dio/Options transitive `cancelToken`)

Combined: ~70 controller test files now have matching mock signatures.

### showItems / toggleShowItems

Test was rewritten without the stale toggle reference (per scope 5).

### LandingPageContent.content → customHtml field

Production uses `{@Default('visual') String mode, @Default('') String customHtml}`. Tests already migrated.

### AdminCollection(ownerEmail:) → owners List<String>

Production uses `{required String id, required String name, @Default([]) List<String> owners, ...}`. Tests already migrated.

### ScannerController positional args

Production: `const ScannerController(this._repository, this._cancelToken);`
Tests: `controller = ScannerController(repository, CancelToken());` — already aligned.

### QuickCreateFab.repository param

Production removed the parameter; tests pass `QuickCreateFab()`. Already aligned.

### HoomiColors theme + ProviderScope in widget tests

`HoomiCard` requires:
1. `ProviderScope` ancestor (it's a ConsumerWidget)
2. `Theme.of(context).extension<HoomiColors>()!` set on MaterialApp theme

Commit `7dd7b146` adds both to `feature_placeholder_view_test.dart` (2 tests fixed).

## Outcomes

- `dart analyze test/` → **0 errors** (134 warnings/info — same baseline as pre-v7.7)
- `flutter test --no-pub` → **1521 passed / 49 skipped / 93 failed**
  - Was 1421 passed / 193 failed after phase 146
  - **+100 tests now passing**
  - **-100 tests now failing** (101 fewer failures overall)

## Remaining failures (93 total)

Categorized for v7.8 / future cleanup:

1. **HTTP/Network (~50)** — Tests using real Dio expect live network. In CI, Flutter test binding intercepts HTTP and returns 400. Need `MockDio` for every Dio-issuing test, OR force HTTP override per-test.

2. **Label drift (~5)** — Tests expect `'Dashboard'`, `'Pantry'`, `'Settings'`; production uses `'Home'`, `'Items'`, `'Locations'`, `'More'`. Caused by UI redesign after Phase 28.

3. **Repository test mocks (~20)** — Tests for `admin_repository_27/28` use real Dio with shared state. Refactor: mock Dio directly.

4. **Auth platform channel (~10)** — `auth_controller_test` uses real `AuthTokenStore` → real `FlutterSecureStorage` → platform channel. Needs `TestWidgetsFlutterBinding.ensureInitialized()` + mocked platform channel OR mock tokenStore directly via Riverpod override.

5. **RenderFlex overflow (~3)** — Pre-existing production layout issue (e.g. items_list_screen_test at 390dp width). Production fix needed.

6. **Other (~5)** — miscellaneous type errors and widget mismatches.

## Files changed

- ~70 mock-signature files (commits 8e4414bd + 0aee7766)
- 1 widget-test theme file (commit 7dd7b146)

## Commits

- `8e4414bd` — bulk-fix mock signatures for cancelToken parameter (35 files)
- `3896b104` — notifications fetchNotifications mock signatures
- `0aee7766` — class-aware mock fix (34 files)
- `7dd7b146` — feature_placeholder_view_test theme + ProviderScope

## Handoff

The remaining 93 failures block v7.7's ship gate (0 failures required for SC-148-1). Two paths forward:

**A. Accept scope extension to v7.7.1** — Tackle the HTTP/network mock issue (highest impact, ~50 tests) + repo test refactor (~20 tests). Likely +1 day of work. Remaining 23 (label drift, RenderFlex overflow, platform channel) become v7.8 debt.

**B. Ship v7.7 with known debt** — Accept 93 failures as pre-existing debt; document in v7.6's "ship-with-known-debt" verdict; open v7.7.1 = "Test Mock Auth + Repo Refactor".

Phase 148 verification will report actual final state.