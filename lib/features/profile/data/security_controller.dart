import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passkeys/types.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/auth/passkeys.dart';
import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../models/security_models.dart';
import 'security_repository.dart';

// ---------------------------------------------------------------------------
// TotpStep — idle shows the status card, setup shows QR + code entry.
// ---------------------------------------------------------------------------

enum TotpStep { idle, setup }

/// How adding a passkey ended.
enum PasskeyAddOutcome { added, cancelled, alreadyAdded, unavailable, failed }

/// True for the server's 403 `reauth_required` (PR2): the action needs the
/// password or a 2FA code. Callers prompt and retry (see `withReauth`).
bool isReauthRequired(Object error) =>
    error is AppException && error.code == 'reauth_required';

// ---------------------------------------------------------------------------
// SecurityState
// ---------------------------------------------------------------------------

class SecurityState {
  const SecurityState({
    required this.status,
    required this.authLinks,
    this.totpStep = TotpStep.idle,
    this.pendingSetup,
    this.isDeleting = false,
    this.sessions = const AsyncLoading(),
    this.securityEvents = const AsyncLoading(),
    this.hasMoreEvents = false,
    this.passkeys = const [],
    this.availableProviders = const [],
  });

  const SecurityState.initial()
    : status = const AsyncLoading(),
      authLinks = const AsyncLoading(),
      totpStep = TotpStep.idle,
      pendingSetup = null,
      isDeleting = false,
      sessions = const AsyncLoading(),
      securityEvents = const AsyncLoading(),
      hasMoreEvents = false,
      passkeys = const [],
      availableProviders = const [];

  final AsyncValue<TwoFactorStatus> status;
  final AsyncValue<List<AuthLink>> authLinks;
  final TotpStep totpStep;
  final TotpSetupResponse? pendingSetup;
  final bool isDeleting;

  /// Loaded lazily when the user expands the section. `AsyncLoading` without
  /// a previous value means "never requested".
  final AsyncValue<List<UserSession>> sessions;
  final AsyncValue<List<SecurityEvent>> securityEvents;

  /// The last events page was full, so `?before=` may find older ones.
  final bool hasMoreEvents;

  /// Registered passkeys; only fetched when the 2FA status counts some.
  final List<WebAuthnCredential> passkeys;

  /// Providers the user could still link (PR6); empty on failure.
  final List<AvailableAuthProvider> availableProviders;

