import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flush_service.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _draft = UserPreferences(
  locale: 'ar',
  currency: 'AED',
  enabledModules: ['utilities'],
);

class _FakeStore implements OnboardingDraftStore {
  _FakeStore(this._draft, {this.picked});
  UserPreferences? _draft;
  // Fields picked in the wizard; null = a draft from before picks were kept.
  Set<String>? picked;
  int clearCount = 0;

  @override
  Future<UserPreferences?> read() async => _draft;

  @override
  Future<Set<String>?> readPicked() async => _draft == null ? null : picked;

  @override
  Future<void> clear() async {
    clearCount++;
    _draft = null;
  }

  @override
  Future<void> save(
    UserPreferences prefs, {
    Set<String> picked = const <String>{},
  }) async {
    _draft = prefs;
    this.picked = picked;
  }
}

class _FakeRepo implements PreferencesRepository {
  _FakeRepo({
    this.throwOnPatch = false,
    this.throwOnGet = false,
    this.serverLayout,
    this.serverModules = const <String>[],
  });
  final bool throwOnPatch;
  final bool throwOnGet;
  // `dashboard_layout` the server already holds (echoed by the PATCH).
  final Map<String, dynamic>? serverLayout;
  // `enabled_modules` the server already holds (empty = a fresh account).
  final List<String> serverModules;
  UserPreferences? patched;

  @override
  Future<UserPreferences> get() async {
    if (throwOnGet) throw Exception('offline');
    return _server;
  }

  UserPreferences get _server => UserPreferences(
    locale: 'en',
    currency: 'USD',
    enabledModules: serverModules,
  );

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async {
    if (throwOnPatch) throw Exception('network');
    patched = prefs;
    // Partial PATCH, like the backend: a field left out of the wire body
    // keeps the server's value.
    final body = PreferencesRepository.patchBody(prefs);
    var saved = prefs.copyWith(
      locale: body['locale'] as String? ?? _server.locale,
      currency: body['currency'] as String? ?? _server.currency,
      enabledModules: body.containsKey('enabled_modules')
          ? prefs.enabledModules
          : serverModules,
    );
    final layout = serverLayout;
    if (layout != null) saved = saved.copyWith(dashboardLayout: layout);
    return saved;
  }

  @override
  Future<UserPreferences> patchDashboardLayout(Map<String, dynamic> l) =>
      throw UnimplementedError();
}

