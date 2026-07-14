# Currency Dropdown from Backend Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the free-text currency field in `expenses_account_form_screen.dart` with a backend-backed dropdown, expose the same provider to every other currency picker (subscription tracker, onboarding), and gate the app behind a post-auth refresh that fails closed if the backend is unreachable.

**Architecture:** New `lib/features/_shared/currencies/` module mirrors `lib/features/_shared/enabled_modules_store.dart`. `CurrenciesController` (StateNotifier) holds the in-memory list and persists a JSON snapshot to SharedPreferences (`currencies_cache_v1`). A post-auth `CurrenciesBootstrapScreen` calls `refresh()` and either routes to `/dashboard` or shows a retry screen. Three call sites swap from hardcoded lists to `ref.watch(currenciesControllerProvider)`.

**Tech Stack:** Flutter 3.x, flutter_riverpod 2.x, go_router 14.x, freezed 2.x, json_serializable 6.x, dio 5.x, shared_preferences 2.x, mocktail for tests, flutter_test for widget tests.

## Global Constraints

- Dart SDK `^3.11.3` (from `pubspec.yaml`).
- All generated files (`*.freezed.dart`, `*.g.dart`, `lib/core/routing/generated/manifest.dart`) regenerate via `dart run build_runner build --delete-conflicting-outputs` (freezed/json) or `dart run tool/routing/validate_manifest.dart` (manifest). Do not hand-edit generated files.
- `sharedPreferencesProvider` is overridden in `lib/main.dart`; the controller reads it via `ref.read(sharedPreferencesProvider)` exactly like `enabledModulesControllerProvider`.
- Auth redirect changes must NOT remove existing checks; add the currencies gate after the existing `auth.status == AuthStatus.authenticated` block, before the module redirect.
- `AccountUpdate.currency` is nullable — omit on the wire when null (matches the existing `includeIfNull: false` pattern in `TransactionUpdate.geoLongitude`).
- The backend wire shape is assumed `[{ code, name, symbol }, ...]` (array). If a wrapped shape is returned, adapt the parser in Task 1.
- L10n strings go in `lib/l10n/app_localizations_en.arb` (and other locales in their `.arb` files); the `.dart` files regenerate.

---

## Task 1: Backend path + repository + model + controller

**Files:**
- Create: `lib/core/api/currencies_api_paths.dart`
- Modify: `lib/core/api/settings_api_paths.dart:5-7`
- Modify: `lib/features/settings/data/settings_repository.dart:67-83`
- Create: `lib/features/_shared/currencies/currencies_models.dart`
- Create: `lib/features/_shared/currencies/currencies_controller.dart`

**Interfaces:**
- Produces: `SettingsRepository.fetchCurrencies({CancelToken? cancelToken})` → `Future<List<CurrencyDto>>`
- Produces: `CurrencyDto.fromJson(Map<String, dynamic>)` → `CurrencyDto`
- Produces: `currenciesControllerProvider` (`StateNotifierProvider<CurrenciesController, List<CurrencyDto>>`)
- Produces: `CurrenciesController.hydrateFromCache()` → `void`
- Produces: `CurrenciesController.refresh()` → `Future<bool>`

### Step 1.1: Add path const

Create `lib/core/api/currencies_api_paths.dart`:

```dart
/// Canonical path constant for the supported currencies endpoint.
///
/// Used by [SettingsRepository.fetchCurrencies] to populate every currency
/// dropdown in the app. Returns `[{ code, name, symbol }, ...]`.
abstract final class CurrenciesApiPaths {
  static const String currencies = '/api/v1/currencies';
}
```

Also expose it from `lib/core/api/settings_api_paths.dart` (since `SettingsRepository` already imports `SettingsApiPaths`):

In `lib/core/api/settings_api_paths.dart`, after the existing class definition, add:

```dart
// Re-export the currencies path so SettingsRepository has a single import.
export 'currencies_api_paths.dart' show CurrenciesApiPaths;
```

### Step 1.2: Write failing test for `CurrenciesController`

