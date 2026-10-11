import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/offline/auth_purge.dart';

import '../../core/analytics/analytics_service.dart';
import '../../core/api/app_exception.dart';
import '../../core/api/auth_token_store.dart';
import '../../core/api/dio_provider.dart';
import '../../core/api/server_config_provider.dart';
import '../../core/logging/logs.dart';
import '../../core/notifications/notification_service.dart';
import '../_shared/enabled_modules_store.dart';
import '../preferences/data/preferences_controller.dart';
import 'data/auth_repository.dart';
import 'models/auth_models.dart';
import '../onboarding/data/onboarding_flush_service.dart';
import '../settings/controllers/active_group_notifier.dart';
import '../../core/offline/last_known_cache.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    final controller = AuthController(
      read: ref.read,
      tokenStore: ref.read(authTokenStoreProvider),
    );
    // Defer checkSession until server config has loaded so the correct
    // base URL (not the compile-time default) is used for the first request.
    ref.listen<AsyncValue<ServerConfigState>>(serverConfigControllerProvider, (
      previous,
      next,
    ) {
      if (previous is! AsyncData && next is AsyncData) {
        controller.checkSession();
      }
    }, fireImmediately: true);
    return controller;
  },
);

class AuthController extends StateNotifier<AuthState> {
  AuthController({required this.read, required AuthTokenStore tokenStore})
    : _tokenStore = tokenStore,
      super(const AuthState(status: AuthStatus.checkingSession));

  final T Function<T>(ProviderListenable<T> provider) read;
  final AuthTokenStore _tokenStore;

  String? _pendingToken;
  Timer? _userFetchRetryTimer;
  int _userFetchRetryCount = 0;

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
      final user = await read(authRepositoryProvider).currentUser();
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
      _flushOnboardingDraft();
    } on SessionExpiredException {
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      // Network/server error — token still valid, stay authenticated with cached state.
      printLog('[AuthController] checkSession network/server error: $e');
      read(activeAuthTokenProvider.notifier).state = storedToken;
      state = const AuthState(
        status: AuthStatus.authenticated,
        keepSignedIn: true,
      );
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
      final response = await read(
        authRepositoryProvider,
      ).login(email: email, password: password, stayLoggedIn: keepSignedIn);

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
      await read(authRepositoryProvider).register(request);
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
      final response = await read(
        authRepositoryProvider,
      ).verifyTwoFactor(pendingToken: pendingToken, method: method, code: code);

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
      await read(authRepositoryProvider).logout();
    } catch (e) {
      // Local logout still wins even if the backend call fails.
      printLog('[AuthController] logout backend call failed: $e');
    } finally {
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }

  /// Local-only logout — clears token and sets unauthenticated WITHOUT a
  /// backend network call.
  ///
  /// Used exclusively by AuthInterceptor's onLogout callback to avoid a
  /// QueuedInterceptor deadlock: the interceptor's onError handler cannot
  /// issue new requests through the same Dio instance.
  Future<void> forceLocalLogout() async {
    await _clearSession();
    state = const AuthState(status: AuthStatus.unauthenticated);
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
    if (_userFetchRetryCount >= 5) {
      printLog(
        '[AuthController] _scheduleUserFetchRetry: max retries reached, giving up',
      );
      return;
    }
    final delaySec = (2 * (1 << _userFetchRetryCount.clamp(0, 5))).clamp(2, 64);
    _userFetchRetryCount++;
    _userFetchRetryTimer = Timer(Duration(seconds: delaySec), () async {
      if (!mounted) return;
      try {
        final user = await read(authRepositoryProvider).currentUser();
        if (mounted) {
          _userFetchRetryCount = 0;
          state = state.copyWith(user: user);
        }
      } catch (e) {
        // Still offline — leave state as-is.
        printLog('[AuthController] _scheduleUserFetchRetry still offline: $e');
      }
    });
  }

  @override
  void dispose() {
    _userFetchRetryTimer?.cancel();
    _userFetchRetryCount = 0;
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
      final user = await read(authRepositoryProvider).currentUser();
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
      _flushOnboardingDraft();
      AnalyticsService.instance.logEvent('login');
      // Register FCM token with backend (fire-and-forget; failure is logged,
      // not surfaced to the user — T-75-02-01 mitigation).
      unawaited(
        NotificationService.instance.registerFcmToken(read(dioProvider)),
      );
    } on SessionExpiredException catch (e) {
      printError(
        e,
        null,
        '[AuthController] _completeAuthenticatedSession session expired',
      );
      await _clearSession();
      state = const AuthState(status: AuthStatus.unauthenticated);
    } on AppException catch (e) {
      printError(
        e,
        null,
        '[AuthController] _completeAuthenticatedSession failed',
      );
      await _clearSession();
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        keepSignedIn: keepSignedIn,
        pendingEmail: pendingEmail,
      );
    }
  }

  /// Fire-and-forget flush of any pending onboarding draft to the backend once
  /// authenticated. Never blocks or fails the auth flow (Phase 137).
  void _flushOnboardingDraft() {
    unawaited(read(onboardingFlushServiceProvider).flushIfPending());
    // ponytail: the initial PreferencesController.load() fires before auth and
    // 401s. For users with no onboarding draft, nothing else populates prefs.
    // Re-fire after every authenticated transition.
    // ponytail: one-time backfill of enabled modules from server prefs into
    // the local module store so existing installs don't have to re-pick.
    // Backfill must wait for the prefs load, else it reads empty prefs.
    unawaited(_reloadPrefsThenBackfill());
  }

  Future<void> _reloadPrefsThenBackfill() async {
    await read(preferencesControllerProvider.notifier).load();
    await _backfillLocalModules();
  }

  Future<void> _backfillLocalModules() async {
    final prefs = read(preferencesControllerProvider);
    final notifier = read(enabledModulesControllerProvider.notifier);
    await notifier.backfillFromServerPrefs(prefs.enabledModules);
  }

  Future<void> _clearSession() async {
    _pendingToken = null;
    read(activeAuthTokenProvider.notifier).state = null;
    await _tokenStore.clearToken();
    // Drop the active group so the next user of a shared device doesn't send
    // the previous user's X-Group-Id header.
    read(activeGroupIdProvider.notifier).state = null;
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.remove('active_group_id');
      await clearLastKnown();
    } catch (e) {
      printLog('[AuthController] _clearSession group reset failed: $e');
    }
    // F-022 audit: wipe per-user Drift state so the next user of a shared
    // device cannot read the previous user's inventory, queued mutations,
    // conflict history, or attachment upload queue. Failure is logged but
    // never blocks logout — local cache cannot leak worse than the in-memory
    // AuthState already does on logout.
    try {
      await read(authPurgeProvider).call();
    } catch (e) {
      printLog('[AuthController] _clearSession purge failed (non-fatal): $e');
    }
    // F-022 audit: deregister the FCM token with the backend so the old
    // device stops receiving push notifications. Fire-and-forget; the helper
    // logs internally.
    unawaited(
      NotificationService.instance.unregisterFcmToken(
        // Use the active Dio instance from the provider — AuthInterceptor
        // may have already cleared the in-memory token, so this request
        // may 401; the helper treats 4xx (except 401) as benign.
        read(dioProvider),
      ),
    );
  }
}
