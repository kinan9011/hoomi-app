import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class AuthProvidersState {
  const AuthProvidersState({
    required this.providers,
    this.sectionError,
    this.isSubmitting = false,
    this.deletingId,
  });

  const AuthProvidersState.initial()
    : providers = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      deletingId = null;

  final AsyncValue<List<AuthProvider>> providers;
  final String? sectionError;
  final bool isSubmitting;
  final String? deletingId;

  AuthProvidersState copyWith({
    AsyncValue<List<AuthProvider>>? providers,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return AuthProvidersState(
      providers: providers ?? this.providers,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final authProvidersControllerProvider =
    StateNotifierProvider<AuthProvidersController, AuthProvidersState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AuthProvidersController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class AuthProvidersController extends StateNotifier<AuthProvidersState> {
  AuthProvidersController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const AuthProvidersState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(providers: const AsyncLoading());
    try {
      final data = await _repository.fetchAuthProviders(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(providers: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[AuthProvidersController] load failed');
      state = state.copyWith(providers: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[AuthProvidersController] load failed');
      state = state.copyWith(providers: AsyncError(error, stack));
    }
  }

  Future<void> createProvider(AuthProviderInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.createAuthProvider(input, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AuthProvidersController] createProvider failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[AuthProvidersController] createProvider failed',
      );
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> updateProvider(String id, AuthProviderInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateAuthProvider(
        id,
        input,
        cancelToken: _cancelToken,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AuthProvidersController] updateProvider failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[AuthProvidersController] updateProvider failed',
      );
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> deleteProvider(String id) async {
    if (state.deletingId == id) return;
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteAuthProvider(id, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AuthProvidersController] deleteProvider failed');
      state = state.copyWith(clearDeletingId: true, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[AuthProvidersController] deleteProvider failed',
      );
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearDeletingId: true);
  }
}