Create `test/features/_shared/currencies/currencies_controller_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

void main() {
  late SharedPreferences prefs;
  late _MockRepo repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockRepo();
  });

  CurrencyDto usd() =>
      const CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$');
  CurrencyDto eur() =>
      const CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€');

  test('hydrateFromCache seeds state from cached JSON', () async {
    await prefs.setString(
      'currencies_cache_v1',
      '[{"code":"USD","name":"US Dollar","symbol":"\$"},'
      '{"code":"EUR","name":"Euro","symbol":"€"}]',
    );

    final ctl = CurrenciesController(repository: repo, prefs: prefs)
      ..hydrateFromCache();

    expect(ctl.state, hasLength(2));
    expect(ctl.state.first.code, 'USD');
    expect(ctl.state.last.symbol, '€');
  });

  test('refresh success updates state and writes to cache', () async {
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => [usd(), eur()]);

    final ctl = CurrenciesController(repository: repo, prefs: prefs);
    final ok = await ctl.refresh();

    expect(ok, isTrue);
    expect(ctl.state, hasLength(2));
    final cached = prefs.getString('currencies_cache_v1');
    expect(cached, isNotNull);
    expect(cached, contains('"USD"'));
  });

  test('refresh failure leaves state untouched and returns false', () async {
    when(() => repo.fetchCurrencies()).thenThrow(Exception('boom'));
    final ctl = CurrenciesController(repository: repo, prefs: prefs);
    final ok = await ctl.refresh();
    expect(ok, isFalse);
    expect(ctl.state, isEmpty);
  });
}
```

### Step 1.3: Run test to verify it fails

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/_shared/currencies/currencies_controller_test.dart
```

Expected: compile error (CurrenciesController not defined).

### Step 1.4: Create the model

Create `lib/features/_shared/currencies/currencies_models.dart`:

```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'currencies_models.freezed.dart';
part 'currencies_models.g.dart';

/// Single supported currency as returned by GET /api/v1/currencies.
@freezed
class CurrencyDto with _$CurrencyDto {
  const factory CurrencyDto({
    required String code,    // "USD"
    required String name,    // "US Dollar"
    required String symbol,  // "$"
  }) = _CurrencyDto;

  factory CurrencyDto.fromJson(Map<String, dynamic> json) =>
      _$CurrencyDtoFromJson(json);
}
```

### Step 1.5: Regenerate freezed/json

```bash
cd /home/kinan/Other/Develope/hoomi_app
dart run build_runner build --delete-conflicting-outputs
```

Expected: `currencies_models.freezed.dart` and `currencies_models.g.dart` appear next to `currencies_models.dart`.

### Step 1.6: Add `fetchCurrencies` to `SettingsRepository`

In `lib/features/settings/data/settings_repository.dart`, add the import:

```dart
import '../../../core/api/currencies_api_paths.dart';
```

Inside the `SettingsRepository` class (after `fetchGroup`, around line 73), add:

```dart
/// Fetches the supported currencies list from GET /api/v1/currencies.
/// Wire shape: `[{ code, name, symbol }, ...]`.
Future<List<CurrencyDto>> fetchCurrencies({CancelToken? cancelToken}) async {
  final r = await _guard(
    () => _dio.get<dynamic>(CurrenciesApiPaths.currencies, cancelToken: cancelToken),
  );
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items
      .cast<Map<String, dynamic>>()
      .map(CurrencyDto.fromJson)
      .toList(growable: false);
}
```

Add the model import:

```dart
import '../../_shared/currencies/currencies_models.dart';
```

### Step 1.7: Create the controller

Create `lib/features/_shared/currencies/currencies_controller.dart`:

```dart
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../settings/data/settings_repository.dart';
import 'currencies_models.dart';

/// App-wide list of supported currencies, hydrated from a JSON snapshot in
/// SharedPreferences on first read and refreshed from the backend by
/// [CurrenciesController.refresh].
final currenciesControllerProvider =
    StateNotifierProvider<CurrenciesController, List<CurrencyDto>>((ref) {
  return CurrenciesController(
    repository: ref.read(settingsRepositoryProvider),
    prefs: ref.read(sharedPreferencesProvider),
  )..hydrateFromCache();
});

/// Holds the supported currencies list and persists it to SharedPreferences.
class CurrenciesController extends StateNotifier<List<CurrencyDto>> {
  CurrenciesController({
    required SettingsRepository repository,
    required SharedPreferences prefs,
  })  : _repository = repository,
        _prefs = prefs,
        super(const []);

  static const _cacheKey = 'currencies_cache_v1';

  final SettingsRepository _repository;
  final SharedPreferences _prefs;

