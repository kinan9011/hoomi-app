import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../preferences/data/preferences_controller.dart';
import 'onboarding_draft_store.dart';

/// Flushes the locally-persisted onboarding draft (see [OnboardingDraftStore])
/// to the backend once the user is authenticated.
///
/// Triggered by `AuthController` on every authenticated transition (fresh
/// login, 2FA verify, restored session). The draft is PATCHed via
/// [PreferencesController.patch] — which also refreshes the in-memory prefs
/// state — and only cleared after a confirmed success. On failure the draft is
/// kept so the next authenticated transition retries.
class OnboardingFlushService {
  OnboardingFlushService(this._ref);

  final Ref _ref;
  bool _inFlight = false;

  /// Reads the pending draft and, if present, PATCHes it to the backend then
  /// clears it. Fire-and-forget safe: never throws, guarded against concurrent
  /// invocations.
  Future<void> flushIfPending() async {
    if (_inFlight) return;
    _inFlight = true;
    try {
      final store = _ref.read(onboardingDraftStoreProvider);
      final draft = await store.read();
      if (draft == null) return;

      // patch() PATCHes and sets PreferencesController state from the response.
      // Throws on failure → draft is left intact for a later retry.
      await _ref.read(preferencesControllerProvider.notifier).patch(draft);
      await store.clear();
    } catch (e) {
      printLog('[OnboardingFlushService] flush failed, will retry: $e');
    } finally {
      _inFlight = false;
    }
  }
}

final onboardingFlushServiceProvider = Provider<OnboardingFlushService>(
  (ref) => OnboardingFlushService(ref),
);
