import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// Outcome of [AuthProvidersController.deleteProvider].
enum AuthProviderDeleteResult {
  deleted,

  /// Users signed in with the provider; delete again with `force` to
  /// disable it instead.
  hasLinkedUsers,
  failed,
}

class AuthProvidersState {
  const AuthProvidersState({
    required this.providers,
    this.sectionError,
    this.isSubmitting = false,
    this.deletingSlug,
    this.togglingSlug,
  });

  const AuthProvidersState.initial()
    : providers = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      deletingSlug = null,
      togglingSlug = null;

  final AsyncValue<List<AuthProvider>> providers;

  /// The last failed mutation's error; shown as localized text only.
  final Object? sectionError;
  final bool isSubmitting;
  final String? deletingSlug;
  final String? togglingSlug;

  AuthProvidersState copyWith({
    AsyncValue<List<AuthProvider>>? providers,
    Object? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? deletingSlug,
    bool clearDeletingSlug = false,
    String? togglingSlug,
    bool clearTogglingSlug = false,
  }) {
    return AuthProvidersState(
      providers: providers ?? this.providers,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingSlug: clearDeletingSlug
          ? null
          : (deletingSlug ?? this.deletingSlug),
      togglingSlug: clearTogglingSlug
          ? null
          : (togglingSlug ?? this.togglingSlug),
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

/// Builds a full PUT body from an existing provider: the backend replaces
/// every field, so anything not sent is cleared.
AuthProviderInput authProviderInputFrom(AuthProvider p) => AuthProviderInput(
  slug: p.slug,
  type: p.type,
  preset: p.preset,
  enabled: p.enabled,
  displayName: p.displayName,
  clientId: p.clientId,
  issuerUrl: p.issuerUrl,
  authUrl: p.authUrl,
  tokenUrl: p.tokenUrl,
  userinfoUrl: p.userinfoUrl,
  scopes: p.scopes,
  autoRegister: p.autoRegister,
  autoRedirect: p.autoRedirect,
  allowedDomains: p.allowedDomains,
  allowedGroups: p.allowedGroups,
  groupClaim: p.groupClaim,
  emailClaim: p.emailClaim.isEmpty ? 'email' : p.emailClaim,
  nameClaim: p.nameClaim.isEmpty ? 'name' : p.nameClaim,
  buttonText: p.buttonText,
);

class AuthProvidersController extends StateNotifier<AuthProvidersState> {
  AuthProvidersController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const AuthProvidersState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads providers. A refresh keeps the list on screen.
  Future<void> load() async {
    if (!state.providers.hasValue) {
      state = state.copyWith(providers: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchAuthProviders(
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(providers: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, stack);
    } catch (error, stack) {
      _onLoadError(error, stack);
    }
  }

  void _onLoadError(Object error, StackTrace stack) {
    printError(error, stack, '[AuthProvidersController] load failed');
    if (!mounted) return;
    state = state.providers.hasValue
        ? state.copyWith(sectionError: error)
        : state.copyWith(providers: AsyncError(error, stack));
  }

  void _replace(AuthProvider saved, {String? previousSlug}) {
    final current = state.providers.value ?? const <AuthProvider>[];
    final key = previousSlug ?? saved.slug;
    final exists = current.any((p) => p.slug == key);
    state = state.copyWith(
      providers: AsyncData(
        exists
            ? [for (final p in current) p.slug == key ? saved : p]
            : [...current, saved],
      ),
    );
  }

  /// Creates a provider. Returns true on success; errors land in
  /// [AuthProvidersState.sectionError].
  Future<bool> createProvider(AuthProviderInput input) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final created = await _repository.createAuthProvider(
        input,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      _replace(created);
      state = state.copyWith(isSubmitting: false);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onSubmitError(e, 'createProvider');
    } catch (error) {
      return _onSubmitError(error, 'createProvider');
    }
  }

  /// Updates the provider currently stored under [slug].
  Future<bool> updateProvider(String slug, AuthProviderInput input) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final updated = await _repository.updateAuthProvider(
        slug,
        input,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      _replace(updated, previousSlug: slug);
      state = state.copyWith(isSubmitting: false);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onSubmitError(e, 'updateProvider');
    } catch (error) {
      return _onSubmitError(error, 'updateProvider');
    }
  }

  bool _onSubmitError(Object error, String action) {
    printError(error, null, '[AuthProvidersController] $action failed');
    if (mounted) {
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
    return false;
  }

  /// Flips [AuthProvider.enabled] with a full PUT (empty secret keeps the
  /// stored one).
  Future<bool> setEnabled(AuthProvider provider, bool enabled) async {
    if (state.togglingSlug != null) return false;
    state = state.copyWith(
      togglingSlug: provider.slug,
      clearSectionError: true,
    );
    try {
      final updated = await _repository.updateAuthProvider(
        provider.slug,
        authProviderInputFrom(provider).copyWith(enabled: enabled),
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      _replace(updated, previousSlug: provider.slug);
      state = state.copyWith(clearTogglingSlug: true);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onToggleError(e);
    } catch (error) {
      return _onToggleError(error);
    }
  }

  bool _onToggleError(Object error) {
    printError(error, null, '[AuthProvidersController] setEnabled failed');
    if (mounted) {
      state = state.copyWith(clearTogglingSlug: true, sectionError: error);
    }
    return false;
  }

  /// Deletes [slug]. With [force] a provider that still has linked users is
  /// disabled instead (the backend keeps their accounts).
  Future<AuthProviderDeleteResult> deleteProvider(
    String slug, {
    bool force = false,
  }) async {
    if (state.deletingSlug != null) return AuthProviderDeleteResult.failed;
    state = state.copyWith(deletingSlug: slug, clearSectionError: true);
    try {
      await _repository.deleteAuthProvider(
        slug,
        force: force,
        cancelToken: _cancelToken,
      );
      if (!mounted) return AuthProviderDeleteResult.failed;
      state = state.copyWith(clearDeletingSlug: true);
      // A forced delete may only disable the provider: reload for truth.
      await load();
      return AuthProviderDeleteResult.deleted;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return AuthProviderDeleteResult.failed;
      }
      return _onDeleteError(e, force);
    } catch (error) {
      return _onDeleteError(error, force);
    }
  }

  AuthProviderDeleteResult _onDeleteError(Object error, bool force) {
    printError(error, null, '[AuthProvidersController] deleteProvider failed');
    if (!mounted) return AuthProviderDeleteResult.failed;
    // The backend answers 409 for every delete failure, including linked
    // users; only an unforced 409 is worth offering "disable instead".
    if (!force && error is ConflictException) {
      state = state.copyWith(clearDeletingSlug: true);
      return AuthProviderDeleteResult.hasLinkedUsers;
    }
    state = state.copyWith(clearDeletingSlug: true, sectionError: error);
    return AuthProviderDeleteResult.failed;
  }

  void clearError() => state = state.copyWith(clearSectionError: true);
}