class _MemoryLayoutStore implements ShellLayoutStore {
  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

/// With [listenToggles], module toggles edit the layout like the real
/// provider does.
ProviderContainer _container(
  _FakeStore store,
  _FakeRepo repo, {
  bool listenToggles = false,
}) {
  SharedPreferences.setMockInitialValues({});
  final c = ProviderContainer(
    overrides: [
      onboardingDraftStoreProvider.overrideWithValue(store),
      preferencesRepositoryProvider.overrideWithValue(repo),
      // The flush sets up the shell layout; keep it off the auth stack, but
      // feed it the server prefs like the real provider does.
      shellLayoutControllerProvider.overrideWith((ref) {
        final c = ShellLayoutController(_MemoryLayoutStore());
        ref.listen(preferencesControllerProvider, (_, next) {
          if (ref.read(preferencesControllerProvider.notifier).loaded) {
            c.onServerPrefs(next.dashboardLayout);
          }
        }, fireImmediately: true);
        if (listenToggles) {
          final toggles = ref
              .watch(enabledModulesControllerProvider.notifier)
              .userToggles
              .listen(
                (t) => t.enabled
                    ? c.onModuleEnabled(t.id)
                    : c.onModuleDisabled(t.id),
              );
          ref.onDispose(toggles.cancel);
        }
        c.load();
        return c;
      }),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('flush patches the draft and clears it on success', () async {
    final store = _FakeStore(_draft);
    final repo = _FakeRepo();
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    expect(repo.patched, isNotNull);
    expect(repo.patched!.currency, 'AED');
    expect(store.clearCount, 1);
    expect(await store.read(), isNull);
    // In-memory prefs refreshed from the PATCH response.
    expect(c.read(preferencesControllerProvider).currency, 'AED');
    // The picks are switched on and the layout is set up from them.
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'utilities',
    });
    expect(c.read(shellLayoutControllerProvider).barSlots, [
      'locations',
      'utilities',
    ]);
  });

  test('an account with a synced layout keeps it (server wins)', () async {
    const server = ShellLayout(
      home: [HomeBlock(id: 'wardrobe', kind: HomeBlockKind.icon)],
      barSlots: ['wardrobe'],
      sidebarPins: ['wardrobe'],
      updatedAt: 1000,
    );
    final store = _FakeStore(_draft);
    final repo = _FakeRepo(
      serverLayout: {
        kShellLayoutServerKey: jsonDecode(jsonEncode(server.toJson())),
      },
    );
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();
    await pumpEventQueue();

    expect(c.read(shellLayoutControllerProvider), server);
    // The module picks still apply.
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'utilities',
    });
    expect(store.clearCount, 1);
  });

  test('adopting the server modules does not edit the synced layout', () async {
    // Final verification: `setAll` used to send user toggles here, which
    // added a Food icon, stamped the layout newer and pushed it back (D5).
    const server = ShellLayout(
      home: [HomeBlock(id: 'wardrobe', kind: HomeBlockKind.icon)],
      barSlots: ['wardrobe'],
      sidebarPins: ['wardrobe'],
      updatedAt: 1000,
    );
    final store = _FakeStore(_draft);
    final repo = _FakeRepo(
      serverModules: const ['wardrobe', 'food'],
      serverLayout: {
        kShellLayoutServerKey: jsonDecode(jsonEncode(server.toJson())),
      },
    );
    final c = _container(store, repo, listenToggles: true);
    await c.read(shellLayoutControllerProvider.notifier).load();

    await c.read(onboardingFlushServiceProvider).flushIfPending();
    await pumpEventQueue();

    expect(c.read(shellLayoutControllerProvider), server);
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'wardrobe',
      'food',
    });
  });

  test('without a synced layout the onboarding layout is set up', () async {
    final store = _FakeStore(_draft);
    final c = _container(store, _FakeRepo());

    await c.read(onboardingFlushServiceProvider).flushIfPending();
    await pumpEventQueue();

    final expected = onboardingLayout(_draft.enabledModules);
    final layout = c.read(shellLayoutControllerProvider);
    expect(layout.home, expected.home);
    expect(layout.barSlots, expected.barSlots);
    expect(layout.sidebarPins, expected.sidebarPins);
  });

  test('a fresh account (no server modules) sends the picks', () async {
    // Nothing picked by hand: a fresh account still takes the wizard's
    // seeded language and currency (unchanged behaviour).
    final store = _FakeStore(_draft, picked: const {});
    final repo = _FakeRepo();
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    final body = PreferencesRepository.patchBody(repo.patched!);
    expect(body['enabled_modules'], ['utilities']);
    expect(body['locale'], 'ar');
    expect(body['currency'], 'AED');
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'utilities',
    });
  });

  test('an existing account keeps its server modules (no enabled_modules in '
      'the PATCH, this device adopts them)', () async {
    final store = _FakeStore(
      _draft,
      picked: const {kDraftPickedLocale, kDraftPickedCurrency},
    );
    final repo = _FakeRepo(serverModules: const ['wardrobe', 'food']);
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();
    await pumpEventQueue();

    final body = PreferencesRepository.patchBody(repo.patched!);
    expect(body.containsKey('enabled_modules'), isFalse);
    // Language and currency picked in the wizard still go up.
    expect(body['locale'], 'ar');
    expect(body['currency'], 'AED');
    expect(c.read(preferencesControllerProvider).enabledModules, [
      'wardrobe',
      'food',
    ]);
    // Local enabled = server; the wizard's pick is not switched on.
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'wardrobe',
      'food',
    });
    // No synced layout on the server → the layout follows the kept modules.
    expect(
      c.read(shellLayoutControllerProvider).barSlots,
      onboardingLayout(const ['wardrobe', 'food']).barSlots,
    );
    expect(store.clearCount, 1);
  });

  test('an existing account keeps its language and currency when the wizard '
      'left them at their defaults', () async {
    final store = _FakeStore(_draft, picked: const {});
    final repo = _FakeRepo(serverModules: const ['wardrobe']);
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    final body = PreferencesRepository.patchBody(repo.patched!);
    expect(body.containsKey('locale'), isFalse);
    expect(body.containsKey('currency'), isFalse);
    expect(body.containsKey('enabled_modules'), isFalse);
    // The server's values stay.
    final prefs = c.read(preferencesControllerProvider);
    expect(prefs.locale, 'en');
    expect(prefs.currency, 'USD');
    expect(store.clearCount, 1);
  });

  test('an existing account takes a currency the user changed (and only '
      'that)', () async {
    final store = _FakeStore(_draft, picked: const {kDraftPickedCurrency});
    final repo = _FakeRepo(serverModules: const ['wardrobe']);
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    final body = PreferencesRepository.patchBody(repo.patched!);
    expect(body['currency'], 'AED');
    expect(body.containsKey('locale'), isFalse);
    final prefs = c.read(preferencesControllerProvider);
    expect(prefs.currency, 'AED');
    expect(prefs.locale, 'en');
  });

  test('a failed pre-PATCH GET sends nothing and keeps the draft', () async {
    final store = _FakeStore(_draft, picked: const {});
    final repo = _FakeRepo(throwOnGet: true);
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    expect(repo.patched, isNull);
    expect(store.clearCount, 0);
    expect(await store.read(), isNotNull);
    // Nothing applied either.
    expect(c.read(shellLayoutControllerProvider).barSlots, kDefaultBarSlots);
    await c.read(enabledModulesControllerProvider.notifier).load();
    expect(
      c.read(enabledModulesControllerProvider),
      isNot(contains('utilities')),
    );
  });

  test('no draft → no patch, no clear', () async {
    final store = _FakeStore(null);
    final repo = _FakeRepo();
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    expect(repo.patched, isNull);
    expect(store.clearCount, 0);
  });

  test('failed patch keeps the draft for retry', () async {
    final store = _FakeStore(_draft);
    final repo = _FakeRepo(throwOnPatch: true);
    final c = _container(store, repo);

    await c.read(onboardingFlushServiceProvider).flushIfPending();

    expect(store.clearCount, 0);
    expect(await store.read(), isNotNull);
    // Nothing applied until the PATCH succeeds (a retry on a later start
    // must not overwrite layout edits made in between).
    expect(c.read(shellLayoutControllerProvider).barSlots, kDefaultBarSlots);
  });
}