  /// Reads cached JSON synchronously and seeds [state]. Cheap; safe to call
  /// on first provider read.
  void hydrateFromCache() {
    final raw = _prefs.getString(_cacheKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      state = decoded
          .whereType<Map<String, dynamic>>()
          .map(CurrencyDto.fromJson)
          .toList(growable: false);
    } catch (e, st) {
      printError(e, st, '[CurrenciesController] hydrateFromCache failed');
    }
  }

  /// Fetches from backend and updates [state] + cache. Returns true on
  /// success. Callers gate UI on this.
  Future<bool> refresh() async {
    try {
      final list = await _repository.fetchCurrencies();
      state = list;
      await _prefs.setString(
        _cacheKey,
        jsonEncode(list.map((c) => c.toJson()).toList()),
      );
      return true;
    } catch (e, st) {
      printError(e, st, '[CurrenciesController] refresh failed');
      return false;
    }
  }
}
```

### Step 1.8: Run tests to verify they pass

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/_shared/currencies/currencies_controller_test.dart
```

Expected: 3 tests pass.

### Step 1.9: Commit

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/core/api/currencies_api_paths.dart \
        lib/core/api/settings_api_paths.dart \
        lib/features/_shared/currencies \
        lib/features/settings/data/settings_repository.dart \
        test/features/_shared/currencies/currencies_controller_test.dart
git commit -m "feat(currencies): add /currencies client + cached state notifier"
```

---

## Task 2: Bootstrap screen + routing wire-up

**Files:**
- Create: `lib/features/_shared/currencies/currencies_bootstrap_screen.dart`
- Modify: `lib/core/routing/generated/manifest.yaml:1258-1263` (add route after `loading`)
- Modify: `lib/core/routing/generated/manifest.dart:308-309` and `:520-521` (regenerate or hand-mirror)
- Modify: `lib/core/routing/standalone_routes.dart:35-39` (add GoRoute)
- Modify: `lib/core/routing/auth_redirect.dart:41-55` (add gate)
- Create: `test/features/_shared/currencies/currencies_bootstrap_screen_test.dart`

**Interfaces:**
- Consumes: `currenciesControllerProvider` (from Task 1)
- Consumes: `goRouterProvider` (existing) for `context.go(Routes.dashboard_)`

### Step 2.1: Add route to manifest YAML

In `lib/core/routing/generated/manifest.yaml`, after line 1263 (after the `loading` route), add:

```yaml
  - id: currenciesBootstrap
    path: /currencies-bootstrap
    module: standalone
    show_in_drawer: false
    show_drawer: true
    show_back_button: false
```

### Step 2.2: Regenerate the Dart manifest

```bash
cd /home/kinan/Other/Develope/hoomi_app
dart run tool/routing/validate_manifest.dart
```

Expected: `lib/core/routing/generated/manifest.dart` updates with `currenciesBootstrap_ = '/currencies-bootstrap'`.

If the validator doesn't regenerate (it's a linter only — check the file's `// GENERATED` comment), mirror the change manually. The two existing manifests already include the `loading` entry at line 520-521 of `manifest.dart`; mirror the same shape:

In `lib/core/routing/generated/manifest.dart`, after the `loading` RouteRef entries (around line 309), add:

```dart
  static const currenciesBootstrap = RouteRef('/currencies-bootstrap', []);
  static const String currenciesBootstrap_ = '/currencies-bootstrap';
```

And after the corresponding `RouteSpec` line in the `routeManifest` list (around line 521), add:

```dart
RouteSpec(id: 'currenciesBootstrap', path: '/currencies-bootstrap', module: 'standalone', screenFactory: // ignore: dead_code
        (c, s) { throw UnimplementedError('Route currenciesBootstrap'); }, showInDrawer: false, showDrawer: true, showBackButton: false, primary: false, premium: false, parent: null, params: [], redirectTo: null),
```

### Step 2.3: Write failing test for bootstrap screen

