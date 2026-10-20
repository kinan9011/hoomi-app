import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flush_service.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';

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
  _FakeRepo({this.throwOnPatch = false});
  final bool throwOnPatch;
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
    return prefs;
  }

  @override
  Future<UserPreferences> patchDashboardLayout(Map<String, dynamic> l) =>
      throw UnimplementedError();
}

ProviderContainer _container(_FakeStore store, _FakeRepo repo) {
  final c = ProviderContainer(
    overrides: [
      onboardingDraftStoreProvider.overrideWithValue(store),
      preferencesRepositoryProvider.overrideWithValue(repo),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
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
  });
}
