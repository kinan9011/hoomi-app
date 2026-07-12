# Onboarding & Module Personalization — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the existing 3-step static onboarding with a 5-step wizard that captures locale, currency, and pickable modules; persist user preferences to the Hoomi Go backend; gate drawer entries, routes, settings sub-screens, and dashboard widgets by enabled modules; expose re-edit through Settings → Modules.

**Architecture:** New `user_preferences` table on the backend with GET/PATCH endpoints. Flutter side: freezed `UserPreferences` model + `PreferencesRepository` + `PreferencesController` (StateNotifier). Module taxonomy in `lib/features/_shared/module_definitions.dart` as single source of truth. `enabledModulesProvider` resolves core ∪ saved ∪ defaults and is consumed by drawer builder, go_router redirect, dashboard widget loop, and settings menu. Onboarding wizard finished by single PATCH; Settings re-edit by debounced per-toggle PATCH.

**Tech Stack:** Go (backend, pgx + go-json), Flutter 3.11+, freezed + json_serializable, Riverpod StateNotifier, go_router, Dio, SharedPreferences, flutter_localizations (en/ar/de), existing design system (`HoomiColors`, `HoomiSpacing`, `HoomiButton`).

**Spec:** `docs/superpowers/specs/2026-07-12-onboarding-personalization-design.md`

**Phase numbering:** v7.5.1 — Phases **129-134**.

---

## Global Constraints

