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
  });

  const SecurityState.initial()
    : status = const AsyncLoading(),
      authLinks = const AsyncLoading(),
      totpStep = TotpStep.idle,
      pendingSetup = null,
      recoveryCodes = null,
      isDeleting = false,
      sectionError = null;

  final AsyncValue<TwoFactorStatus> status;
  final AsyncValue<List<AuthLink>> authLinks;
  final TotpStep totpStep;
  final TotpSetupResponse? pendingSetup;
  final List<String>? recoveryCodes;
  final bool isDeleting;
  final String? sectionError;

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
  }) {
    return SecurityState(
      status: status ?? this.status,
      authLinks: authLinks ?? this.authLinks,
      totpStep: totpStep ?? this.totpStep,
      pendingSetup:
          clearPendingSetup ? null : (pendingSetup ?? this.pendingSetup),
      recoveryCodes:
          clearRecoveryCodes ? null : (recoveryCodes ?? this.recoveryCodes),
      isDeleting: isDeleting ?? this.isDeleting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final securityControllerProvider =
    StateNotifierProvider<SecurityController, SecurityState>((ref) {
      return SecurityController(
        repository: ref.read(securityRepositoryProvider),
        authController: ref.read(authControllerProvider.notifier),
      )..load();
    });

// ---------------------------------------------------------------------------
// SecurityController
// ---------------------------------------------------------------------------

class SecurityController extends StateNotifier<SecurityState> {
  SecurityController({
    required SecurityRepository repository,
    required AuthController authController,
  }) : _repository = repository,
       _authController = authController,
       super(const SecurityState.initial());

  final SecurityRepository _repository;
  final AuthController _authController;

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
      final data = await _repository.fetch2FAStatus();
      state = state.copyWith(status: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] _loadStatus failed');
      state = state.copyWith(status: AsyncError(error, stack));
    }
  }

  Future<void> _loadAuthLinks() async {
    try {
      final data = await _repository.fetchAuthLinks();
      state = state.copyWith(authLinks: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[SecurityController] _loadAuthLinks failed');
      state = state.copyWith(authLinks: AsyncError(error, stack));
    }
  }

  // ---- TOTP setup ----------------------------------------------------------

  Future<void> setupTotp() async {
    state = state.copyWith(clearSectionError: true);
    try {
      final result = await _repository.setupTotp();
      state = state.copyWith(totpStep: TotpStep.setup, pendingSetup: result);
    } catch (error) {
      printError(error, null, '[SecurityController] setupTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> verifyTotp(String code) async {
    state = state.copyWith(clearSectionError: true);
    try {
      final codes = await _repository.verifyTotp(code);
      state = state.copyWith(
        totpStep: TotpStep.enabled,
        recoveryCodes: codes,
        clearPendingSetup: true,
      );
      await _loadStatus();
    } catch (error) {
      printError(error, null, '[SecurityController] verifyTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> disableTotp() async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.disableTotp();
      state = state.copyWith(
        totpStep: TotpStep.idle,
        clearRecoveryCodes: true,
        clearPendingSetup: true,
      );
      await _loadStatus();
    } catch (error) {
      printError(error, null, '[SecurityController] disableTotp failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  // ---- Recovery codes ------------------------------------------------------

  Future<void> regenerateRecoveryCodes() async {
    state = state.copyWith(clearSectionError: true);
    try {
      final codes = await _repository.regenerateRecoveryCodes();
      state = state.copyWith(recoveryCodes: codes);
    } catch (error) {
      printError(error, null, '[SecurityController] regenerateRecoveryCodes failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  // ---- Auth links ----------------------------------------------------------

  Future<void> deleteAuthLink(String id) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.deleteAuthLink(id);
      final current = state.authLinks;
      if (current is AsyncData<List<AuthLink>>) {
        final updated =
            current.value.where((link) => link.id != id).toList();
        state = state.copyWith(authLinks: AsyncData(updated));
      }
    } catch (error) {
      printError(error, null, '[SecurityController] deleteAuthLink failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<String?> initiateAuthLink(String slug) async {
    state = state.copyWith(clearSectionError: true);
    try {
      return await _repository.initiateAuthLink(slug);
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
      await _repository.deleteSelf();
      await _authController.logout();
    } catch (error) {
      printError(error, null, '[SecurityController] deleteAccount failed');
      state = state.copyWith(isDeleting: false, sectionError: error.toString());
    }
  }
}
