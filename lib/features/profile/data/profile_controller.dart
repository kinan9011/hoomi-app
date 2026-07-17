import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../settings/data/settings_repository.dart';
import '../models/profile_models.dart';

final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<AuthUser>>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ProfileController(
        repository: ref.read(settingsRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
        cancelToken: cancelToken,
      )..load();
    });

class ProfileController extends StateNotifier<AsyncValue<AuthUser>> {
  ProfileController({
    required SettingsRepository repository,
    required AuthController authController,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _authController = authController,
       _cancelToken = cancelToken,
       super(const AsyncLoading());

  final SettingsRepository _repository;
  final AuthController _authController;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final user = await _repository.fetchProfile(cancelToken: _cancelToken);
      state = AsyncData(user);
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, stack, '[ProfileController] load failed');
      state = AsyncError(error, stack);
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
        cancelToken: _cancelToken,
      );
      // Re-fetch to get full AuthUser (PUT returns partial shape — Pitfall 1).
      final updated = await _repository.fetchProfile(cancelToken: _cancelToken);
      // Keep auth state in sync (Pitfall 5).
      _authController.updateUser(updated);
      state = AsyncData(updated);
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, stack, '[ProfileController] save failed');
      state = AsyncError(error, stack);
      rethrow; // allow callers (_submit in EditProfileScreen) to surface the failure
    } catch (error, stack) {
      printError(error, stack, '[ProfileController] save failed');
      state = AsyncError(error, stack);
      rethrow; // allow callers (_submit in EditProfileScreen) to surface the failure
    }
  }
}
