import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../models/security_models.dart';
import 'security_repository.dart';

// ---------------------------------------------------------------------------
// TotpStep — drives the multi-step TOTP setup UI in Plan 22-03
// ---------------------------------------------------------------------------

enum TotpStep { idle, setup, verify, enabled }

// ---------------------------------------------------------------------------
// SecurityState
// ---------------------------------------------------------------------------

class SecurityState {
  const SecurityState({
    required this.status,
    required this.authLinks,
    this.totpStep = TotpStep.idle,
    this.pendingSetup,
    this.recoveryCodes,
    this.isDeleting = false,
    this.sectionError,
    this.sessions = const AsyncLoading(),
    this.securityEvents = const AsyncLoading(),
  });

  const SecurityState.initial()
    : status = const AsyncLoading(),
      authLinks = const AsyncLoading(),
      totpStep = TotpStep.idle,
      pendingSetup = null,
      recoveryCodes = null,
      isDeleting = false,
      sectionError = null,
      sessions = const AsyncLoading(),
      securityEvents = const AsyncLoading();

  final AsyncValue<TwoFactorStatus> status;
  final AsyncValue<List<AuthLink>> authLinks;
  final TotpStep totpStep;
  final TotpSetupResponse? pendingSetup;
  final List<String>? recoveryCodes;
  final bool isDeleting;
  final String? sectionError;
  final AsyncValue<List<UserSession>> sessions;
  final AsyncValue<List<SecurityEvent>> securityEvents;

  SecurityState copyWith({
    AsyncValue<TwoFactorStatus>? status,
    AsyncValue<List<AuthLink>>? authLinks,
    TotpStep? totpStep,
    TotpSetupResponse? pendingSetup,
    bool clearPendingSetup = false,
    List<String>? recoveryCodes,
    bool clearRecoveryCodes = false,
    bool? isDeleting,
    String? sectionError,
    bool clearSectionError = false,
    AsyncValue<List<UserSession>>? sessions,
    AsyncValue<List<SecurityEvent>>? securityEvents,
  }) {
    return SecurityState(
      status: status ?? this.status,
      authLinks: authLinks ?? this.authLinks,
      totpStep: totpStep ?? this.totpStep,
      pendingSetup: clearPendingSetup
          ? null
          : (pendingSetup ?? this.pendingSetup),
      recoveryCodes: clearRecoveryCodes
          ? null
          : (recoveryCodes ?? this.recoveryCodes),
      isDeleting: isDeleting ?? this.isDeleting,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      sessions: sessions ?? this.sessions,
      securityEvents: securityEvents ?? this.securityEvents,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final securityControllerProvider =
    StateNotifierProvider<SecurityController, SecurityState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SecurityController(
        repository: ref.read(securityRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
        cancelToken: cancelToken,
      )..load();
    });

// ---------------------------------------------------------------------------
// SecurityController
// ---------------------------------------------------------------------------

class SecurityController extends StateNotifier<SecurityState> {
  SecurityController({
    required SecurityRepository repository,
    required AuthController authController,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _authController = authController,
       _cancelToken = cancelToken,
       super(const SecurityState.initial());

  final SecurityRepository _repository;
  final AuthController _authController;
  final CancelToken _cancelToken;

  // ---- Parallel load -------------------------------------------------------

  Future<void> load() async {
    state = state.copyWith(
      status: const AsyncLoading(),
      authLinks: const AsyncLoading(),
    );
    await Future.wait([_loadStatus(), _loadAuthLinks()]);
  }

  Future<void> _loadStatus() async {
    try {
      final data = await _repository.fetch2FAStatus(cancelToken: _cancelToken);
      state = state.copyWith(status: AsyncData(data));
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, stack, '[SecurityController] _loadStatus failed');
      state = state.copyWith(status: AsyncError(error, stack));
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] _loadStatus failed');
      state = state.copyWith(status: AsyncError(error, stack));
    }
  }

  Future<void> _loadAuthLinks() async {
    try {
      final data = await _repository.fetchAuthLinks(cancelToken: _cancelToken);
      state = state.copyWith(authLinks: AsyncData(data));
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, stack, '[SecurityController] _loadAuthLinks failed');
      state = state.copyWith(authLinks: AsyncError(error, stack));
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] _loadAuthLinks failed');
      state = state.copyWith(authLinks: AsyncError(error, stack));
    }
  }