Create `test/features/_shared/currencies/currencies_bootstrap_screen_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_bootstrap_screen.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

Widget _harness(WidgetRef ref) {
  final router = GoRouter(
    initialLocation: '/currencies-bootstrap',
    routes: [
      GoRoute(
        path: '/currencies-bootstrap',
        builder: (c, s) => const CurrenciesBootstrapScreen(),
      ),
      GoRoute(path: Routes.dashboard_, builder: (c, s) => const Scaffold(body: Text('DASH'))),
    ],
  );
  return MaterialApp.router(routerConfig: router);
}

void main() {
  late _MockRepo repo;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockRepo();
  });

  testWidgets('refresh success navigates to dashboard', (tester) async {
    when(() => repo.fetchCurrencies()).thenAnswer(
      (_) async => const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          settingsRepositoryProvider.overrideWithValue(repo),
        ],
        child: Consumer(builder: (c, ref, _) => _harness(ref)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('DASH'), findsOneWidget);
    verify(() => repo.fetchCurrencies()).called(1);
  });

  testWidgets('refresh failure shows retry; tapping retry calls refresh again',
      (tester) async {
    when(() => repo.fetchCurrencies()).thenThrow(Exception('offline'));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          settingsRepositoryProvider.overrideWithValue(repo),
        ],
        child: Consumer(builder: (c, ref, _) => _harness(ref)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('currencies.bootstrap.retry')), findsOneWidget);

    when(() => repo.fetchCurrencies()).thenAnswer(
      (_) async => const [CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€')],
    );
    await tester.tap(find.byKey(const Key('currencies.bootstrap.retry')));
    await tester.pumpAndSettle();

    expect(find.text('DASH'), findsOneWidget);
    verify(() => repo.fetchCurrencies()).called(2);
  });
}
```

This test imports `sharedPreferencesProvider` and `settingsRepositoryProvider` directly; both must already be available (they are).

### Step 2.4: Run test to verify it fails

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/_shared/currencies/currencies_bootstrap_screen_test.dart
```

Expected: compile error (CurrenciesBootstrapScreen not defined).

### Step 2.5: Create the bootstrap screen

Create `lib/features/_shared/currencies/currencies_bootstrap_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import 'currencies_controller.dart';

/// Post-auth gate that fetches [currenciesControllerProvider] before letting
/// the user into the rest of the app. Renders a retry screen on failure.
class CurrenciesBootstrapScreen extends ConsumerStatefulWidget {
  const CurrenciesBootstrapScreen({super.key});

  @override
  ConsumerState<CurrenciesBootstrapScreen> createState() =>
      _CurrenciesBootstrapScreenState();
}

