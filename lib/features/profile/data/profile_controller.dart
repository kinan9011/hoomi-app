import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../settings/data/settings_repository.dart';
import '../models/profile_models.dart';

final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<AuthUser>>(
  (ref) {
    return ProfileController(
      repository: ref.read(settingsRepositoryProvider),
      authController: ref.read(authControllerProvider.notifier),
    )..load();
  },
);

class ProfileController extends StateNotifier<AsyncValue<AuthUser>> {
  ProfileController({
    required SettingsRepository repository,
    required AuthController authController,
  }) : _repository = repository,
       _authController = authController,
       super(const AsyncLoading());

  final SettingsRepository _repository;
  final AuthController _authController;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final user = await _repository.fetchProfile();
      state = AsyncData(user);
    } catch (error, stack) {
      printError(error, stack, '[ProfileController] load failed');
      state = AsyncError(error, stack);
    }
  }

  Future<void> save({required String name, required String email}) async {
    final current = state.valueOrNull;
    if (current == null) return;

    state = const AsyncLoading();
    try {
      await _repository.updateProfile(
        UserUpdateRequest(name: name, email: email),
      );
      // Re-fetch to get full AuthUser (PUT returns partial shape — Pitfall 1).
      final updated = await _repository.fetchProfile();
      // Keep auth state in sync (Pitfall 5).
      _authController.updateUser(updated);
      state = AsyncData(updated);
    } catch (error, stack) {
      printError(error, stack, '[ProfileController] save failed');
      state = AsyncError(error, stack);
      rethrow; // allow callers (_submit in EditProfileScreen) to surface the failure
    }
  }
}
