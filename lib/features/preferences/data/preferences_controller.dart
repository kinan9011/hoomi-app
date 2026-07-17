import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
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

  /// True once `load()` has resolved (success or failure). Consumers that
  /// gate behavior on remote prefs — e.g. `auth_redirect._moduleRedirect` —
  /// should wait on this before reading `state.enabledModules`. The defaults
  /// (`locale: ''`, `currency: ''`) are empty until the first load completes.
  bool get loaded => state.locale.isNotEmpty && state.currency.isNotEmpty;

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
      // Fire-and-forget; consumers either re-render on state changes or gate
      // on `PreferencesController.loaded` (see auth_redirect._moduleRedirect).
      c.load();
      return c;
    });