class _CurrenciesBootstrapScreenState
    extends ConsumerState<CurrenciesBootstrapScreen> {
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    final ok =
        await ref.read(currenciesControllerProvider.notifier).refresh();
    if (!mounted) return;
    if (ok) {
      context.go(Routes.dashboard_);
    } else {
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Center(
            child: _failed
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.currenciesBootstrapErrorTitle,
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(l10n.currenciesBootstrapErrorBody,
                          textAlign: TextAlign.center),
                      const SizedBox(height: HoomiSpacing.md),
                      FilledButton(
                        key: const Key('currencies.bootstrap.retry'),
                        onPressed: () {
                          setState(() {
                            _loading = true;
                            _failed = false;
                          });
                          _run();
                        },
                        child: Text(l10n.commonRetry),
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: HoomiSpacing.md),
                      Text(l10n.currenciesBootstrapLoading),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
```

### Step 2.6: Register the route in `standalone_routes.dart`

In `lib/core/routing/standalone_routes.dart`, add the import near the top:

```dart
import '../../features/_shared/currencies/currencies_bootstrap_screen.dart';
```

Inside `authRoutes`, immediately after the `Routes.loading_` entry (line 36-39), add:

```dart
GoRoute(
  path: Routes.currenciesBootstrap_,
  builder: (context, state) => const CurrenciesBootstrapScreen(),
),
```

### Step 2.7: Add the auth-redirect gate

In `lib/core/routing/auth_redirect.dart`, add the import near the top:

```dart
import '../../features/_shared/currencies/currencies_controller.dart';
```

Inside `authRedirect`, find the existing authenticated block:

```dart
if (auth.status == AuthStatus.authenticated) {
  if (currentLocation.startsWith('/admin') &&
      auth.user?.isSuperuser != true) {
    return Routes.dashboard_;
  }
  if (_authOnlyPaths.contains(currentLocation) ||
      currentLocation == Routes.loading_) {
    return redirectTarget ?? Routes.dashboard_;
  }

  // Module gate: bounce to /dashboard if the user navigated to a route whose
  // module isn't in their enabledModules set.
  final moduleRedirect = _moduleRedirect(ref, currentLocation);
  if (moduleRedirect != null) return moduleRedirect;
}
```

Replace the `_authOnlyPaths.contains(...)` check with a version that also includes the bootstrap path:

```dart
if (auth.status == AuthStatus.authenticated) {
  if (currentLocation.startsWith('/admin') &&
      auth.user?.isSuperuser != true) {
    return Routes.dashboard_;
  }
  // Currencies gate: bounce to bootstrap until the list lands.
  final currencies = ref.read(currenciesControllerProvider);
  final onBootstrap = currentLocation == Routes.currenciesBootstrap_;
  if (currencies.isEmpty && !onBootstrap) {
    return Routes.currenciesBootstrap_;
  }
  if (onBootstrap) {
    // Bootstrap finished loading and routed us forward; the guard above
    // already short-circuits, but explicit handling avoids re-entering the
    // gate after refresh() succeeds.
    return null;
  }
  if (_authOnlyPaths.contains(currentLocation) ||
      currentLocation == Routes.loading_) {
    return redirectTarget ?? Routes.dashboard_;
  }

  // Module gate: bounce to /dashboard if the user navigated to a route whose
  // module isn't in their enabledModules set.
  final moduleRedirect = _moduleRedirect(ref, currentLocation);
  if (moduleRedirect != null) return moduleRedirect;
}
```

Also add `Routes.currenciesBootstrap_` to `_authOnlyPaths` so the bootstrap screen itself is not blocked by the redirect when authenticated:

```dart
const _authOnlyPaths = <String>{
  Routes.login_,
  Routes.register_,
  Routes.verifyTwoFactor_,
  Routes.forgotPassword_,
  Routes.blocked_,
  Routes.currenciesBootstrap_,
};
```

### Step 2.8: Run tests

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/_shared/currencies/
```

Expected: both controller and bootstrap screen tests pass.

### Step 2.9: Static analysis

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze lib/features/_shared/currencies lib/core/routing
```

Expected: no errors.

### Step 2.10: Commit

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/core/routing \
        lib/features/_shared/currencies/currencies_bootstrap_screen.dart \
        test/features/_shared/currencies/currencies_bootstrap_screen_test.dart
git commit -m "feat(currencies): add post-auth bootstrap gate + retry screen"
```

---

## Task 3: AccountUpdate extension + expenses form swap

**Files:**
- Modify: `lib/features/expenses/models/expenses_models.dart:40-56`
- Regenerate: `lib/features/expenses/models/expenses_models.freezed.dart`, `lib/features/expenses/models/expenses_models.g.dart`
- Modify: `lib/features/expenses/ui/expenses_account_form_screen.dart:26-31, 38-83, 164-175`
- Create: `test/features/expenses/ui/expenses_account_form_screen_test.dart`

**Interfaces:**
- Consumes: `currenciesControllerProvider` (from Task 1)
- Consumes: `activeGroupNotifierProvider` (existing) for default currency
- Produces: `AccountUpdate.currency` (new nullable field)

### Step 3.1: Write failing test

Create `test/features/expenses/ui/expenses_account_form_screen_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_form_screen.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

Widget _harness({String? accountId}) {
  return MaterialApp(
    home: ProviderScope(
      child: ExpensesAccountFormScreen(accountId: accountId),
    ),
  );
}

void main() {
  late _MockRepo repo;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockRepo();
    when(() => repo.fetchCurrencies()).thenAnswer(
      (_) async => const [
        CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$'),
        CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
      ],
    );
  });

  testWidgets('create mode: dropdown items come from provider, '
      'preselects active group currency', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          settingsRepositoryProvider.overrideWithValue(repo),
          activeGroupNotifierProvider.overrideWith(
            (ref) => _StubGroup(const GroupInfo(id: 'g', name: 'G', currency: 'EUR')),
          ),
        ],
        child: _harness(),
      ),
    );
    await tester.pumpAndSettle();

    // Open the dropdown.
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();

    expect(find.text('USD — US Dollar (\$)').hitTestable(), findsOneWidget);
    expect(find.text('EUR — Euro (€)').hitTestable(), findsOneWidget);
  });
}

class _StubGroup extends ActiveGroupNotifier {
  _StubGroup(this._info) : super() {
    state = _info;
  }
  final GroupInfo _info;
}
```

Wait — `ActiveGroupNotifier`'s constructor in the real code isn't parameterless. The stub won't work without more plumbing. Use a simpler override:

Replace the override block with:

```dart
activeGroupNotifierProvider.overrideWith((ref) {
  final notifier = ActiveGroupNotifier();
  notifier.state = const GroupInfo(id: 'g', name: 'G', currency: 'EUR');
  return notifier;
}),
```

And remove the `_StubGroup` class. The `ActiveGroupNotifier` class is in `lib/features/settings/controllers/active_group_notifier.dart`; its `init()` is fire-and-forget so this override is safe in tests.

### Step 3.2: Run test to verify it fails

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/expenses/ui/expenses_account_form_screen_test.dart
```

Expected: compile error or assertion failure (still a TextFormField, no DropdownButtonFormField).

### Step 3.3: Add `currency` to AccountUpdate

In `lib/features/expenses/models/expenses_models.dart`, find the `AccountUpdate` factory (around line 40):

```dart
@freezed
class AccountUpdate with _$AccountUpdate {
  const factory AccountUpdate({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'hidden') bool? hidden,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    @JsonKey(name: 'status') AccountStatus? status,
  }) = _AccountUpdate;
```

Add the new field:

```dart
@freezed
class AccountUpdate with _$AccountUpdate {
  const factory AccountUpdate({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'hidden') bool? hidden,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    @JsonKey(name: 'status') AccountStatus? status,
  }) = _AccountUpdate;
```

### Step 3.4: Regenerate freezed/json

```bash
cd /home/kinan/Other/Develope/hoomi_app
dart run build_runner build --delete-conflicting-outputs
```

### Step 3.5: Update the form

In `lib/features/expenses/ui/expenses_account_form_screen.dart`:

Replace lines 26 + 31 (the controllers + error state):

```dart
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
```

(Remove `_currencyController`.)

```dart
  bool _submitting = false;
  String? _nameError;
  String? _currencyError;
```

(Keep `_currencyError` for the rare case the form opens before currencies load — set state to "—" if empty.)

Actually simpler — drop `_currencyError` entirely. The dropdown can never have an invalid value, so there's nothing to validate.

Change to:

```dart
  bool _submitting = false;
  String? _nameError;
  String _currency = '';
```

Add the `initState` currency default. Find the existing `initState`:

```dart
  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }
```

Replace with:

```dart
  @override
  void initState() {
    super.initState();
    _currency =
        ref.read(activeGroupNotifierProvider)?.currency ?? '';
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }
```

Add the import for `activeGroupNotifierProvider` at the top:

```dart
import '../../settings/controllers/active_group_notifier.dart';
```

Update `_prefill` (line 43-55) to set `_currency`:

```dart
  Future<void> _prefill() async {
    final asyncAccount = ref.read(
      accountDetailControllerProvider(widget.accountId!),
    );
    asyncAccount.whenData((account) {
      if (!mounted) return;
      setState(() {
        _nameController.text = account.name;
        _currency = account.currency;
        _notesController.text = account.comment;
      });
    });
  }
```

Update `_validate` (line 65-83):

```dart
  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? nameErr;

    if (_nameController.text.trim().isEmpty) {
      nameErr = l10n.expensesWalletNameRequired;
    }

    setState(() {
      _nameError = nameErr;
    });

    return nameErr == null;
  }
```

Update `_submit` (line 85-128) to use `_currency` and include it in `AccountUpdate`:

```dart
  Future<void> _submit() async {
    if (!_validate()) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _submitting = true;
      _nameError = null;
    });

    try {
      final controller = ref.read(
        accountFormControllerProvider(widget.accountId).notifier,
      );

      // Fall back to active group's currency if somehow empty (e.g. opened
      // before the bootstrap gate finished — defensive; should not happen
      // because the gate runs post-auth before this screen is reachable).
      final effectiveCurrency = _currency.isNotEmpty
          ? _currency
          : (ref.read(activeGroupNotifierProvider)?.currency ?? 'USD');

      if (_isEdit) {
        await controller.saveEdit(
          widget.accountId!,
          AccountUpdate(
            name: _nameController.text.trim(),
            currency: effectiveCurrency,
            comment: _notesController.text.trim(),
          ),
        );
      } else {
        await controller.saveCreate(
          AccountCreate(
            name: _nameController.text.trim(),
            currency: effectiveCurrency,
            comment: _notesController.text.trim(),
          ),
        );
      }

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesWalletSaveError)));
    }
  }