  SecurityState copyWith({
    AsyncValue<TwoFactorStatus>? status,
    AsyncValue<List<AuthLink>>? authLinks,
    TotpStep? totpStep,
    TotpSetupResponse? pendingSetup,
    bool clearPendingSetup = false,
    bool? isDeleting,
    AsyncValue<List<UserSession>>? sessions,
    AsyncValue<List<SecurityEvent>>? securityEvents,
    bool? hasMoreEvents,
    List<WebAuthnCredential>? passkeys,
    List<AvailableAuthProvider>? availableProviders,
  }) {
    return SecurityState(
      status: status ?? this.status,
      authLinks: authLinks ?? this.authLinks,
      totpStep: totpStep ?? this.totpStep,
      pendingSetup: clearPendingSetup
          ? null
          : (pendingSetup ?? this.pendingSetup),
      isDeleting: isDeleting ?? this.isDeleting,
      sessions: sessions ?? this.sessions,
      securityEvents: securityEvents ?? this.securityEvents,
      hasMoreEvents: hasMoreEvents ?? this.hasMoreEvents,
      passkeys: passkeys ?? this.passkeys,
      availableProviders: availableProviders ?? this.availableProviders,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Scoped to the signed-in user: a different account gets a fresh controller,
/// and leaving the security screen drops the state (and any pending QR secret).
final securityControllerProvider =
    StateNotifierProvider.autoDispose<SecurityController, SecurityState>((ref) {
      ref.watch(authControllerProvider.select((s) => s.user?.id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SecurityController(
        repository: ref.read(securityRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
        authenticator: ref.read(passkeyAuthenticatorProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ---------------------------------------------------------------------------
// SecurityController
// ---------------------------------------------------------------------------

/// Actions return their result (or `false`/`null` on failure) so the widget
/// that started them can show feedback right where the user is looking.
class SecurityController extends StateNotifier<SecurityState> {
  SecurityController({
    required SecurityRepository repository,
    required AuthController authController,
    required CancelToken cancelToken,
    PasskeyAuthenticatorInterface? authenticator,
  }) : _repository = repository,
       _authController = authController,
       _authenticator = authenticator,
       _cancelToken = cancelToken,
       super(const SecurityState.initial());

  final SecurityRepository _repository;
  final AuthController _authController;
  final PasskeyAuthenticatorInterface? _authenticator;
  final CancelToken _cancelToken;

  // ---- Loading -------------------------------------------------------------

  /// Loads 2FA status and linked accounts; on refresh also reloads the
  /// sessions/events sections the user has already opened.
  Future<void> load() async {
    state = state.copyWith(
      status: const AsyncLoading<TwoFactorStatus>().copyWithPrevious(
        state.status,
      ),
      authLinks: const AsyncLoading<List<AuthLink>>().copyWithPrevious(
        state.authLinks,
      ),
    );
    await Future.wait([
      _loadStatus(),
      _loadAuthLinks(),
      _loadAvailableProviders(),
      if (_wasRequested(state.sessions)) loadSessions(),
      if (_wasRequested(state.securityEvents)) loadSecurityEvents(),
    ]);
  }

  static bool _wasRequested(AsyncValue<Object?> value) =>
      value.hasValue || value.hasError;

  Future<void> _loadStatus() async {
    final result = await _fetch(
      'loadStatus',
      () => _repository.fetch2FAStatus(cancelToken: _cancelToken),
    );
    if (result == null || !mounted) return;
    state = state.copyWith(status: result);
    if ((result.valueOrNull?.webauthnCount ?? 0) > 0) {
      await loadPasskeys();
    } else if (result.hasValue) {
      state = state.copyWith(passkeys: const []);
    }
  }

  Future<void> loadPasskeys() async {
    final result = await _fetch(
      'loadPasskeys',
      () => _repository.fetchPasskeys(cancelToken: _cancelToken),
    );
    final passkeys = result?.valueOrNull;
    if (passkeys != null && mounted) {
      state = state.copyWith(passkeys: passkeys);
    }
  }

  Future<void> _loadAvailableProviders() async {
    final result = await _fetch(
      'loadAvailableProviders',
      () => _repository.fetchAvailableAuthProviders(cancelToken: _cancelToken),
    );
    if (result != null && mounted) {
      state = state.copyWith(
        availableProviders: result.valueOrNull ?? const [],
      );
    }
  }

  Future<void> _loadAuthLinks() async {
    final result = await _fetch(
      'loadAuthLinks',
      () => _repository.fetchAuthLinks(cancelToken: _cancelToken),
    );
    if (result != null && mounted) state = state.copyWith(authLinks: result);
  }

  Future<void> loadSessions() async {
    state = state.copyWith(
      sessions: const AsyncLoading<List<UserSession>>().copyWithPrevious(
        state.sessions,
      ),
    );
    final result = await _fetch(
      'loadSessions',
      () => _repository.fetchSessions(cancelToken: _cancelToken),
    );
    if (result != null && mounted) state = state.copyWith(sessions: result);
  }

  Future<void> loadSecurityEvents() async {
    state = state.copyWith(
      securityEvents: const AsyncLoading<List<SecurityEvent>>()
          .copyWithPrevious(state.securityEvents),
    );
    final result = await _fetch(
      'loadSecurityEvents',
      () => _repository.fetchSecurityEvents(cancelToken: _cancelToken),
    );
    if (result != null && mounted) {
      state = state.copyWith(
        securityEvents: result,
        hasMoreEvents:
            (result.valueOrNull?.length ?? 0) >= securityEventsPageSize,
      );
    }
  }

  /// Appends the next page (`?before=` the oldest loaded event). Returns false
  /// when the request failed; the loaded events stay.
  Future<bool> loadMoreSecurityEvents() async {
    final loaded = state.securityEvents.valueOrNull;
    if (loaded == null || loaded.isEmpty) return false;
    final result = await _fetch(
      'loadMoreSecurityEvents',
      () => _repository.fetchSecurityEvents(
        before: loaded.last.createdAt,
        cancelToken: _cancelToken,
      ),
    );
    final older = result?.valueOrNull;
    if (older == null) return false;
    if (mounted) {
      state = state.copyWith(
        securityEvents: AsyncData([...loaded, ...older]),
        hasMoreEvents: older.length >= securityEventsPageSize,
      );
    }
    return true;
  }

  // ---- Sessions ------------------------------------------------------------

  Future<bool> revokeSession(String sessionId) async {
    final ok = await _attempt(
      'revokeSession',
      () => _repository.revokeSession(sessionId, cancelToken: _cancelToken),
    );
    if (ok && mounted) {
      final current = state.sessions.valueOrNull;
      if (current != null) {
        state = state.copyWith(
          sessions: AsyncData(
            current.where((session) => session.id != sessionId).toList(),
          ),
        );
      }
    }
    return ok;
  }

  /// Signs out every other device. Returns how many sessions ended, or null
  /// on failure.
  Future<int?> revokeOtherSessions() async {
    int? revoked;
    final ok = await _attempt('revokeOtherSessions', () async {
      revoked = await _repository.revokeOtherSessions(
        cancelToken: _cancelToken,
      );
    });
    if (!ok) return null;
    if (mounted) {
      final current = state.sessions.valueOrNull;
      if (current != null) {
        state = state.copyWith(
          sessions: AsyncData(current.where((s) => s.isCurrent).toList()),
        );
      }
    }
    return revoked;
  }

  // ---- TOTP ----------------------------------------------------------------

  Future<bool> setupTotp() async {
    TotpSetupResponse? result;
    final ok = await _attempt('setupTotp', () async {
      result = await _repository.setupTotp(cancelToken: _cancelToken);
    });
    if (ok && mounted) {
      state = state.copyWith(totpStep: TotpStep.setup, pendingSetup: result);
    }
    return ok;
  }

  /// Leaves the setup flow without enabling TOTP. The unverified secret stays
  /// on the server until the next setup call replaces it.
  void cancelTotpSetup() {
    state = state.copyWith(totpStep: TotpStep.idle, clearPendingSetup: true);
  }

  /// Returns the one-time recovery codes, or `null` when the code was wrong
  /// or the request failed (the setup step stays open for another try).
  Future<List<String>?> verifyTotp(String code) async {
    List<String>? codes;
    final ok = await _attempt('verifyTotp', () async {
      codes = await _repository.verifyTotp(code, cancelToken: _cancelToken);
    });
    if (!ok) return null;
    if (!mounted) return codes;
    final previous = state.status.valueOrNull;
    state = state.copyWith(
      totpStep: TotpStep.idle,
      clearPendingSetup: true,
      status: previous == null
          ? null
          : AsyncData(
              previous.copyWith(
                totpEnabled: true,
                recoveryCodesRemaining: codes!.length,
              ),
            ),
    );
    await _loadStatus();
    return codes;
  }

  /// Throws when the server wants [reauth] (see [isReauthRequired]).
  Future<bool> disableTotp({ReauthCredentials? reauth}) async {
    final ok = await _attempt(
      'disableTotp',
      () => _repository.disableTotp(reauth: reauth, cancelToken: _cancelToken),
    );
    if (ok && mounted) {
      state = state.copyWith(totpStep: TotpStep.idle, clearPendingSetup: true);
      await _loadStatus();
    }
    return ok;
  }

  /// Returns the new codes (old ones stop working), or `null` on failure.
  /// Throws when the server wants [reauth] (see [isReauthRequired]).
  Future<List<String>?> regenerateRecoveryCodes({
    ReauthCredentials? reauth,
  }) async {
    List<String>? codes;
    final ok = await _attempt('regenerateRecoveryCodes', () async {
      codes = await _repository.regenerateRecoveryCodes(
        reauth: reauth,
        cancelToken: _cancelToken,
      );
    });
    if (!ok) return null;
    await _loadStatus();
    return codes;
  }

  // ---- Passkeys ------------------------------------------------------------

  /// Runs the platform passkey ceremony and stores the new passkey. Returns
  /// the outcome plus recovery codes when this was the first second factor.
  /// Throws when the server wants [reauth] (see [isReauthRequired]).
  Future<(PasskeyAddOutcome, List<String>)> addPasskey({
    required String name,
    ReauthCredentials? reauth,
  }) async {
    final authenticator = _authenticator;
    if (authenticator == null) {
      return (PasskeyAddOutcome.unavailable, <String>[]);
    }
    try {
      final options = passkeyOptions(
        await _repository.beginPasskeyRegistration(
          reauth: reauth,
          cancelToken: _cancelToken,
        ),
      );
      final created = await authenticator.register(
        RegisterRequestType.fromJson(options),
      );
      final codes = await _repository.finishPasskeyRegistration(
        name: name,
        credential: created.toJson(),
        cancelToken: _cancelToken,
      );
      if (mounted) await _loadStatus();
      return (PasskeyAddOutcome.added, codes);
    } catch (error, stack) {
      if (isReauthRequired(error)) rethrow;
      if (isPasskeyCancelled(error)) {
        return (PasskeyAddOutcome.cancelled, <String>[]);
      }
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return (PasskeyAddOutcome.cancelled, <String>[]);
      }
      printError(error, stack, '[SecurityController] addPasskey failed');
      return switch (error) {
        ExcludeCredentialsCanNotBeRegisteredException() => (
          PasskeyAddOutcome.alreadyAdded,
          <String>[],
        ),
        DeviceNotSupportedException() ||
        PasskeyUnsupportedException() ||
        DomainNotAssociatedException() ||
        NoCreateOptionException() => (
          PasskeyAddOutcome.unavailable,
          <String>[],
        ),
        _ when isPasskeyNotConfigured(error) => (
          PasskeyAddOutcome.unavailable,
          <String>[],
        ),
        _ => (PasskeyAddOutcome.failed, <String>[]),
      };
    }
  }

  Future<bool> renamePasskey(String id, String name) async {
    final ok = await _attempt(
      'renamePasskey',
      () => _repository.renamePasskey(id, name, cancelToken: _cancelToken),
    );
    if (ok && mounted) {
      state = state.copyWith(
        passkeys: [
          for (final p in state.passkeys)
            p.id == id ? p.copyWith(name: name) : p,
        ],
      );
    }
    return ok;
  }

  /// Throws when the server wants [reauth] (see [isReauthRequired]).
  Future<bool> deletePasskey(String id, {ReauthCredentials? reauth}) async {
    final ok = await _attempt(
      'deletePasskey',
      () => _repository.deletePasskey(
        id,
        reauth: reauth,
        cancelToken: _cancelToken,
      ),
    );
    if (ok && mounted) {
      state = state.copyWith(
        passkeys: state.passkeys.where((p) => p.id != id).toList(),
      );
      await _loadStatus();
    }
    return ok;
  }

  // ---- Auth links ----------------------------------------------------------

  Future<bool> deleteAuthLink(String id) async {
    final ok = await _attempt(
      'deleteAuthLink',
      () => _repository.deleteAuthLink(id, cancelToken: _cancelToken),
    );
    final current = ok && mounted ? state.authLinks.valueOrNull : null;
    if (current != null) {
      state = state.copyWith(
        authLinks: AsyncData(current.where((link) => link.id != id).toList()),
      );
    }
    return ok;
  }

  // ---- Account deletion ----------------------------------------------------

  /// Deletes the account then calls logout().
  /// GoRouter listens to authControllerProvider; logout() → unauthenticated → redirect.
  /// Throws when the server wants [reauth] (see [isReauthRequired]).
  Future<bool> deleteAccount({ReauthCredentials? reauth}) async {
    state = state.copyWith(isDeleting: true);
    final bool ok;
    try {
      ok = await _attempt(
        'deleteAccount',
        () => _repository.deleteSelf(reauth: reauth, cancelToken: _cancelToken),
      );
    } catch (_) {
      if (mounted) state = state.copyWith(isDeleting: false);
      rethrow;
    }
    if (!ok) {
      if (mounted) state = state.copyWith(isDeleting: false);
      return false;
    }
    await _authController.logout();
    return true;
  }

  // ---- Helpers -------------------------------------------------------------

  /// Runs [action]; logs failures. Returns false on error or cancellation.
  /// A 403 `reauth_required` is rethrown so the UI can ask for the password.
  Future<bool> _attempt(String tag, Future<void> Function() action) async {
    try {
      await action();
      return true;
    } on AppException catch (error) {
      if (isReauthRequired(error)) rethrow;
      printLog('[SecurityController] $tag failed: $error');
      return false;
    } on DioException catch (error, stack) {
      if (error.type != DioExceptionType.cancel) {
        printError(error, stack, '[SecurityController] $tag failed');
      }
      return false;
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] $tag failed');
      return false;
    }
  }

  /// Wraps a read into an [AsyncValue]. Returns null when cancelled.
  Future<AsyncValue<T>?> _fetch<T>(
    String tag,
    Future<T> Function() read,
  ) async {
    try {
      return AsyncData(await read());
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return null;
      printError(error, stack, '[SecurityController] $tag failed');
      return AsyncError(error, stack);
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] $tag failed');
      return AsyncError(error, stack);
    }
  }
}