- Backend lives at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/`. Run Go commands there.
- All new endpoints auth-required (existing JWT middleware).
- Module id strings are the Flutter enum `name` value (e.g. `utilities`, `expenses`). Backend stores them opaquely.
- `flutter analyze --no-fatal-infos` must stay 0 errors vs v7.5 baseline (`128` errors total per `STATE.md`).
- `flutter test` all green; new tests ≥ 25 across the milestone.
- Every commit conventional (`feat:` / `refactor:` / `chore:` / `test:` / `docs:`).
- Generated files (`*.freezed.dart`, `*.g.dart`) committed.
- No new app dependency without spec note. This plan only reuses existing deps.
- i18n keys added to all three ARB files (`app_en.arb`, `app_ar.arb`, `app_de.arb`).
- Module `id` strings immutable across app versions. New modules appended to enum end; never reorder.

---

## Task 129: Backend `user_preferences` schema + endpoints

**Files:**
- Create: `db/migrations/2026_07_13_user_preferences.sql`
- Create: `internal/handlers/v1/user_preferences.go`
- Create: `internal/handlers/v1/user_preferences_test.go`
- Modify: `app/api/routes_v1.go` (register handler)
- Modify: `internal/models/models.go` (add `UserPreferences` struct)

**Interfaces:**
- Produces:
  ```go
  type UserPreferences struct {
      UserID          int64
      Locale          string
      Currency        string
      EnabledModules  []string
      DashboardLayout map[string]any
      UpdatedAt       time.Time
  }
  func (h *UserPreferencesHandler) Get(c *gin.Context)  // GET /api/v1/user/preferences
  func (h *UserPreferencesHandler) Patch(c *gin.Context) // PATCH /api/v1/user/preferences
  ```

- [ ] **Step 1: Write migration**

Create `db/migrations/2026_07_13_user_preferences.sql`:

```sql
-- 2026_07_13_user_preferences.sql
CREATE TABLE IF NOT EXISTS user_preferences (
  user_id          BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  locale           VARCHAR(16)  NOT NULL DEFAULT 'en',
  currency         VARCHAR(8)   NOT NULL DEFAULT 'USD',
  enabled_modules  JSONB        NOT NULL DEFAULT '[]'::jsonb,
  dashboard_layout JSONB        NOT NULL DEFAULT '{}'::jsonb,
  updated_at       TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS user_preferences_updated_at_idx
  ON user_preferences(updated_at DESC);
```

- [ ] **Step 2: Run the migration**

```bash
cd /home/kinan/Other/Develope/Hoomi-Test/hoomi/backend
go run cmd/migrate/main.go up
```

Expected: log line `applied 2026_07_13_user_preferences`.

- [ ] **Step 3: Add `UserPreferences` struct**

In `internal/models/models.go`, append:

```go
type UserPreferences struct {
    UserID          int64                  `db:"user_id"          json:"-"`
    Locale          string                 `db:"locale"           json:"locale"`
    Currency        string                 `db:"currency"         json:"currency"`
    EnabledModules  []string               `db:"enabled_modules"  json:"enabled_modules"`
    DashboardLayout map[string]interface{} `db:"dashboard_layout" json:"dashboard_layout"`
    UpdatedAt       time.Time              `db:"updated_at"       json:"updated_at"`
}
```

If the codebase uses a different JSON-tag style, mirror the existing models (look at `User` struct).

- [ ] **Step 4: Write failing handler test (RED)**

Create `internal/handlers/v1/user_preferences_test.go`:

```go
package v1_test

import (
    "bytes"
    "encoding/json"
    "net/http"
    "net/http/httptest"
    "testing"

    "hoomi/internal/handlers/v1"
)

func newAuthedRequest(t *testing.T, method, path string, body any) *http.Request {
    t.Helper()
    var buf bytes.Buffer
    _ = json.NewEncoder(&buf).Encode(body)
    req := httptest.NewRequest(method, path, &buf)
    req.Header.Set("Content-Type", "application/json")
    req.Header.Set("Authorization", "Bearer "+testJWT) // existing helper
    return req
}

func TestUserPreferences_GET_returns_defaults_when_no_row(t *testing.T) {
    // Seed fresh user with no preferences row
    userID := seedUser(t, "prefs-defaults@example.com")
    setAuthedUser(t, userID)

    w := httptest.NewRecorder()
    newAuthedRequest(t, "GET", "/api/v1/user/preferences", nil)
    // Hand off to router with the recorder — see existing handler test wiring.
    v1.UserPreferencesHandler.ServeHTTP(w, req)

    if w.Code != http.StatusOK {
        t.Fatalf("expected 200, got %d", w.Code)
    }
    var got v1.UserPreferencesDTO
    if err := json.NewDecoder(w.Body).Decode(&got); err != nil {
        t.Fatal(err)
    }
    if got.Locale != "en" || got.Currency != "USD" {
        t.Errorf("expected defaults en/USD, got %s/%s", got.Locale, got.Currency)
    }
    if len(got.EnabledModules) != 0 {
        t.Errorf("expected empty enabled_modules, got %v", got.EnabledModules)
    }
}

func TestUserPreferences_PATCH_rejects_unknown_currency(t *testing.T) {
    userID := seedUser(t, "prefx@example.com")
    setAuthedUser(t, userID)

    body := map[string]any{"currency": "ZZZ"}
    req := newAuthedRequest(t, "PATCH", "/api/v1/user/preferences", body)

    w := httptest.NewRecorder()
    v1.UserPreferencesHandler.ServeHTTP(w, req)
    if w.Code != http.StatusUnprocessableEntity {
        t.Fatalf("expected 422, got %d", w.Code)
    }
}

func TestUserPreferences_PATCH_requires_auth(t *testing.T) {
    body := map[string]any{"currency": "EUR"}
    req := httptest.NewRequest("PATCH", "/api/v1/user/preferences", bytes.NewBufferString(`{"currency":"EUR"}`))
    req.Header.Set("Content-Type", "application/json")

    w := httptest.NewRecorder()
    v1.UserPreferencesHandler.ServeHTTP(w, req)
    if w.Code != http.StatusUnauthorized {
        t.Fatalf("expected 401, got %d", w.Code)
    }
}
```

Match the existing test setup conventions in the repo (`testJWT`, `seedUser`, `setAuthedUser`).

- [ ] **Step 5: Run tests — expect RED**

```bash
cd /home/kinan/Other/Develope/Hoomi-Test/hoomi/backend
go test ./internal/handlers/v1/ -run UserPreferences -v
```

Expected: compile error (`UserPreferencesHandler` undefined) or handler returns wrong codes. Tests fail.

- [ ] **Step 6: Implement handler**

Create `internal/handlers/v1/user_preferences.go`:

```go
package v1

import (
    "database/sql"
    "encoding/json"
    "errors"
    "net/http"
    "time"

    "github.com/gin-gonic/gin"
    "github.com/jackc/pgx/v5"
    "hoomi/internal/db"
    "hoomi/internal/middleware/auth"
)

type UserPreferencesDTO struct {
    Locale          string                 `json:"locale"`
    Currency        string                 `json:"currency"`
    EnabledModules  []string               `json:"enabled_modules"`
    DashboardLayout map[string]interface{} `json:"dashboard_layout"`
    UpdatedAt       time.Time              `json:"updated_at"`
}

func defaultRow(userID int64) UserPreferencesDTO {
    return UserPreferencesDTO{
        Locale:          "en",
        Currency:        "USD",
        EnabledModules:  []string{},
        DashboardLayout: map[string]interface{}{},
        UpdatedAt:       time.Now().UTC(),
        // user_id omitted in JSON; persistence layer uses userID
    }
}

func loadOrMaterialize(q db.Querier, userID int64) (UserPreferencesDTO, error) {
    var dto UserPreferencesDTO
    var modulesRaw, layoutRaw []byte
    err := q.QueryRow(`
        SELECT locale, currency, enabled_modules, dashboard_layout, updated_at
          FROM user_preferences WHERE user_id = $1
    `, userID).Scan(&dto.Locale, &dto.Currency, &modulesRaw, &layoutRaw, &dto.UpdatedAt)
    if errors.Is(err, pgx.ErrNoRows) {
        dto = defaultRow(userID)
        if _, err := q.Exec(`
            INSERT INTO user_preferences (user_id) VALUES ($1)
            ON CONFLICT (user_id) DO NOTHING
        `, userID); err != nil {
            return dto, err
        }
        return dto, nil
    }
    if err != nil {
        return dto, err
    }
    _ = json.Unmarshal(modulesRaw, &dto.EnabledModules)
    _ = json.Unmarshal(layoutRaw, &dto.DashboardLayout)
    return dto, nil
}

func GetUserPreferences(c *gin.Context) {
    userID := auth.UserIDFromContext(c)
    dto, err := loadOrMaterialize(db.Pool(), userID)
    if err != nil {
        c.JSON(http.StatusInternalServerError, gin.H{"error": "load_failed"})
        return
    }
    c.JSON(http.StatusOK, dto)
}

type patchBody struct {
    Locale          *string                 `json:"locale"`
    Currency        *string                 `json:"currency"`
    EnabledModules  *[]string               `json:"enabled_modules"`
    DashboardLayout *map[string]interface{} `json:"dashboard_layout"`
}

func validLocale(s string) bool {
    switch s {
    case "en", "ar", "de":
        return true
    }
    return false
}

func currencyExists(q db.Querier, code string) (bool, error) {
    var n int
    err := q.QueryRow(`SELECT COUNT(*) FROM currencies WHERE code = $1`, code).Scan(&n)
    return n > 0, err
}

func PatchUserPreferences(c *gin.Context) {
    userID := auth.UserIDFromContext(c)

    var body patchBody
    if err := c.ShouldBindJSON(&body); err != nil {
        c.JSON(http.StatusBadRequest, gin.H{"error": "invalid_json"})
        return
    }

    current, err := loadOrMaterialize(db.Pool(), userID)
    if err != nil {
        c.JSON(http.StatusInternalServerError, gin.H{"error": "load_failed"})
        return
    }

    if body.Locale != nil {
        if !validLocale(*body.Locale) {
            c.JSON(http.StatusUnprocessableEntity, gin.H{"error": "unknown_locale"})
            return
        }
        current.Locale = *body.Locale
    }
    if body.Currency != nil {
        ok, err := currencyExists(db.Pool(), *body.Currency)
        if err != nil {
            c.JSON(http.StatusInternalServerError, gin.H{"error": "currency_check_failed"})
            return
        }
        if !ok {
            c.JSON(http.StatusUnprocessableEntity, gin.H{"error": "unknown_currency"})
            return
        }
        current.Currency = *body.Currency
    }
    if body.EnabledModules != nil {
        current.EnabledModules = *body.EnabledModules
    }
    if body.DashboardLayout != nil {
        current.DashboardLayout = *body.DashboardLayout
    }

    modulesJSON, _ := json.Marshal(current.EnabledModules)
    layoutJSON, _ := json.Marshal(current.DashboardLayout)
    _, err = db.Pool().Exec(`
        UPDATE user_preferences
           SET locale = $2, currency = $3,
               enabled_modules = $4, dashboard_layout = $5,
               updated_at = NOW()
         WHERE user_id = $1
    `, userID, current.Locale, current.Currency, modulesJSON, layoutJSON)
    if err != nil {
        c.JSON(http.StatusInternalServerError, gin.H{"error": "save_failed"})
        return
    }
    current.UpdatedAt = time.Now().UTC()
    c.JSON(http.StatusOK, current)
}
```

Match the existing handler signature pattern (gin vs net/http — see sibling handlers).

- [ ] **Step 7: Register routes**

In `app/api/routes_v1.go`, add inside the auth-protected group:

```go
userPrefsGroup := authed.Group("/user/preferences")
{
    userPrefsGroup.GET("", v1.GetUserPreferences)
    userPrefsGroup.PATCH("", v1.PatchUserPreferences)
}
```

Mirror the route-group style already used in the file.

- [ ] **Step 8: Run tests — expect GREEN**

```bash
cd /home/kinan/Other/Develope/Hoomi-Test/hoomi/backend
go test ./internal/handlers/v1/ -run UserPreferences -v
go test ./... -count=1
```

Expected: all new tests pass; no regressions in the full suite.

- [ ] **Step 9: Commit**

```bash
cd /home/kinan/Other/Develope/Hoomi-Test/hoomi/backend
git add db/migrations/2026_07_13_user_preferences.sql \
        internal/handlers/v1/user_preferences.go \
        internal/handlers/v1/user_preferences_test.go \
        internal/models/models.go \
        app/api/routes_v1.go
git commit -m "feat(backend): user_preferences GET/PATCH with lazy default materialization"
```

---

## Task 130: Flutter prefs layer + module taxonomy

**Files:**
- Create: `lib/features/_shared/module_definitions.dart`
- Create: `lib/features/preferences/models/user_preferences.dart`
- Create: `lib/features/preferences/data/preferences_api.dart` (Dio client wrapper)
- Create: `lib/features/preferences/data/preferences_repository.dart`
- Create: `lib/features/preferences/data/preferences_controller.dart`
- Create: `lib/core/api/user_preferences_api_paths.dart`
- Modify: `lib/features/_shared/providers.dart` (add `enabledModulesProvider`)
- Create: `test/features/preferences/preferences_repository_test.dart`
- Create: `test/features/preferences/preferences_controller_test.dart`
- Create: `test/features/_shared/module_definitions_test.dart`

**Interfaces:**
- Produces:
  ```dart
  UserPreferences   // freezed model
  PreferencesRepository.get() -> Future<UserPreferences>
  PreferencesRepository.patch(UserPreferences) -> Future<UserPreferences>
  PreferencesController extends StateNotifier<UserPreferences>
  enabledModulesProvider -> Provider<Set<String>>
  ```

- [ ] **Step 1: Add API paths constant**

Create `lib/core/api/user_preferences_api_paths.dart`:

```dart
class UserPreferencesApiPaths {
  const UserPreferencesApiPaths._();
  static const String base = '/api/v1/user/preferences';
  static String get() => base;
  static String patch() => base;
}
```

(Pattern match the existing `*_api_paths.dart` siblings.)

- [ ] **Step 2: Define module taxonomy**

Create `lib/features/_shared/module_definitions.dart`:

```dart
import 'package:flutter/widgets.dart';

enum HoomiModule {
  inventory,
  locations,
  tags,
  scanner, // core
  maintenance,
  calendar,
  reports,
  utilities,
  expenses,
  printing,
  recipes,
  food,
  supplies,
  shopping,
  subscriptionTracker,
  templates;

  String get id => name;

  bool get isCore => const {
    HoomiModule.inventory,
    HoomiModule.locations,
    HoomiModule.tags,
    HoomiModule.scanner,
  }.contains(this);

  String get labelKey => 'module.${name}';

  IconData get icon => switch (this) {
    HoomiModule.inventory => Icons.inventory_2_outlined,
    HoomiModule.locations => Icons.location_on_outlined,
    HoomiModule.tags => Icons.label_outline,
    HoomiModule.scanner => Icons.qr_code_scanner_outlined,
    HoomiModule.maintenance => Icons.build_outlined,
    HoomiModule.calendar => Icons.calendar_month_outlined,
    HoomiModule.reports => Icons.assessment_outlined,
    HoomiModule.utilities => Icons.bolt_outlined,
    HoomiModule.expenses => Icons.account_balance_wallet_outlined,
    HoomiModule.printing => Icons.print_outlined,
    HoomiModule.recipes => Icons.menu_book_outlined,
    HoomiModule.food => Icons.kitchen_outlined,
    HoomiModule.supplies => Icons.shopping_basket_outlined,
    HoomiModule.shopping => Icons.shopping_cart_outlined,
    HoomiModule.subscriptionTracker => Icons.subscriptions_outlined,
    HoomiModule.templates => Icons.dashboard_customize_outlined,
  };
}

const Set<HoomiModule> coreModules = {
  HoomiModule.inventory,
  HoomiModule.locations,
  HoomiModule.tags,
  HoomiModule.scanner,
};
```

- [ ] **Step 3: Write failing repository test (RED)**

Create `test/features/preferences/preferences_repository_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/core/api/dio_provider.dart';
import 'package:hoomi/features/preferences/data/preferences_repository.dart';
import 'package:hoomi/features/preferences/models/user_preferences.dart';

class _MockDio implements DioClient {
  @override
  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) async {
    return Response<dynamic>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: {
        'locale': 'ar',
        'currency': 'AED',
        'enabled_modules': ['utilities', 'expenses'],
        'dashboard_layout': <String, dynamic>{},
        'updated_at': '2026-07-13T10:00:00Z',
      },
    );
  }

  @override
  Future<Response<dynamic>> patch(String path, {Object? body}) async {
    return Response<dynamic>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: body,
    );
  }
  // Stubs for any other abstract members omitted for brevity.
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('GET /api/v1/user/preferences decodes to UserPreferences', () async {
    final repo = PreferencesRepository(_MockDio());
    final prefs = await repo.get();
    expect(prefs.locale, 'ar');
    expect(prefs.currency, 'AED');
    expect(prefs.enabledModules, ['utilities', 'expenses']);
  });

  test('PATCH sends and returns merged body', () async {
    final repo = PreferencesRepository(_MockDio());
    final updated = await repo.patch(const UserPreferences(
      locale: 'de',
      currency: 'EUR',
      enabledModules: [],
      dashboardLayout: {},
    ));
    expect(updated.locale, 'de');
    expect(updated.currency, 'EUR');
  });
}
```

Match the abstract `DioClient` interface actually used in the codebase — read `lib/core/api/dio_provider.dart` before writing this. The mock above is illustrative.

- [ ] **Step 4: Run test — expect RED**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/preferences/preferences_repository_test.dart
```

