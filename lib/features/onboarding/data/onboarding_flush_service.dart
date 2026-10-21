import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../_shared/enabled_modules_store.dart';
import '../../_shared/module_definitions.dart';
import '../../preferences/data/preferences_controller.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import 'onboarding_draft_store.dart';

/// The shell layout onboarding sets up for [enabledModules]
/// (`hoomi-screens2.jsx:364`): Home is Today (wide) + Items + each picked
/// app as an icon; the bar is Rooms then the picks, up to three; the
/// sidebar pins mirror the bar.
ShellLayout onboardingLayout(Iterable<String> enabledModules) {
  final picks = {
    for (final id in enabledModules)
      if (HoomiModule.fromId(id) case final m? when !m.isCore) id,
  };
  final bar = [HoomiModule.locations.id, ...picks].take(kMaxBarSlots).toList();
  return ShellLayout(
    home: [
      HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide),
      HomeBlock.icon(HoomiModule.inventory.id),
      for (final id in picks) HomeBlock.icon(id),
    ],
    barSlots: bar,
    sidebarPins: bar,
  );
}

/// Applies onboarding's module picks on this device: enabled = core + picks
/// ([EnabledModulesController.setAll]), then, with [replaceLayout], the
/// [onboardingLayout] ([ShellLayoutController.replaceAll]). The layout goes
/// last so the per-module side effects of `setAll` don't reorder it. Without
/// [replaceLayout] the current layout stays (an account's synced copy): the
/// module changes then send no user toggles, which would edit it, stamp it
/// newer and mirror it over the server copy (D5).
Future<void> applyOnboardingModules(
  EnabledModulesController modules,
  ShellLayoutController layout,
  List<String> enabledModules, {
  bool replaceLayout = true,
}) async {
  await modules.setAll(enabledModules, notify: replaceLayout);
  if (replaceLayout) layout.replaceAll(onboardingLayout(enabledModules));
}

/// Flushes the locally-persisted onboarding draft (see [OnboardingDraftStore])
/// once the user is authenticated.
///
/// Triggered by `AuthController` on every authenticated transition (fresh
/// login, 2FA verify, restored session). The draft is PATCHed via
/// [PreferencesController.patch] — which also refreshes the in-memory prefs
/// state — then its module picks are applied to this device's modules and
/// shell layout ([applyOnboardingModules]; the layout is per account, so it
/// can only be set after sign-in), and the draft is cleared. An account that
/// already has `enabled_modules` on the server keeps them: they are left out
/// of the PATCH and adopted on this device instead of the wizard's picks. An
/// account that
/// already has a synced layout (`shell_v1` in the PATCH response: a new
/// device or a reinstall) keeps it — the server copy wins (D5); replacing it
/// would stamp it newer and mirror it back over every device. On a failed
/// PATCH nothing is applied and the draft is kept so the next authenticated
/// transition retries; applying only after success keeps a retry on a later
/// app start from overwriting layout edits made in between.
///
/// Appearance needs no flush: the wizard's Look step applies it through
/// `AppearanceNotifier` right away, and it is stored on the device, not per
/// account.
class OnboardingFlushService {
  OnboardingFlushService(this._ref);

  final Ref _ref;
  bool _inFlight = false;

  /// Reads the pending draft and, if present, PATCHes it to the backend,
  /// applies its modules and layout, then clears it. Fire-and-forget safe:
  /// never throws, guarded against concurrent invocations.
  Future<void> flushIfPending() async {
    if (_inFlight) return;
    _inFlight = true;
    try {
      final store = _ref.read(onboardingDraftStoreProvider);
      final draft = await store.read();
      if (draft == null) return;

      // An existing account (server `enabled_modules` already set: a new
      // device or a reinstall) keeps its modules, like the layout below (D5):
      // the PATCH leaves the field out (an empty list is dropped from the
      // partial body) and this device adopts the server's modules. Only a
      // fresh account (no modules saved yet) takes the wizard's picks.
      // Throws on failure → draft is left intact for a later retry.
      final server = await _ref.read(preferencesRepositoryProvider).get();
      final keepServerModules = server.enabledModules.isNotEmpty;
      // An existing account also keeps its language and currency unless the
      // user picked them in the wizard (the defaults — EUR, the device
      // language — are only seeds). Blank fields are left out of the PATCH.
      // A draft from before picks were recorded (null) sends both, as before.
      final picked = await store.readPicked();
      bool sends(String field) => picked == null || picked.contains(field);
      // patch() PATCHes and sets PreferencesController state from the response.
      await _ref
          .read(preferencesControllerProvider.notifier)
          .patch(
            keepServerModules
                ? draft.copyWith(
                    enabledModules: const <String>[],
                    locale: sends(kDraftPickedLocale) ? draft.locale : '',
                    currency: sends(kDraftPickedCurrency) ? draft.currency : '',
                  )
                : draft,
          );
      final saved = _ref.read(preferencesControllerProvider);
      final hasServerLayout =
          saved.dashboardLayout[kShellLayoutServerKey] is Map;
      await applyOnboardingModules(
        _ref.read(enabledModulesControllerProvider.notifier),
        _ref.read(shellLayoutControllerProvider.notifier),
        keepServerModules
            ? (saved.enabledModules.isNotEmpty
                  ? saved.enabledModules
                  : server.enabledModules)
            : draft.enabledModules,
        replaceLayout: !hasServerLayout,
      );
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
