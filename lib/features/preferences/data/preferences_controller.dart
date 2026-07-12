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
      : super(const UserPreferences(
          locale: 'en',
          currency: 'USD',
          enabledModules: <String>[],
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
  c.load(); // fire-and-forget; consumers re-render on state changes.
  return c;
});