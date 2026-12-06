import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../settings/data/settings_repository.dart';
import '../models/profile_models.dart';
import '../models/security_models.dart';

/// Scoped to the signed-in user, so switching accounts never shows the
/// previous user's profile. Starts from the user the auth state already holds
/// and refreshes from the server in the background.
final profileControllerProvider =
    StateNotifierProvider.autoDispose<ProfileController, AsyncValue<AuthUser>>((
      ref,
    ) {
      ref.watch(authControllerProvider.select((s) => s.user?.id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ProfileController(
        repository: ref.read(settingsRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
        cancelToken: cancelToken,
        initialUser: ref.read(authControllerProvider).user,
      )..load();
    });

class ProfileController extends StateNotifier<AsyncValue<AuthUser>> {
  ProfileController({
    required SettingsRepository repository,
    required AuthController authController,
    required CancelToken cancelToken,
    AuthUser? initialUser,
  }) : _repository = repository,
       _authController = authController,
       _cancelToken = cancelToken,
       super(
         initialUser == null ? const AsyncLoading() : AsyncData(initialUser),
       );

  final SettingsRepository _repository;
  final AuthController _authController;
  final CancelToken _cancelToken;

  /// Refreshes from the server. Keeps showing the current user while loading;
  /// a failed refresh only surfaces an error when nothing is on screen yet.
  Future<void> load() async {
    state = const AsyncLoading<AuthUser>().copyWithPrevious(state);
    try {
      final user = await _repository.fetchProfile(cancelToken: _cancelToken);
      if (mounted) state = AsyncData(user);
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      _loadFailed(error, stack);
    } catch (error, stack) {
      _loadFailed(error, stack);
    }
  }

  void _loadFailed(Object error, StackTrace stack) {
    printError(error, stack, '[ProfileController] load failed');
    if (!mounted) return;
    final current = state.valueOrNull;
    state = current == null ? AsyncError(error, stack) : AsyncData(current);
  }

  /// Saves name and email. Throws on failure and leaves the shown profile
  /// untouched, so the caller can report the error and the user can retry.
  /// An email change needs [reauth] (403 `reauth_required`); a taken email is
  /// 409 `email_taken`, invalid fields are 422 with `fields`.
  Future<void> save({
    required String name,
    required String email,
    ReauthCredentials? reauth,
  }) async {
    try {
      // updateProfile re-fetches the full AuthUser (PUT returns a partial
      // shape — Pitfall 1).
      final updated = await _repository.updateProfile(
        UserUpdateRequest(
          name: name,
          email: email,
          password: reauth?.password,
          code: reauth?.code,
        ),
        cancelToken: _cancelToken,
      );
      // Keep auth state in sync (Pitfall 5).
      _authController.updateUser(updated);
      if (mounted) state = AsyncData(updated);
    } catch (error, stack) {
      printError(error, stack, '[ProfileController] save failed');
      rethrow; // allow callers (_submit in EditProfileScreen) to surface the failure
    }
  }
}