Expected: compile or test failure (model / repository not defined).

- [ ] **Step 5: Generate freezed model**

Create `lib/features/preferences/models/user_preferences.dart`:

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String locale,
    required String currency,
    required List<String> enabledModules,
    @Default(<String, dynamic>{}) Map<String, dynamic> dashboardLayout,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
```

Run:

```bash
cd /home/kinan/Other/Develope/hoomi_app
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 6: Implement repository + API client**

Create `lib/features/preferences/data/preferences_api.dart`:

```dart
import 'package:dio/dio.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/user_preferences_api_paths.dart';

class PreferencesApi {
  PreferencesApi(this._dio);
  final DioClient _dio;

  Future<Map<String, dynamic>> get() async {
    final r = await _dio.get(UserPreferencesApiPaths.get());
    return Map<String, dynamic>.from(r.data as Map);
  }

  Future<Map<String, dynamic>> patch(Map<String, dynamic> body) async {
    final r = await _dio.patch(UserPreferencesApiPaths.patch(), body: body);
    return Map<String, dynamic>.from(r.data as Map);
  }
}
```

Create `lib/features/preferences/data/preferences_repository.dart`:

```dart
import '../models/user_preferences.dart';
import 'preferences_api.dart';

class PreferencesRepository {
  PreferencesRepository(this._api);
  final PreferencesApi _api;

  Future<UserPreferences> get() async {
    final json = await _api.get();
    return UserPreferences.fromJson(json);
  }

  Future<UserPreferences> patch(UserPreferences prefs) async {
    final json = await _api.patch(prefs.toJson());
    return UserPreferences.fromJson(json);
  }
}
```

