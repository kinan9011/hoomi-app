import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passkeys/types.dart';

import '../../core/offline/auth_purge.dart';

import '../../core/analytics/analytics_service.dart';
import '../../core/api/app_exception.dart';
import '../../core/api/auth_token_store.dart';
import '../../core/api/dio_provider.dart';
import '../../core/api/server_config_provider.dart';
import '../../core/auth/passkeys.dart';
import '../../core/env.dart';
import '../../core/logging/logs.dart';
import '../../core/notifications/notification_service.dart';
import '../_shared/enabled_modules_store.dart';
import '../dashboard/data/legacy_dashboard_prefs.dart'
    show kLegacyDashboardPrefKeys;
import '../preferences/data/preferences_controller.dart';
import 'data/auth_repository.dart';
import 'data/social_login.dart';
import 'models/auth_models.dart';
import '../onboarding/data/onboarding_flush_service.dart';
import '../settings/controllers/active_group_notifier.dart';
import '../../core/widgets/hidden_amount_text.dart';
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

/// Why the last auth action failed, so the UI can say something useful
/// instead of one generic "could not sign you in".
enum AuthErrorKind {
  /// 401 on login — wrong email or password.
  invalidCredentials,

  /// 401/400 on 2FA verify — wrong or expired code.
  invalidCode,

  /// 403 on login/register — the server has local (password) login off.
  localLoginDisabled,

  /// 403 on register — self-registration is off and no invite was given.
  registrationDisabled,

  /// 400 on register — the backend's password policy rejected it.
  passwordTooShort,

  /// 403 after sign-in — the server refuses this account (e.g. it requires
  /// two-factor enrollment).
  accessDenied,

  /// A provider sign-in (A1) came back with an error, or its one-time code
  /// was rejected/expired, or the app lost the flow (restarted meanwhile).
  socialLoginFailed,

  /// 429 — too many attempts; see [AuthState.retryAfter].
  rateLimited,

  /// Passkey sign-in was rejected, or this device has no passkey for the
  /// server.
  passkeyFailed,

  /// The server has passkeys off, or this device can't use them.
  passkeyUnavailable,

  /// The server could not be reached.
  network,

  /// Anything else (5xx, unexpected response).
  server,
}

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.errorMessage,
    this.errorKind,
    this.retryAfter,
    this.keepSignedIn = false,
    this.pendingEmail,
  });

  final AuthStatus status;
  final AuthUser? user;

  /// Which flow failed: `'login'`, `'register'` or `'twoFactor'`.
  final String? errorMessage;
  final AuthErrorKind? errorKind;

  /// Server-requested wait after a [AuthErrorKind.rateLimited] failure.
  final Duration? retryAfter;
  final bool keepSignedIn;
  final String? pendingEmail;

  AuthState copyWith({
    AuthStatus? status,
    AuthUser? user,
    String? errorMessage,
    AuthErrorKind? errorKind,
    bool clearError = false,
    bool? keepSignedIn,
    String? pendingEmail,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      errorKind: clearError ? null : (errorKind ?? this.errorKind),
      retryAfter: clearError ? null : retryAfter,
      keepSignedIn: keepSignedIn ?? this.keepSignedIn,
      pendingEmail: pendingEmail ?? this.pendingEmail,
    );
  }
}