  Future<void> loadSessions() async {
    state = state.copyWith(sessions: const AsyncLoading());
    try {
      final data = await _repository.fetchSessions(cancelToken: _cancelToken);
      state = state.copyWith(sessions: AsyncData(data));
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, stack, '[SecurityController] loadSessions failed');
      state = state.copyWith(sessions: AsyncError(error, stack));
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] loadSessions failed');
      state = state.copyWith(sessions: AsyncError(error, stack));
    }
  }

  Future<void> revokeSession(String sessionId) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.revokeSession(sessionId, cancelToken: _cancelToken);
      await loadSessions();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] revokeSession failed');
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] revokeSession failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> loadSecurityEvents() async {
    state = state.copyWith(securityEvents: const AsyncLoading());
    try {
      final data = await _repository.fetchSecurityEvents(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(securityEvents: AsyncData(data));
    } on DioException catch (error, stack) {
      if (error.type == DioExceptionType.cancel) return;
      printError(
        error,
        stack,
        '[SecurityController] loadSecurityEvents failed',
      );
      state = state.copyWith(securityEvents: AsyncError(error, stack));
    } catch (error, stack) {
      printError(
        error,
        stack,
        '[SecurityController] loadSecurityEvents failed',
      );
      state = state.copyWith(securityEvents: AsyncError(error, stack));
    }
  }

  // ---- TOTP setup ----------------------------------------------------------

  Future<void> setupTotp() async {
    state = state.copyWith(clearSectionError: true);
    try {
      final result = await _repository.setupTotp(cancelToken: _cancelToken);
      state = state.copyWith(totpStep: TotpStep.setup, pendingSetup: result);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] setupTotp failed');
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] setupTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> verifyTotp(String code) async {
    state = state.copyWith(clearSectionError: true);
    try {
      final codes = await _repository.verifyTotp(
        code,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        totpStep: TotpStep.enabled,
        recoveryCodes: codes,
        clearPendingSetup: true,
      );
      await _loadStatus();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] verifyTotp failed');
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] verifyTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> disableTotp() async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.disableTotp(cancelToken: _cancelToken);
      state = state.copyWith(
        totpStep: TotpStep.idle,
        clearRecoveryCodes: true,
        clearPendingSetup: true,
      );
      await _loadStatus();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] disableTotp failed');
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] disableTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  // ---- Recovery codes ------------------------------------------------------

  Future<void> regenerateRecoveryCodes() async {
    state = state.copyWith(clearSectionError: true);
    try {
      final codes = await _repository.regenerateRecoveryCodes(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(recoveryCodes: codes);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(
        error,
        null,
        '[SecurityController] regenerateRecoveryCodes failed',
      );
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(
        error,
        null,
        '[SecurityController] regenerateRecoveryCodes failed',
      );
      state = state.copyWith(sectionError: error.toString());
    }
  }

  // ---- Auth links ----------------------------------------------------------

  Future<void> deleteAuthLink(String id) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.deleteAuthLink(id, cancelToken: _cancelToken);
      final current = state.authLinks;
      if (current is AsyncData<List<AuthLink>>) {
        final updated = current.value.where((link) => link.id != id).toList();
        state = state.copyWith(authLinks: AsyncData(updated));
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] deleteAuthLink failed');
      state = state.copyWith(sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] deleteAuthLink failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<String?> initiateAuthLink(String slug) async {
    state = state.copyWith(clearSectionError: true);
    try {
      return await _repository.initiateAuthLink(
        slug,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return null;
      printError(error, null, '[SecurityController] initiateAuthLink failed');
      state = state.copyWith(sectionError: error.toString());
      return null;
    } catch (error) {
      printError(error, null, '[SecurityController] initiateAuthLink failed');
      state = state.copyWith(sectionError: error.toString());
      return null;
    }
  }

  // ---- Account deletion ----------------------------------------------------

  /// Deletes the account then calls logout().
  /// GoRouter listens to authControllerProvider; logout() → unauthenticated → redirect.
  Future<void> deleteAccount() async {
    state = state.copyWith(isDeleting: true, clearSectionError: true);
    try {
      await _repository.deleteSelf(cancelToken: _cancelToken);
      await _authController.logout();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[SecurityController] deleteAccount failed');
      state = state.copyWith(isDeleting: false, sectionError: error.toString());
    } catch (error) {
      printError(error, null, '[SecurityController] deleteAccount failed');
      state = state.copyWith(isDeleting: false, sectionError: error.toString());
    }
  }
}