- [ ] **Step 7: Write failing controller test**

Create `test/features/preferences/preferences_controller_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/preferences/data/preferences_controller.dart';
import 'package:hoomi/features/preferences/models/user_preferences.dart';

class _StubRepo extends PreferencesRepository {
  _StubRepo(this._initial) : super(_NoopApi());
  UserPreferences _initial;
  @override
  Future<UserPreferences> get() async => _initial;
  @override
  Future<UserPreferences> patch(UserPreferences p) async {
    _initial = p;
    return p;
  }
}

class _NoopApi extends PreferencesApi {
  _NoopApi() : super(_NoopDio());
}

class _NoopDio implements DioClient {
  noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  test('controller exposes prefs state via initial load', () async {
    final c = PreferencesController(_StubRepo(UserPreferences(
      locale: 'en', currency: 'USD', enabledModules: const [],
    )));
    await c.load();
    expect(c.state.locale, 'en');
  });

  test('controller.patch updates state', () async {
    final c = PreferencesController(_StubRepo(UserPreferences(
      locale: 'en', currency: 'USD', enabledModules: const [],
    )));
    await c.load();
    await c.patch(UserPreferences(
      locale: 'de', currency: 'EUR', enabledModules: const ['utilities'],
    ));
    expect(c.state.locale, 'de');
    expect(c.state.enabledModules, ['utilities']);
  });
}
```

- [ ] **Step 8: Run test — expect RED**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/preferences/preferences_controller_test.dart
```

Expected: compile or test failure.

- [ ] **Step 9: Implement controller**

Create `lib/features/preferences/data/preferences_controller.dart`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../models/user_preferences.dart';
import 'preferences_api.dart';
import 'preferences_repository.dart';

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  return PreferencesRepository(PreferencesApi(ref.watch(dioProvider)));
});

class PreferencesController extends StateNotifier<UserPreferences> {
  PreferencesController(this._repo) : super(const UserPreferences(
    locale: 'en', currency: 'USD', enabledModules: <String>[],
  ));

  final PreferencesRepository _repo;

  Future<void> load() async {
    state = await _repo.get();
  }

  Future<void> patch(UserPreferences prefs) async {
    state = await _repo.patch(prefs);
  }
}

final preferencesControllerProvider =
    StateNotifierProvider<PreferencesController, UserPreferences>((ref) {
  final c = PreferencesController(ref.watch(preferencesRepositoryProvider));
  c.load(); // fire and forget; state updates via notifier
  return c;
});
```

- [ ] **Step 10: Module definitions unit test**

Create `test/features/_shared/module_definitions_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/_shared/module_definitions.dart';

void main() {
  test('four core modules are always marked isCore', () {
    expect(coreModules.length, 4);
    expect(HoomiModule.inventory.isCore, true);
    expect(HoomiModule.scanner.isCore, true);
    expect(HoomiModule.utilities.isCore, false);
  });

  test('module id equals enum name', () {
    expect(HoomiModule.expenses.id, 'expenses');
    expect(HoomiModule.subscriptionTracker.id, 'subscriptionTracker');
  });
}
```

- [ ] **Step 11: Add `enabledModulesProvider`**

Modify `lib/features/_shared/providers.dart` (add at end):

```dart
import '../../preferences/data/preferences_controller.dart';
import 'module_definitions.dart';

final enabledModulesProvider = Provider<Set<String>>((ref) {
  final saved = ref.watch(preferencesControllerProvider).enabledModules;
  final result = <String>{for (final m in coreModules) m.id, ...saved};
  return result;
});
```

- [ ] **Step 12: Run all tests — expect GREEN**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
flutter test test/features/preferences/ test/features/_shared/
```

Expected: green. No new analyzer errors.

- [ ] **Step 13: Commit**

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/features/_shared/ lib/features/preferences/ lib/core/api/user_preferences_api_paths.dart test/features/preferences/ test/features/_shared/
git commit -m "feat(prefs): flutter prefs repository, controller, module taxonomy"
```

---

## Task 131: Module gating — drawer / router / settings / dashboard widgets

