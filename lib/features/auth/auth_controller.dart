import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/app_exception.dart';
import '../../core/api/auth_token_store.dart';
import '../../core/api/dio_provider.dart';
import '../../core/logging/logs.dart';
import 'data/auth_repository.dart';
import 'models/auth_models.dart';

enum AuthStatus {
  checkingSession,
  unauthenticated,
  authenticating,
  twoFactorRequired,
  authenticated,
  failure,
  blocked,
}

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.errorMessage,
    this.keepSignedIn = false,
    this.pendingEmail,
  });

  final AuthStatus status;
  final AuthUser? user;
  final String? errorMessage;
  final bool keepSignedIn;
  final String? pendingEmail;

  AuthState copyWith({
    AuthStatus? status,
    AuthUser? user,
    String? errorMessage,
    bool clearError = false,
    bool? keepSignedIn,
    String? pendingEmail,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      keepSignedIn: keepSignedIn ?? this.keepSignedIn,
      pendingEmail: pendingEmail ?? this.pendingEmail,
    );
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(
      read: ref.read,
      repository: ref.read(authRepositoryProvider),
      tokenStore: ref.read(authTokenStoreProvider),
    )..checkSession();
  },
);

class AuthController extends StateNotifier<AuthState> {
  AuthController({
    required this.read,
    required AuthRepository repository,
    required AuthTokenStore tokenStore,
  }) : _repository = repository,
       _tokenStore = tokenStore,
       super(const AuthState(status: AuthStatus.checkingSession));

  final T Function<T>(ProviderListenable<T> provider) read;
  final AuthRepository _repository;
  final AuthTokenStore _tokenStore;

  String? _pendingToken;
  Timer? _userFetchRetryTimer;

  Future<void> checkSession() async {
    state = const AuthState(status: AuthStatus.checkingSession);

    final storedToken = await _tokenStore.readToken();
    if (storedToken == null || storedToken.isEmpty) {
      read(activeAuthTokenProvider.notifier).state = null;
      state = const AuthState(status: AuthStatus.unauthenticated);
      return;
    }

    try {
      read(activeAuthTokenProvider.notifier).state = storedToken;
      final user = await _repository.currentUser();
      if (user.isBlocked) {
        state = AuthState(
          status: AuthStatus.blocked,
          user: user,
          keepSignedIn: true,
        );
        return;
      }
      state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
        keepSignedIn: true,
      );
    } on SessionExpiredException {
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      // Network/server error — token still valid, stay authenticated with cached state.
      printLog('[AuthController] checkSession network/server error: $e');
      read(activeAuthTokenProvider.notifier).state = storedToken;
      state = const AuthState(status: AuthStatus.authenticated, keepSignedIn: true);
      _scheduleUserFetchRetry(storedToken);
    }
  }

  Future<void> login({
    required String email,
    required String password,
    required bool keepSignedIn,
  }) async {
    state = AuthState(
      status: AuthStatus.authenticating,
      keepSignedIn: keepSignedIn,
      pendingEmail: email,
    );

    try {
      final response = await _repository.login(
        email: email,
        password: password,
        stayLoggedIn: keepSignedIn,
      );

      if (response.twoFactorRequired) {
        _pendingToken = response.token;
        read(activeAuthTokenProvider.notifier).state = null;
        state = AuthState(
          status: AuthStatus.twoFactorRequired,
          keepSignedIn: keepSignedIn,
          pendingEmail: email,
        );
        return;
      }

      await _completeAuthenticatedSession(
        token: response.token,
        keepSignedIn: keepSignedIn,
        pendingEmail: email,
      );
    } on AppException catch (e) {
      printError(e, null, '[AuthController] login failed');
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        keepSignedIn: keepSignedIn,
        pendingEmail: email,
      );
    }
  }

  Future<void> register(RegisterRequest request) async {
    state = state.copyWith(
      status: AuthStatus.authenticating,
      keepSignedIn: state.keepSignedIn,
      pendingEmail: request.email,
      clearError: true,
    );

    try {
      await _repository.register(request);
      state = AuthState(
        status: AuthStatus.unauthenticated,
        pendingEmail: request.email,
      );
    } on AppException catch (e) {
      printError(e, null, '[AuthController] register failed');
      state = state.copyWith(
        status: AuthStatus.failure,
        errorMessage: 'register',
      );
    }
  }

  Future<void> verifyTwoFactor({
    required String method,
    required String code,
  }) async {
    final pendingToken = _pendingToken;
    if (pendingToken == null || pendingToken.isEmpty) {
      state = state.copyWith(
        status: AuthStatus.failure,
        errorMessage: 'twoFactor',
      );
      return;
    }

    state = state.copyWith(status: AuthStatus.authenticating, clearError: true);

    try {
      final response = await _repository.verifyTwoFactor(
        pendingToken: pendingToken,
        method: method,
        code: code,
      );

      _pendingToken = null;
      await _completeAuthenticatedSession(
        token: response.token,
        keepSignedIn: state.keepSignedIn,
        pendingEmail: state.pendingEmail,
      );
    } on AppException catch (e) {
      printError(e, null, '[AuthController] verifyTwoFactor failed');
      state = AuthState(
        status: AuthStatus.twoFactorRequired,
        keepSignedIn: state.keepSignedIn,
        pendingEmail: state.pendingEmail,
        errorMessage: 'twoFactor',
      );
    }
  }

  Future<void> logout() async {
    try {
      await _repository.logout();
    } catch (e) {
      // Local logout still wins even if the backend call fails.
      printLog('[AuthController] logout backend call failed: $e');
    } finally {
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }

  /// Updates the cached user in auth state after a successful profile save.
  /// Call this after ProfileController.save() re-fetches the full AuthUser
  /// so that DashboardScreen greeting stays in sync (Pitfall 5 in RESEARCH.md).
  void updateUser(AuthUser user) {
    state = state.copyWith(user: user);
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  void _scheduleUserFetchRetry(String token) {
    _userFetchRetryTimer?.cancel();
    _userFetchRetryTimer = Timer(const Duration(seconds: 10), () async {
      if (!mounted) return;
      try {
        final user = await _repository.currentUser();
        if (mounted) state = state.copyWith(user: user);
      } catch (e) {
        // Still offline — leave state as-is.
        printLog('[AuthController] _scheduleUserFetchRetry still offline: $e');
      }
    });
  }

  @override
  void dispose() {
    _userFetchRetryTimer?.cancel();
    super.dispose();
  }

  Future<void> _completeAuthenticatedSession({
    required String token,
    required bool keepSignedIn,
    String? pendingEmail,
  }) async {
    try {
      read(activeAuthTokenProvider.notifier).state = token;
      if (keepSignedIn) {
        await _tokenStore.writeToken(token);
      } else {
        await _tokenStore.clearToken();
      }
      final user = await _repository.currentUser();
      if (user.isBlocked) {
        state = AuthState(
          status: AuthStatus.blocked,
          user: user,
          keepSignedIn: keepSignedIn,
        );
        return;
      }
      state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
        keepSignedIn: keepSignedIn,
        pendingEmail: pendingEmail,
      );
    } on SessionExpiredException catch (e) {
      printError(e, null, '[AuthController] _completeAuthenticatedSession session expired');
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    } on AppException catch (e) {
      printError(e, null, '[AuthController] _completeAuthenticatedSession failed');
      await _clearSession();
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        keepSignedIn: keepSignedIn,
        pendingEmail: pendingEmail,
      );
    }
  }

  Future<void> _clearSession() async {
    _pendingToken = null;
    read(activeAuthTokenProvider.notifier).state = null;
    await _tokenStore.clearToken();
  }
}
