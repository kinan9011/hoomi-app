import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/user_preferences.dart';
import 'preferences_api.dart';
import 'preferences_repository.dart';

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  return PreferencesRepository(PreferencesApi(ref.watch(dioProvider)));
});

class PreferencesController extends StateNotifier<UserPreferences> {
  PreferencesController(this._repo)
    : super(
        const UserPreferences(
          locale: '',
          currency: '',
          enabledModules: <String>[],
        ),
      );

  final PreferencesRepository _repo;

  // Bumped by every successful patch(). A load() that started before it drops its
  // (now stale) response instead of clobbering the freshly patched state —
  // the auth transition fires load() and the onboarding patch() concurrently.
  int _writes = 0;

  /// True once the server copy was fetched or saved. Until then [state] is a
  /// blank placeholder that must not be PATCHed back.
  bool loaded = false;

  /// Fetches server prefs. Never throws: the provider fires this before auth
  /// (401) and offline; on failure the previous state is kept.
  Future<void> load() async {
    final writesAtStart = _writes;
    try {
      final prefs = await _repo.get();
      if (!mounted || writesAtStart != _writes) return;
      loaded = true;
      state = prefs;
    } catch (e, st) {
      printError(e, st, '[PreferencesController] load failed');
    }
  }

  /// PATCHes [prefs] and adopts the server response. Throws on failure so
  /// callers (onboarding flush) can keep their draft for a retry.
  Future<void> patch(UserPreferences prefs) async {
    final saved = await _repo.patch(prefs);
    _writes++;
    loaded = true;
    if (mounted) state = saved;
  }

  /// PATCHes only `dashboard_layout` (the shell layout mirror), so a stale
  /// cached copy can't overwrite modules, locale or currency. Throws.
  Future<void> patchDashboardLayout(Map<String, dynamic> layout) async {
    final saved = await _repo.patchDashboardLayout(layout);
    _writes++;
    if (mounted) state = saved;
  }

  /// Logout: forget the previous account's copy; an in-flight [load] for it
  /// is dropped.
  void clear() {
    _writes++;
    loaded = false;
    state = const UserPreferences(
      locale: '',
      currency: '',
      enabledModules: <String>[],
    );
  }
}

final preferencesControllerProvider =
    StateNotifierProvider<PreferencesController, UserPreferences>((ref) {
      final c = PreferencesController(ref.watch(preferencesRepositoryProvider));
      // Fire-and-forget; load() swallows its own errors. AuthController
      // re-loads after every authenticated transition.
      c.load();
      return c;
    });