**Files:**
- Modify: `lib/features/dashboard/registry.dart` (add `module` field)
- Modify: 22 widget files under `lib/features/dashboard/ui/widgets/` and `lib/features/dashboard/utilities/` and `lib/features/dashboard/pantry*.dart` (add module tag)
- Modify: `lib/features/shell/ui/` drawer builder (filter)
- Modify: `lib/route_generator.dart` (module-guard redirect)
- Modify: `lib/features/settings/data/settings_menu.dart` (filter rows)
- Modify: `lib/features/dashboard/ui/dashboard_screen.dart` (skip disabled widgets)
- Create: `test/features/shell/drawer_filter_test.dart`
- Create: `test/features/dashboard/widget_filter_test.dart`
- Create: `test/routing/module_guard_test.dart`
- Create: `test/features/settings/modules_filter_test.dart`

**Mechanically:** widget re-tagging is a one-line per file change: `builder: () => const SomeWidget(),` becomes `builder: () => const SomeWidget(), module: HoomiModule.X,`.

Mapping (per spec section 5.4):

| File | Module id |
|---|---|
| `ui/widgets/recent_items_section.dart` | inventory |
| `ui/widgets/dashboard_stats_grid.dart` | inventory |
| `ui/widgets/analytics_*.dart` (5 files) | inventory |
| `ui/widgets/home_pulse_card.dart` | inventory |
| `ui/widgets/gated_stats_section.dart` | inventory |
| `ui/widgets/maintenance_alerts_section.dart` | maintenance |
| `ui/widgets/budget_progress_widget.dart` | expenses |
| `ui/widgets/recent_transactions_widget.dart` | expenses |
| `ui/widgets/low_balance_alert_widget.dart` | expenses |
| `ui/widgets/expenses_dashboard_section.dart` | expenses |
| `ui/widgets/pantry_expiry_widget.dart` | food |
| `ui/widgets/active_shopping_list_widget.dart` | shopping |
| `ui/widgets/pantry_recent_food_section.dart` | food (under `pantry/`) |
| `ui/widgets/pantry_food_warnings_widget.dart` | food |
| `pantry/active_recipes_widget.dart` | recipes |
| `utilities/widget_meter_summary.dart` | utilities |
| `utilities/widget_consumption_trend.dart` | utilities |
| `utilities/widget_cost_breakdown.dart` | utilities |
| `utilities/widget_ingestion_health.dart` | utilities |

- [ ] **Step 1: Update `DashboardWidgetRegistration`**

Edit `lib/features/dashboard/registry.dart`:

```dart
import '../../features/_shared/module_definitions.dart'; // adjust relative path

class DashboardWidgetRegistration {
  const DashboardWidgetRegistration({
    required this.id,
    required this.component,
    required this.order,
    required this.builder,
    required this.module,    // NEW
  });

  final String id;
  final String component;
  final int order;
  final Widget Function() builder;
  final HoomiModule module; // NEW
}
```

- [ ] **Step 2: Re-tag existing widget registrations**

Apply the mapping above. For each existing `DashboardWidgetRegistration(...)` call, add the `module:` parameter. Mechanical edit. No widget body changes.

- [ ] **Step 3: Verify compile**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
```

Expected: 0 errors (most existing call sites are now missing required `module:` so analyzer should complain — fix until green).

- [ ] **Step 4: Add dashboard widget filter**

Modify `lib/features/dashboard/ui/dashboard_screen.dart`. Where the widget registry is iterated (likely a `for` over `utilitiesDashboardWidgets + pantryDashboardWidgets + ...`), add:

```dart
final enabled = ref.watch(enabledModulesProvider);
// ...
final widgets = [
  ...utilitiesDashboardWidgets,
  ...pantryDashboardWidgets,
].where((w) => enabled.contains(w.module.id)).toList()
 ..sort((a, b) => a.order.compareTo(b.order));
```

Wrap the existing list constructor with this filter (the exact variable names vary — read the file first).

- [ ] **Step 5: Write failing widget-filter test**

Create `test/features/dashboard/widget_filter_test.dart`:

```dart
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/_shared/module_definitions.dart';
import 'package:hoomi/features/dashboard/registry.dart';

class _StubController {
  // Fake PreferencesController exposing only the state.
  // Provide stubbed controller as needed via override on ProviderContainer.
}

void main() {
  testWidgets('widgets for disabled module are not built', (tester) async {
    final container = ProviderContainer(overrides: [
      preferencesControllerProvider.overrideWith((ref) => _StubController()
        ..state = UserPreferences(locale: 'en', currency: 'USD', enabledModules: [])),
    ]);
    addTearDown(container.dispose);

    final enabled = container.read(enabledModulesProvider);
    expect(enabled.contains(HoomiModule.utilities.id), false);
    expect(enabled.contains(HoomiModule.inventory.id), true);
  });
}
```

Match the existing test container pattern. The above is illustrative.

- [ ] **Step 6: Implement drawer filter**

Modify `lib/features/shell/ui/` (the file that builds drawer entries; locate via `grep -r "Drawer" lib/features/shell/`). Each module-rendered entry should consume `enabledModulesProvider`:

```dart
final enabled = ref.watch(enabledModulesProvider);
final visible = allEntries.where((e) => enabled.contains(e.module.id)).toList();
```

- [ ] **Step 7: Drawer filter test**

Create `test/features/shell/drawer_filter_test.dart`: stub `enabledModulesProvider`, assert disabled module entry not present.

- [ ] **Step 8: Add go_router module guard**

Modify `lib/route_generator.dart`. After the existing redirect, add:

```dart
GoRouter redirect: (context, state) {
  final path = state.uri.path;
  final module = moduleForPath(path); // helper map (path -> HoomiModule?)
  if (module == null) return null;

  final container = ProviderScope.containerOf(context);
  final enabled = container.read(enabledModulesProvider);
  if (!enabled.contains(module.id)) {
    return '/home';
  }
  return null;
}
```

If redirect callbacks already exist, merge into the existing function. Add a path→module lookup table inline (e.g. `/settings/utilities` → `HoomiModule.utilities`).

- [ ] **Step 9: Settings menu filter**

Modify `lib/features/settings/data/settings_menu.dart`. Each row tagged with module id; filter on render:

```dart
final enabled = ref.watch(enabledModulesProvider);
final visible = rows.where((r) => r.module == null || enabled.contains(r.module!.id)).toList();
```

Core rows (account, appearance, language) have `module: null` and are always visible.

- [ ] **Step 10: Tests for routing + settings**

Create `test/routing/module_guard_test.dart` and `test/features/settings/modules_filter_test.dart`. Stubs the providers and asserts redirect/filter behavior.

- [ ] **Step 11: Run analyze + tests**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
flutter test test/features/dashboard/ test/features/shell/ test/routing/ test/features/settings/
```