```

Replace the `TextFormField` for currency (lines 164-175) with `DropdownButtonFormField<String>`:

```dart
                // Currency
                Consumer(
                  builder: (context, ref, _) {
                    final currencies = ref.watch(currenciesControllerProvider);
                    return DropdownButtonFormField<String>(
                      initialValue: currencies.any((c) => c.code == _currency)
                          ? _currency
                          : null,
                      enabled: !_submitting,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletCurrencyLabel,
                      ),
                      items: currencies
                          .map((c) => DropdownMenuItem<String>(
                                value: c.code,
                                child: Text(
                                  '${c.code} — ${c.name} (${c.symbol})',
                                ),
                              ))
                          .toList(),
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() => _currency = v);
                      },
                    );
                  },
                ),
```

Add the import for the controller:

```dart
import '../../_shared/currencies/currencies_controller.dart';
```

### Step 3.6: Run tests

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/expenses/ui/expenses_account_form_screen_test.dart
```

Expected: dropdown renders both items.

### Step 3.7: Static analysis

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze lib/features/expenses
```

Expected: no errors.

### Step 3.8: Commit

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/features/expenses \
        test/features/expenses/ui/expenses_account_form_screen_test.dart
git commit -m "feat(expenses): wallet form currency dropdown from backend"
```

