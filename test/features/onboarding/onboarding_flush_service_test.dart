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
  _FakeStore(this._draft);
  UserPreferences? _draft;
  int clearCount = 0;

  @override
  Future<UserPreferences?> read() async => _draft;

  @override
  Future<void> clear() async {
    clearCount++;
    _draft = null;
  }

  @override
  Future<void> save(UserPreferences prefs) async => _draft = prefs;
}

class _FakeRepo implements PreferencesRepository {
  _FakeRepo({this.throwOnPatch = false, this.serverLayout});
  final bool throwOnPatch;
  // `dashboard_layout` the server already holds (echoed by the PATCH).
  final Map<String, dynamic>? serverLayout;
  UserPreferences? patched;

  @override
  Future<UserPreferences> get() async => const UserPreferences(
    locale: 'en',
    currency: 'USD',
    enabledModules: <String>[],
  );

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async {
    if (throwOnPatch) throw Exception('network');
    patched = prefs;
    final layout = serverLayout;
    return layout == null ? prefs : prefs.copyWith(dashboardLayout: layout);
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

ProviderContainer _container(_FakeStore store, _FakeRepo repo) {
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
