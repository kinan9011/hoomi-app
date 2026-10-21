import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../_shared/module_definitions.dart';
import '../../preferences/models/user_preferences.dart';

/// Draft fields the user chose in the wizard (see [OnboardingDraftStore.save]).
const kDraftPickedLocale = 'locale';
const kDraftPickedCurrency = 'currency';

/// Key inside the draft JSON listing the picked fields (not a
/// `UserPreferences` field, so `fromJson` ignores it).
const _pickedKey = '_picked';

/// Local persistence for the onboarding preferences draft.
///
/// The wizard collects `UserPreferences` before the user has authenticated, so
/// they cannot be PATCHed to the backend yet. This store keeps the draft in
/// SharedPreferences (as a JSON string under [Env.keyOnboardingDraft]) so it
/// survives the trip through /login. Phase 137 reads then clears it after a
/// successful sign-in.
///
/// Modules are also mirrored to [Env.keyEnabledModules] on every save so the
/// device-local module store reflects the wizard's picks immediately, even if
/// the user abandons onboarding before the draft ever flushes to the server.
class OnboardingDraftStore {
  const OnboardingDraftStore();

  /// Serializes [prefs] to JSON and writes it, with the fields the user
  /// [picked] (an existing account only takes those; the rest are seeded
  /// defaults). Failures are logged and swallowed — a failed draft save must
  /// never block onboarding completion.
  Future<void> save(
    UserPreferences prefs, {
    Set<String> picked = const <String>{},
  }) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.setString(
        Env.keyOnboardingDraft,
        jsonEncode({...prefs.toJson(), _pickedKey: picked.toList()..sort()}),
      );
      // ponytail: modules are device-local UI state; mirror them to the
      // dedicated key on every wizard change so the settings page and route
      // gating see them even if sign-in never completes.
      final optional =
          prefs.enabledModules
              .where((id) => !coreModules.any((m) => m.id == id))
              .toList()
            ..sort();
      await sp.setStringList(Env.keyEnabledModules, optional);
    } catch (e) {
      printLog('[OnboardingDraftStore] save failed: $e');
    }
  }

  /// Returns the persisted draft, or null if none exists or it is unreadable.
  Future<UserPreferences?> read() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getString(Env.keyOnboardingDraft);
      if (raw == null || raw.isEmpty) return null;
      return UserPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (e) {
      printLog('[OnboardingDraftStore] read failed: $e');
      return null;
    }
  }

  /// The fields the user picked in the wizard, or null when unknown (no
  /// draft, unreadable, or a draft saved before picks were recorded).
  Future<Set<String>?> readPicked() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getString(Env.keyOnboardingDraft);
      if (raw == null || raw.isEmpty) return null;
      final picked = (jsonDecode(raw) as Map<String, dynamic>)[_pickedKey];
      if (picked is! List) return null;
      return {for (final f in picked) f.toString()};
    } catch (e) {
      printLog('[OnboardingDraftStore] readPicked failed: $e');
      return null;
    }
  }

  /// Removes the persisted draft. Safe to call when no draft exists.
  Future<void> clear() async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.remove(Env.keyOnboardingDraft);
    } catch (e) {
      printLog('[OnboardingDraftStore] clear failed: $e');
    }
  }
}

final onboardingDraftStoreProvider = Provider<OnboardingDraftStore>(
  (ref) => const OnboardingDraftStore(),
);