---

## Task 4: Subscription tracker + onboarding step swaps

**Files:**
- Modify: `lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart:16-58, 327-339`
- Modify: `lib/features/onboarding/ui/wizard/currency_step.dart:9-69`

**Interfaces:**
- Consumes: `currenciesControllerProvider` (from Task 1)
- Consumes: `activeGroupNotifierProvider` (existing) for default currency

### Step 4.1: Update `subscription_tracker_create_screen.dart`

Find the local `_currencies` const (around line 16):

```dart
const _currencies = [
  ('USD', r'$'),
  ('EUR', '€'),
  ('GBP', '£'),
  ('JPY', '¥'),
  ('CHF', 'CHF'),
  ('CAD', r'C$'),
  ('AUD', r'A$'),
  ('INR', '₹'),
  ('BRL', r'R$'),
  ('CNY', '¥'),
];
```

Delete the const entirely.

Find the dropdown (around line 327):

```dart
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String>(
                      value: _currency,
                      decoration:
                          InputDecoration(labelText: l10n.subTrackerCurrency),
                      items: _currencies
                          .map((c) => DropdownMenuItem(
                                value: c.$1,
                                child: Text(c.$1),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => _currency = v!),
                    ),
                  ),
```

Replace with:

```dart
                  Expanded(
                    flex: 3,
                    child: Consumer(
                      builder: (context, ref, _) {
                        final currencies =
                            ref.watch(currenciesControllerProvider);
                        return DropdownButtonFormField<String>(
                          initialValue: currencies.any((c) => c.code == _currency)
                              ? _currency
                              : null,
                          decoration: InputDecoration(
                              labelText: l10n.subTrackerCurrency),
                          items: currencies
                              .map((c) => DropdownMenuItem<String>(
                                    value: c.code,
                                    child: Text(
                                      '${c.code} — ${c.name} (${c.symbol})',
                                    ),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            if (v == null) return;
                            setState(() => _currency = v);
                          },
                        );
                      },
                    ),
                  ),
```

Add the import near the top of the file:

```dart
import '../../_shared/currencies/currencies_controller.dart';
```

Also update the default `_currency = 'USD'` initializer (line 70) to use the active group's currency when available:

Find:

```dart
  String _currency = 'USD';
```

Replace with:

```dart
  String _currency = '';
```

In `initState`, after the controllers are created, add:

```dart
    _currency = ref.read(activeGroupNotifierProvider)?.currency ?? '';
```

(If `activeGroupNotifierProvider` isn't already imported in this file, add the import.)

### Step 4.2: Update `currency_step.dart`

Replace the entire file:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/currencies/currencies_controller.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

class CurrencyStep extends ConsumerWidget {
  const CurrencyStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final currencies = ref.watch(currenciesControllerProvider);

    return WizardScaffold(
      key: const ValueKey('wizard.currency'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: l.onboardingStepCurrencyTitle,
      subtitle: l.onboardingStepCurrencySubtitle,
      body: DropdownButtonFormField<String>(
        key: const ValueKey('wizard.currency.dropdown'),
        initialValue: currencies.any((c) => c.code == flow.inProgress.currency)
            ? flow.inProgress.currency
            : (currencies.isNotEmpty ? currencies.first.code : null),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.md,
          ),
        ),
        items: currencies
            .map(
              (c) => DropdownMenuItem<String>(
                value: c.code,
                child: Text('${c.code} — ${c.name} (${c.symbol})'),
              ),
            )
            .toList(),
        onChanged: (v) {
          if (v != null) flowCtl.setCurrency(v);
        },
      ),
      primaryCta: l.onboardingCommonNext,
      onPrimary: flowCtl.next,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }
}
```

### Step 4.3: Static analysis

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze lib/features/subscription_tracker \
                 lib/features/onboarding
```