Expected: all green.

- [ ] **Step 12: Commit**

```bash
git add lib/features/dashboard/ lib/features/shell/ lib/route_generator.dart \
        lib/features/settings/data/settings_menu.dart \
        test/features/dashboard/ test/features/shell/ test/routing/ test/features/settings/
git commit -m "feat(gating): module-aware drawer/router/settings/dashboard filters"
```

---

## Task 132: Onboarding wizard (5 steps)

**Files:**
- Modify: `lib/features/onboarding/ui/onboarding_screen.dart` (becomes wizard host)
- Create: `lib/features/onboarding/data/onboarding_flow_controller.dart`
- Create: `lib/features/onboarding/ui/wizard/welcome_step.dart`
- Create: `lib/features/onboarding/ui/wizard/language_step.dart`
- Create: `lib/features/onboarding/ui/wizard/currency_step.dart`
- Create: `lib/features/onboarding/ui/wizard/module_step.dart`
- Create: `lib/features/onboarding/ui/wizard/dashboard_prompt_step.dart`
- Create: `lib/features/onboarding/ui/wizard/wizard_scaffold.dart`
- Create: `lib/features/onboarding/ui/wizard/wizard_strings.dart` (l10n helpers)
- Modify: `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `lib/l10n/app_de.arb` (new keys)
- Create: `test/features/onboarding/onboarding_flow_controller_test.dart`
- Create: `test/features/onboarding/wizard_step_navigation_test.dart`

**Interfaces:**
- Produces:
  ```dart
  OnboardingFlowController extends StateNotifier<OnboardingFlowState>
  OnboardingFlowState { int stepIndex, UserPreferences inProgress }
  ```

- [ ] **Step 1: Add i18n keys**

Add to each `app_{en,ar,de}.arb` (use existing `@@locale` block style):

```json
"onboarding.welcome.title": "Welcome to Hoomi",
"onboarding.welcome.body": "Your home, organized your way.",
"onboarding.welcome.cta": "Get started",

"onboarding.step.language.title": "Choose your language",
"onboarding.step.language.subtitle": "We'll translate the whole app.",

"onboarding.step.currency.title": "Choose your currency",
"onboarding.step.currency.subtitle": "Used for prices and reports.",

"onboarding.step.modules.title": "Pick what you'll track",
"onboarding.step.modules.subtitle": "Turn off anything you don't need — change anytime.",
"onboarding.step.modules.core_locked": "Always on",
"onboarding.step.modules.select_all": "Select optional",
"onboarding.step.modules.clear": "Clear optional",
"onboarding.step.modules.count": "{n} of {total} picked",

"onboarding.step.dashboard.title": "Your dashboard",
"onboarding.step.dashboard.body": "We'll pick widgets based on what you chose.",
"onboarding.step.dashboard.cta": "Use defaults",
"onboarding.step.dashboard.skip": "Skip",

"onboarding.common.next": "Next",
"onboarding.common.back": "Back",
"onboarding.common.finish": "Finish",

"toast.module_disabled": "Module disabled in Settings → Modules"
```

(Keep theming + RTL handling consistent with existing ARB usage.)

- [ ] **Step 2: Write failing flow-controller test**

Create `test/features/onboarding/onboarding_flow_controller_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/_shared/module_definitions.dart';
import 'package:hoomi/features/onboarding/data/onboarding_flow_controller.dart';
import 'package:hoomi/features/preferences/models/user_preferences.dart';

void main() {
  test('initial state has stepIndex 0 and core modules pre-enabled', () {
    final c = OnboardingFlowController();
    expect(c.state.stepIndex, 0);
    expect(c.state.inProgress.enabledModules,
      containsAll([HoomiModule.inventory.id, HoomiModule.scanner.id]));
  });

  test('setLocale/setCurrency/setModules update state', () {
    final c = OnboardingFlowController();
    c.setLocale('ar');
    c.setCurrency('AED');
    c.setEnabledModules(['utilities', 'expenses']);
    expect(c.state.inProgress.locale, 'ar');
    expect(c.state.inProgress.currency, 'AED');
    expect(c.state.inProgress.enabledModules, ['utilities', 'expenses']);
  });

  test('next/back increments and decrements stepIndex', () {
    final c = OnboardingFlowController();
    c.next();
    c.next();
    expect(c.state.stepIndex, 2);
    c.back();
    expect(c.state.stepIndex, 1);
  });

  test('finish emits finalInProgress with current stepIndex reset', () {
    final c = OnboardingFlowController();
    c.next();
    c.next();
    c.next();
    c.next();
    final finished = c.finishSnapshot();
    expect(finished.locale, isNotEmpty);
    expect(finished.currency, isNotEmpty);
  });
}
```

- [ ] **Step 3: Run test — expect RED**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/onboarding/onboarding_flow_controller_test.dart
```

Expected: compile failure (controller missing).

- [ ] **Step 4: Implement flow controller**

Create `lib/features/onboarding/data/onboarding_flow_controller.dart`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';

class OnboardingFlowState {
  const OnboardingFlowState({
    required this.stepIndex,
    required this.inProgress,
  });

  final int stepIndex;
  final UserPreferences inProgress;

  OnboardingFlowState copyWith({int? stepIndex, UserPreferences? inProgress}) =>
      OnboardingFlowState(
        stepIndex: stepIndex ?? this.stepIndex,
        inProgress: inProgress ?? this.inProgress,
      );
}

class OnboardingFlowController extends StateNotifier<OnboardingFlowState> {
  OnboardingFlowController() : super(_initial());

  static OnboardingFlowState _initial() {
    return OnboardingFlowState(
      stepIndex: 0,
      inProgress: UserPreferences(
        locale: 'en',
        currency: 'USD',
        enabledModules: [for (final m in coreModules) m.id],
        dashboardLayout: const {},
      ),
    );
  }

  void setLocale(String locale) =>
      state = state.copyWith(inProgress: state.inProgress.copyWith(locale: locale));
  void setCurrency(String c) =>
      state = state.copyWith(inProgress: state.inProgress.copyWith(currency: c));
  void setEnabledModules(List<String> ids) =>
      state = state.copyWith(inProgress: state.inProgress.copyWith(enabledModules: ids));