/// Maps a failed auth call to an [AuthErrorKind]. [flow] decides what a
/// 401/403/400 means, since the same status differs per endpoint.
AuthErrorKind authErrorKindFor(Object error, {required String flow}) {
  if (error is AuthRateLimitedException) return AuthErrorKind.rateLimited;
  if (error is NetworkException) return AuthErrorKind.network;
  switch (flow) {
    case 'login':
      if (error is SessionExpiredException) {
        return AuthErrorKind.invalidCredentials;
      }
      if (error is ForbiddenException) return AuthErrorKind.localLoginDisabled;
    case 'register':
      if (error is ForbiddenException) {
        return error.message.toLowerCase().contains('local login')
            ? AuthErrorKind.localLoginDisabled
            : AuthErrorKind.registrationDisabled;
      }
      if (error is ValidationException) return AuthErrorKind.passwordTooShort;
    case 'twoFactor':
      if (error is SessionExpiredException || error is ValidationException) {
        return AuthErrorKind.invalidCode;
      }
    case 'social':
      if (error is SessionExpiredException || error is ValidationException) {
        return AuthErrorKind.socialLoginFailed;
      }
    case 'passkey':
      if (isPasskeyNotConfigured(error) ||
          error is DeviceNotSupportedException ||
          error is PasskeyUnsupportedException ||
          error is DomainNotAssociatedException) {
        return AuthErrorKind.passkeyUnavailable;
      }
      if (error is AuthenticatorException ||
          error is SessionExpiredException ||
          error is ValidationException) {
        return AuthErrorKind.passkeyFailed;
      }
  }
  return AuthErrorKind.server;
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
  bool _busy = false;

  // Provider sign-in in flight (A1): the PKCE verifier lives only in memory.
  String? _socialVerifier;
  bool _socialKeepSignedIn = false;
  Timer? _userFetchRetryTimer;
  int _userFetchRetryCount = 0;

  /// Persisted copy of the signed-in profile so a cold start without the
  /// server can open straight into the app (see [checkSession]).
  static const _userCacheKey = 'auth_user_cache_v1';
  AuthUser? _lastCachedUser;

  @override
  set state(AuthState value) {
    super.state = value;
    final user = value.user;
    if (user != null &&
        (value.status == AuthStatus.authenticated ||
            value.status == AuthStatus.blocked) &&
        user != _lastCachedUser) {
      _lastCachedUser = user;
      unawaited(_writeCachedUser(user));
    }
  }

  Future<void> _writeCachedUser(AuthUser user) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.setString(_userCacheKey, jsonEncode(user.toJson()));
    } catch (e) {
      printLog('[AuthController] cache user: $e');
    }
  }

  Future<AuthUser?> _readCachedUser() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getString(_userCacheKey);
      if (raw == null) return null;
      return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// Writes the in-memory token only when it changed: the provider notifies
  /// by identity, so re-writing an equal string would restart every provider
  /// that watches it (and its network loads).
  void _setActiveToken(String? token) {
    final notifier = read(activeAuthTokenProvider.notifier);
    if (notifier.state != token) notifier.state = token;
  }

  Future<void>? _checkInFlight;

  /// The router-owned provider and the splash screen both ask for a session
  /// check on a cold start; they share one run instead of racing two
  /// `GET /users/self`.
  Future<void> checkSession() => _checkInFlight ??= _checkSession()
      .whenComplete(() => _checkInFlight = null);

  Future<void> _checkSession() async {
    state = const AuthState(status: AuthStatus.checkingSession);

    String? storedToken;
    try {
      storedToken = await _tokenStore.readToken();
    } catch (e) {
      // Broken secure storage must not leave the splash up forever.
      printLog('[AuthController] checkSession readToken: $e');
    }
    if (storedToken == null || storedToken.isEmpty) {
      _setActiveToken(null);
      state = const AuthState(status: AuthStatus.unauthenticated);
      return;
    }

    _setActiveToken(storedToken);

    // Offline-first start: a token plus the last known profile is enough to
    // open the app. The profile is revalidated in the background, which also
    // handles an expired session or a block applied while we were away.
    final cached = await _readCachedUser();
    if (cached != null && !cached.isBlocked) {
      _lastCachedUser = cached;
      state = AuthState(
        status: AuthStatus.authenticated,
        user: cached,
        keepSignedIn: true,
      );
      unawaited(_revalidateSession(storedToken));
      return;
    }

    try {
      final user = await read(authRepositoryProvider).currentUser();
      _userFetchRetryTimer?.cancel();
      _userFetchRetryCount = 0;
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
      state = const AuthState(
        status: AuthStatus.authenticated,
        keepSignedIn: true,
      );
      _scheduleUserFetchRetry(storedToken);
    }
  }

  Future<void> _revalidateSession(String token) async {
    try {
      final user = await read(authRepositoryProvider).currentUser();
      if (!mounted || state.status != AuthStatus.authenticated) return;
      // Slow offline revalidation can outlive a sign-out + sign-in as someone
      // else; the old session's profile must not replace the new one.
      if (state.user != null && state.user!.id != user.id) return;
      _userFetchRetryTimer?.cancel();
      _userFetchRetryCount = 0;
      state = AuthState(
        status: user.isBlocked ? AuthStatus.blocked : AuthStatus.authenticated,
        user: user,
        keepSignedIn: true,
      );
      if (!user.isBlocked) _flushOnboardingDraft();
    } on SessionExpiredException {
      if (mounted) await forceLocalLogout();
    } catch (e) {
      printLog('[AuthController] revalidateSession offline: $e');
      if (mounted) _scheduleUserFetchRetry(token);
    }
  }

  Future<void> login({
    required String email,
    required String password,
    required bool keepSignedIn,
  }) async {
    if (_busy) return;
    _busy = true;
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
    } catch (e, st) {
      // Not only AppException: a malformed 200 body throws a TypeError, and
      // an uncaught one would leave the form stuck in "Signing in…".
      printError(e, st, '[AuthController] login failed');
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        errorKind: authErrorKindFor(e, flow: 'login'),
        retryAfter: e is AuthRateLimitedException ? e.retryAfter : null,
        keepSignedIn: keepSignedIn,
        pendingEmail: email,
      );
    } finally {
      _busy = false;
    }
  }

  /// Signs in with a discoverable passkey: the server issues a challenge, the
  /// platform sheet picks a passkey and signs it, the server returns a full
  /// session (a user-verified passkey satisfies 2FA). Cancelling the sheet
  /// returns to the form without an error.
  Future<void> loginWithPasskey({required bool keepSignedIn}) async {
    if (_busy) return;
    _busy = true;
    state = AuthState(
      status: AuthStatus.authenticating,
      keepSignedIn: keepSignedIn,
    );
    try {
      final repo = read(authRepositoryProvider);
      final options = passkeyOptions(await repo.beginPasskeyLogin());
      final assertion = await read(passkeyAuthenticatorProvider).authenticate(
        AuthenticateRequestType.fromJson(
          options,
          preferImmediatelyAvailableCredentials: false,
        ),
      );
      final response = await repo.finishPasskeyLogin(
        credential: assertion.toJson(),
        stayLoggedIn: keepSignedIn,
      );
      await _completeAuthenticatedSession(
        token: response.token,
        keepSignedIn: keepSignedIn,
      );
    } catch (e, st) {
      if (isPasskeyCancelled(e)) {
        state = AuthState(
          status: AuthStatus.unauthenticated,
          keepSignedIn: keepSignedIn,
        );
        return;
      }
      printError(e, st, '[AuthController] loginWithPasskey failed');
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        errorKind: authErrorKindFor(e, flow: 'passkey'),
        retryAfter: e is AuthRateLimitedException ? e.retryAfter : null,
        keepSignedIn: keepSignedIn,
      );
    } finally {
      _busy = false;
    }
  }

  /// Starts a provider sign-in (A1). Returns the URL to open in the external
  /// browser; it comes back through [completeSocialLogin].
  Uri beginSocialLogin(String slug, {required bool keepSignedIn}) {
    final pkce = Pkce.generate();
    _socialVerifier = pkce.verifier;
    _socialKeepSignedIn = keepSignedIn;
    return read(
      authRepositoryProvider,
    ).socialLoginUri(slug, codeChallenge: pkce.challenge);
  }

  /// Handles the `hoomi://auth/callback?code=…` (or `?error=…`) deep link:
  /// redeems the one-time code with the PKCE verifier, then continues like a
  /// password sign-in (2FA step if the account needs it).
  Future<void> completeSocialLogin(Uri callback) async {
    if (_busy || state.status == AuthStatus.authenticated) return;
    final verifier = _socialVerifier;
    final keepSignedIn = _socialKeepSignedIn;
    _socialVerifier = null;
    final code = callback.queryParameters['code'] ?? '';
    if (verifier == null || code.isEmpty) {
      // Provider error (`?error=auth_failed`), or the app was restarted while
      // the browser was open and the verifier is gone: start over.
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        errorKind: AuthErrorKind.socialLoginFailed,
        keepSignedIn: keepSignedIn,
      );
      return;
    }

    _busy = true;
    state = AuthState(
      status: AuthStatus.authenticating,
      keepSignedIn: keepSignedIn,
    );
    try {
      final response = await read(
        authRepositoryProvider,
      ).exchangeLoginCode(code: code, codeVerifier: verifier);
      if (response.twoFactorRequired) {
        _pendingToken = response.token;
        read(activeAuthTokenProvider.notifier).state = null;
        state = AuthState(
          status: AuthStatus.twoFactorRequired,
          keepSignedIn: keepSignedIn,
        );
        return;
      }
      await _completeAuthenticatedSession(
        token: response.token,
        keepSignedIn: keepSignedIn,
      );
    } catch (e, st) {
      printError(e, st, '[AuthController] completeSocialLogin failed');
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        errorKind: authErrorKindFor(e, flow: 'social'),
        retryAfter: e is AuthRateLimitedException ? e.retryAfter : null,
        keepSignedIn: keepSignedIn,
      );
    } finally {
      _busy = false;
    }
  }

  Future<void> register(RegisterRequest request) async {
    if (_busy) return;
    _busy = true;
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
    } catch (e, st) {
      printError(e, st, '[AuthController] register failed');
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'register',
        errorKind: authErrorKindFor(e, flow: 'register'),
        retryAfter: e is AuthRateLimitedException ? e.retryAfter : null,
        keepSignedIn: state.keepSignedIn,
        pendingEmail: request.email,
      );
    } finally {
      _busy = false;
    }
  }

  Future<void> verifyTwoFactor({
    required String method,
    required String code,
  }) async {
    if (_busy) return;
    final pendingToken = _pendingToken;
    if (pendingToken == null || pendingToken.isEmpty) {
      // Nothing to verify against (e.g. the app restarted mid-login): start
      // over from the sign-in form.
      state = AuthState(
        status: AuthStatus.unauthenticated,
        keepSignedIn: state.keepSignedIn,
        pendingEmail: state.pendingEmail,
      );
      return;
    }

    _busy = true;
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
    } catch (e, st) {
      printError(e, st, '[AuthController] verifyTwoFactor failed');
      state = AuthState(
        status: AuthStatus.twoFactorRequired,
        keepSignedIn: state.keepSignedIn,
        pendingEmail: state.pendingEmail,
        errorMessage: 'twoFactor',
        errorKind: authErrorKindFor(e, flow: 'twoFactor'),
        retryAfter: e is AuthRateLimitedException ? e.retryAfter : null,
      );
    } finally {
      _busy = false;
    }
  }

  /// Abandons a pending two-factor sign-in and returns to the login form.
  /// The partial token is dropped locally; it expires server-side.
  void cancelTwoFactor() {
    if (state.status != AuthStatus.twoFactorRequired) return;
    _pendingToken = null;
    state = AuthState(
      status: AuthStatus.unauthenticated,
      keepSignedIn: state.keepSignedIn,
      pendingEmail: state.pendingEmail,
    );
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

  /// Re-reads the signed-in account in place — no `checkingSession` detour,
  /// so the current screen stays up. Used by the blocked screen to pick up
  /// an admin's unblock.
  Future<void> refreshCurrentUser() async {
    if (state.status != AuthStatus.blocked &&
        state.status != AuthStatus.authenticated) {
      return;
    }
    try {
      final user = await read(authRepositoryProvider).currentUser();
      if (!mounted) return;
      final wasBlocked = state.status == AuthStatus.blocked;
      state = AuthState(
        status: user.isBlocked ? AuthStatus.blocked : AuthStatus.authenticated,
        user: user,
        keepSignedIn: state.keepSignedIn,
      );
      if (wasBlocked && !user.isBlocked) _flushOnboardingDraft();
    } on SessionExpiredException {
      if (mounted) await forceLocalLogout();
    } catch (e) {
      printLog('[AuthController] refreshCurrentUser failed: $e');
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
        if (mounted && state.status == AuthStatus.authenticated) {
          _userFetchRetryCount = 0;
          state = user.isBlocked
              ? AuthState(
                  status: AuthStatus.blocked,
                  user: user,
                  keepSignedIn: state.keepSignedIn,
                )
              : state.copyWith(user: user);
        }
      } on SessionExpiredException {
        if (mounted) await forceLocalLogout();
      } catch (e) {
        // Still offline — try again later (bounded by the retry cap).
        printLog('[AuthController] _scheduleUserFetchRetry still offline: $e');
        if (mounted) _scheduleUserFetchRetry(token);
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
      // The notification permission is asked here, once (remembered), not
      // at launch: the user has just signed in and has context for it.
      unawaited(_requestPermissionThenRegisterPush());
    } catch (e, st) {
      // The token was issued but the account could not be loaded. A 403 here
      // means the server refuses the account (e.g. 2FA enrollment required).
      printError(
        e,
        st,
        '[AuthController] _completeAuthenticatedSession failed',
      );
      await _clearSession();
      state = AuthState(
        status: AuthStatus.failure,
        errorMessage: 'login',
        errorKind: e is ForbiddenException
            ? AuthErrorKind.accessDenied
            : authErrorKindFor(e, flow: 'session'),
        keepSignedIn: keepSignedIn,
        pendingEmail: pendingEmail,
      );
    }
  }

  /// Asks for notification permission (once), then registers the FCM token
  /// with the backend. Both are fire-and-forget: failures are logged inside
  /// [NotificationService], never surfaced (T-75-02-01).
  Future<void> _requestPermissionThenRegisterPush() async {
    // Read before the first await: the container may be gone afterwards.
    final dio = read(dioProvider);
    await NotificationService.instance.requestPermissionIfNeeded();
    await NotificationService.instance.registerFcmToken(dio);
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
    // the previous user's X-Tenant header.
    read(activeGroupIdProvider.notifier).state = null;
    // Amounts revealed this session must not stay revealed for the next user.
    HiddenAmountText.resetReveals();
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.remove('active_group_id');
      await sp.remove(_userCacheKey);
      _lastCachedUser = null;
      await clearLastKnown();
    } catch (e) {
      printLog('[AuthController] _clearSession group reset failed: $e');
    }
    // Server prefs and the shell layout (Home, bar, sidebar) are per user.
    try {
      read(preferencesControllerProvider.notifier).clear();
      final sp = await SharedPreferences.getInstance();
      await sp.remove(Env.keyShellLayout);
      // Else the next user's first load migrates this user's old dashboard.
      for (final key in kLegacyDashboardPrefKeys) {
        await sp.remove(key);
      }
    } catch (e) {
      printLog('[AuthController] _clearSession prefs/layout reset: $e');
    }
    // Global-search history is per user (RecentSearchesStore writes it via
    // SharedPreferencesAsync, a different store from the legacy API above).
    try {
      await SharedPreferencesAsync().remove(Env.keyRecentSearches);
    } catch (e) {
      printLog('[AuthController] _clearSession recent searches: $e');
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