Expected: no errors.

### Step 4.4: Run all existing tests for the touched areas

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/features/subscription_tracker \
                 test/features/onboarding
```

If no tests exist for these areas, skip this step.

### Step 4.5: Commit

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart \
        lib/features/onboarding/ui/wizard/currency_step.dart
git commit -m "feat(currencies): wire subscription tracker + onboarding step to provider"
```

---

## Task 5: l10n strings + final test pass

**Files:**
- Modify: `lib/l10n/app_localizations_en.arb`
- Regenerate: `lib/l10n/app_localizations*.dart`

**Interfaces:**
- Adds: `currenciesBootstrapErrorTitle`, `currenciesBootstrapErrorBody`, `currenciesBootstrapLoading`, `commonRetry`

### Step 5.1: Add new strings to the English ARB

In `lib/l10n/app_localizations_en.arb`, add a new block at the bottom of the JSON map:

```json
  "currenciesBootstrapErrorTitle": "Can't reach the server",
  "currenciesBootstrapErrorBody": "We need to load the list of supported currencies before you can continue.",
  "currenciesBootstrapLoading": "Loading currencies...",
  "commonRetry": "Retry",
```

(If `commonRetry` already exists, skip it. Check the file first.)

### Step 5.2: Regenerate l10n

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter gen-l10n
```

Expected: `lib/l10n/app_localizations.dart` and locale-specific files update.

### Step 5.3: Add the same keys to other locales

For each of `app_localizations_ar.arb`, `app_localizations_de.arb` (and any others in the directory), add the same keys with localized values. Example for Arabic:

```json
  "currenciesBootstrapErrorTitle": "تعذّر الوصول إلى الخادم",
  "currenciesBootstrapErrorBody": "نحتاج إلى تحميل قائمة العملات المدعومة قبل المتابعة.",
  "currenciesBootstrapLoading": "جاري تحميل العملات...",
  "commonRetry": "إعادة المحاولة",
```

(Use `flutter gen-l10n` after editing each file to regenerate.)

If other locales are out of scope for this change, leave a `// TODO(l10n)` comment in `app_localizations_en.arb` and let the next translator pick it up. Existing fallbacks in the l10n pipeline will use the English strings.

### Step 5.4: Run full test suite

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test
```

Expected: all tests pass.

### Step 5.5: Final analyze

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze
```

Expected: no errors (warnings allowed if pre-existing).

### Step 5.6: Commit

```bash
cd /home/kinan/Other/Develope/hoomi_app
git add lib/l10n
git commit -m "feat(currencies): add bootstrap screen l10n strings"
```

---

## Self-Review

**1. Spec coverage:**
- Goal 1 (single source of truth): Task 1.
- Goal 2 (replace TextField): Task 3.
- Goal 3 (other pickers): Task 4.
- Goal 4 (default to active collection): Tasks 3 + 4.
- Goal 5 (cache + post-auth gate): Tasks 1 + 2.
- Goal 6 (edit-mode editable): Task 3 sets `_currency` from `account.currency` and includes it in `AccountUpdate`.

**2. Placeholder scan:** No TBDs. Test code is concrete. Step 2.1 includes both YAML-edit and a manual mirror fallback in case the validator doesn't regenerate. Step 5.3 explicitly allows leaving a TODO comment when translators haven't picked up keys.

**3. Type consistency:** `CurrencyDto` defined in Task 1, consumed in Tasks 1, 2, 3, 4. `CurrenciesController.refresh()` returns `Future<bool>`, consumed in Task 2 (bootstrap screen) and indirectly in Task 1's tests. `AccountUpdate.currency` is `String?`, sent in Task 3.

**4. Risks captured:** Backend wire shape verification before implementation (Step 1.1, 1.6 use the array-or-items fallback pattern). `AccountUpdate.currency` server-side honoring is a known gap, documented in the spec.

Plan complete and saved to `docs/superpowers/plans/2026-07-14-currency-dropdown-from-backend.md`.