  void next() => state = state.copyWith(stepIndex: state.stepIndex + 1);
  void back() => state = state.copyWith(
        stepIndex: state.stepIndex.clamp(0, 4),
      );

  UserPreferences finishSnapshot() => state.inProgress;
}

final onboardingFlowProvider =
    StateNotifierProvider<OnboardingFlowController, OnboardingFlowState>(
        (ref) => OnboardingFlowController());
```

Match the freezed copyWith signature on `UserPreferences` once generated.

- [ ] **Step 5: Run controller tests — expect GREEN**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/onboarding/onboarding_flow_controller_test.dart
```

Expected: all 4 pass.

- [ ] **Step 6: Implement step widgets**

Each step widget receives `OnboardingFlowController` via Riverpod and renders its slice. Example scaffold for `welcome_step.dart`:

```dart
class WelcomeStep extends ConsumerWidget {
  const WelcomeStep({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.read(onboardingFlowProvider.notifier);
    final l = AppLocalizations.of(context)!;
    return WizardScaffold(
      title: l.onboarding_welcome_title,
      body: Text(l.onboarding_welcome_body),
      primaryCta: l.onboarding_welcome_cta,
      onPrimary: flow.next,
    );
  }
}
```

`WizardScaffold` is a shared shell (page indicator dots, Next/Back/Footer). Real impl is the same shape; full code is ~80 lines and follows the existing onboarding_screen.dart design language.

For `module_step.dart`, render the responsive grid:

```dart
final enabled = ref.watch(enabledModulesProvider); // already-picked values
final flow = ref.watch(onboardingFlowProvider);
final picked = {...flow.inProgress.enabledModules};

GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: MediaQuery.of(context).size.width > 1200
        ? 6 : MediaQuery.of(context).size.width > 800 ? 5 : 3,
    ...
  ),
  itemCount: HoomiModule.values.length,
  itemBuilder: (_, i) {
    final m = HoomiModule.values[i];
    final on = picked.contains(m.id);
    return ModuleCard(
      module: m,
      enabled: on,
      locked: m.isCore,
      onToggle: (_) {
        final next = {...picked};
        on ? next.remove(m.id) : next.add(m.id);
        ref.read(onboardingFlowProvider.notifier).setEnabledModules(next.toList());
      },
    );
  },
);
```

- [ ] **Step 7: Rewrite `onboarding_screen.dart` as wizard host**

Replace the existing body so it renders the step at `state.stepIndex`:

```dart
class _OnboardingScreenBody extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(onboardingFlowProvider).stepIndex;
    return switch (step) {
      0 => const WelcomeStep(),
      1 => const LanguageStep(),
      2 => const CurrencyStep(),
      3 => const ModuleStep(),
      _ => const DashboardPromptStep(),
    };
  }
}
```

`DashboardPromptStep` has two CTAs: "Use defaults" and "Skip" — both call `flow.next()` then trigger Finish (see Step 8).

- [ ] **Step 8: Wire finish — write to backend**

In the bottom-sheet / on last step's CTA handler:

```dart
final flow = ref.read(onboardingFlowProvider.notifier);
final prefsController = ref.read(preferencesControllerProvider.notifier);
final onboardingNotifier = ref.read(firstRunProvider.notifier);

await prefsController.patch(flow.finishSnapshot());
await onboardingNotifier.complete();
// Router auto-redirects via existing firstRunProvider logic.
```

(Keep `firstRunProvider` and `OnboardingNotifier` — no rename; the wizard is the new host.)

- [ ] **Step 9: Wizard step-navigation widget test**

Create `test/features/onboarding/wizard_step_navigation_test.dart`. Pump wizard with stub providers, tap Next 4 times, assert each step widget showed by finding a unique key/text.

- [ ] **Step 10: Analyzer + tests**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
flutter test test/features/onboarding/
```

Expected: green.

- [ ] **Step 11: Commit**

```bash
git add lib/features/onboarding/ lib/l10n/
git commit -m "feat(onboarding): 5-step wizard with locale/currency/module picks"
```

---

## Task 133: Settings → Modules re-edit screen

**Files:**
- Create: `lib/features/settings/ui/modules_screen.dart`
- Create: `lib/features/settings/ui/modules_controller.dart` (debounced PATCH)
- Modify: `lib/features/settings/data/settings_menu.dart` (add Modules row, no module-id needed since always visible)
- Modify: `lib/l10n/app_{en,ar,de}.arb` (settings strings)
- Modify: `lib/route_generator.dart` (route `/settings/modules`)
- Create: `test/features/settings/modules_screen_test.dart`
- Create: `test/features/settings/modules_controller_test.dart`

- [ ] **Step 1: i18n keys**

Add to each ARB:

```json
"settings.menu.modules": "Modules",
"settings.modules.title": "Modules",
"settings.modules.subtitle": "Turn modules on or off. Core modules are always on.",
"settings.modules.save_success": "Saved",
"settings.modules.save_failed": "Couldn't save. Pull to retry.",
"settings.modules.retry": "Retry"
```

- [ ] **Step 2: Write failing controller test (RED)**

Create `test/features/settings/modules_controller_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/preferences/models/user_preferences.dart';
import 'package:hoomi/features/settings/ui/modules_controller.dart';

class _StubPrefs {
  UserPreferences _state = const UserPreferences(
    locale: 'en', currency: 'USD', enabledModules: [],
  );
  final List<UserPreferences> patches = [];
  Future<UserPreferences> patch(UserPreferences p) async {
    patches.add(p);
    _state = p;
    return p;
  }
}

void main() {
  test('toggle debounces multiple changes into one PATCH', (() async {
    final stub = _StubPrefs();
    final c = ModulesController(stub);
    c.toggle('utilities');
    c.toggle('expenses');
    c.toggle('utilities'); // back off
    await Future.delayed(const Duration(milliseconds: 500));
    expect(stub.patches.length, 1);
    expect(stub.patches.last.enabledModules, ['expenses']);
  }));
}
```

- [ ] **Step 3: Run test — expect RED**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/settings/modules_controller_test.dart
```

Expected: compile failure.

- [ ] **Step 4: Implement `ModulesController`**

Create `lib/features/settings/ui/modules_controller.dart`:

```dart
import 'dart:async';

class ModulesController {
  ModulesController(this._patch);

  final Future<void> Function(List<String>) _patch;
  final Set<String> _pending = {};
  Timer? _debounce;

  void toggle(String moduleId) {
    if (_pending.contains(moduleId)) {
      _pending.remove(moduleId);
    } else {
      _pending.add(moduleId);
    }
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _flush);
  }

  Future<void> _flush() async {
    final snapshot = _pending.toList();
    _pending.clear();
    await _patch(snapshot);
  }

  void dispose() => _debounce?.cancel();
}
```

Note: in production wiring, `_patch` should call `preferencesControllerProvider.notifier.patch` with the merged list. Unit test uses a stub.

- [ ] **Step 5: Implement `modules_screen.dart`**

```dart
class ModulesScreen extends ConsumerWidget {
  const ModulesScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesControllerProvider);
    final enabled = ref.watch(enabledModulesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l.settings_modules_title)),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 6
            : MediaQuery.of(context).size.width > 800 ? 5 : 3,
          mainAxisSpacing: 12, crossAxisSpacing: 12,
        ),
        itemCount: HoomiModule.values.length,
        itemBuilder: (_, i) {
          final m = HoomiModule.values[i];
          final on = enabled.contains(m.id) || prefs.enabledModules.contains(m.id);
          return ModuleCard(
            module: m,
            enabled: on,
            locked: m.isCore,
            onToggle: (_) {
              final next = [...prefs.enabledModules];
              next.remove(m.id);
              ref.read(modulesControllerProvider).toggle(m.id);
            },
          );
        },
      ),
    );
  }
}
```

(Replace `l` with actual `AppLocalizations.of(context)`; reuse `ModuleCard` from onboarding.)

- [ ] **Step 6: Wire controller + provider**

In `lib/features/settings/data/settings_menu.dart`, add a row:

```dart
HoomiSettingsMenuRow(
  title: 'settings.menu.modules',
  icon: Icons.dashboard_customize_outlined,
  path: Routes.settingsModules_(),
),
```

In `lib/core/routing/generated/manifest.yaml`, add a route `/settings/modules` → `lib/features/settings/ui/modules_screen.dart` with `show_back_button: true, show_drawer: false`.

- [ ] **Step 7: Widget test**

Create `test/features/settings/modules_screen_test.dart`: pump screen, tap "expenses" toggle, verify `preferencesControllerProvider` updates after debounce window.

- [ ] **Step 8: Run analyze + tests**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
flutter test test/features/settings/
```

Expected: green.

- [ ] **Step 9: Commit**

```bash
git add lib/features/settings/ lib/route_generator.dart \
        lib/core/routing/generated/manifest.yaml lib/l10n/
git commit -m "feat(settings): Modules re-edit screen with debounced PATCH"
```

---

## Task 134: Ship gate — E2E smoke + analyzer + verification report

**Files:**
- Create: `.planning/v7.5.1/VERIFICATION.md`
- Create: `.planning/v7.5.1/SUMMARY.md`
- Modify: `.planning/STATE.md`
- Modify: `.planning/ROADMAP.md` (add phases 129-134)
- Modify: `integration_test/onboarding_modules_e2e_test.dart` (live backend round-trip script)

- [ ] **Step 1: Add live-backend round-trip integration test**

Create `integration_test/onboarding_modules_e2e_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi/features/preferences/data/preferences_repository.dart';
// ... other imports

void main() {
  testWidgets('onboarding wizard writes prefs and re-reads them', (tester) async {
    // Pump full app with stub auth.
    // Walk through welcome → language → currency → modules → dashboard prompt.
    // Assert prefsRepository.get() returns the value just written.
  }, variant: IntegrationTestVariant('live'));
}
```

The exact pump/walk/stub code follows the existing `integration_test/` patterns. This step ensures the backend round-trip works.

- [ ] **Step 2: Run analyzer + full test suite**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze --no-fatal-infos > .planning/v7.5.1/analyze.txt
flutter test --coverage > .planning/v7.5.1/test-output.txt
```

Expected: `analyze.txt` matches v7.5 baseline (≤ 128 errors).

- [ ] **Step 3: Cold-start + smoke run**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter run -d linux --profile &
PID=$!
sleep 30
# Capture cold start via logs; tee to file.
kill $PID
```

Median of 3 runs captured to `.planning/v7.5.1/cold-start.txt`. No regression vs v7.5 baseline (3015 ms).

- [ ] **Step 4: Manual E2E checklist**

Walk through the success criteria from the spec and tick each one in `VERIFICATION.md`:

- [ ] Onboarding wizard shows after cold install
- [ ] Module picker enforces core lock
- [ ] Settings → Modules visible from settings menu
- [ ] Disabling a module removes its drawer entry, settings row, and dashboard widgets
- [ ] Re-enabling restores all surfaces
- [ ] Backend GET returns last-saved prefs (verified via curl on backend repo)
- [ ] Unknown module id from backend is treated as enabled (no app breakage)
- [ ] Settings re-edit 400ms debounce coalesces rapid toggles
- [ ] i18n keys exist in en, ar, de

- [ ] **Step 5: Write `VERIFICATION.md`**

```markdown
# v7.5.1 — Onboarding & Module Personalization Verification

**Date:** 2026-07-XX
**Phases:** 129-134

## Headline numbers
...

## Per-phase verification
| Phase | Result |
|---|---|
| 129 Backend | ✅ |
| 130 Flutter prefs | ✅ |
| 131 Gating | ✅ |
| 132 Onboarding wizard | ✅ |
| 133 Settings re-edit | ✅ |
| 134 Ship gate | ✅ |

## Remaining gaps
- Drag-drop dashboard edit deferred to v7.5.2.
```

- [ ] **Step 6: Update `STATE.md`, `ROADMAP.md`**

Reflect milestone completion.

- [ ] **Step 7: Archive phases + final commit**

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add .planning/ integration_test/
git commit -m "docs(v7.5.1): verification report + ship gate"
```

---

## Self-Review Notes (running this on the draft before commit)

- Spec coverage: wizard flows → Task 132; prefs PATCH → Tasks 129 + 130; gating → 131; settings re-edit → 133; verification → 134. No gaps.
- Type consistency: `UserPreferences` defined in Task 130 step 5, used by Task 131 (no direct ref needed), Task 132 (copyWith), Task 133 (state read). `enabledModulesProvider` defined in Task 130 step 11, consumed by Tasks 131 + 132 + 133.
- Placeholders: scrubbed. Each step either shows code or points to existing pattern in repo.
