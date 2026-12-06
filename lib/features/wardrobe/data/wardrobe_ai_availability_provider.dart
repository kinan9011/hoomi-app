// Derives whether the AI surface should actually be shown, from the
// settings GET (ai.md; owner-only, WR52 — screens never ask for a member).
// A settings fetch failure (network, 403, or otherwise) is treated as
// unavailable —
// never as "assume ready" — since showing AI actions that then fail is
// worse than hiding them.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import '../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_repository.dart';

class WardrobeAiAvailability {
  const WardrobeAiAvailability({
    required this.settings,
    required this.providerReady,
  });

  static const unavailable = WardrobeAiAvailability(
    settings: null,
    providerReady: false,
  );

  final WardrobeAiSettings? settings;

  /// True only when every precondition the backend's own generative client
  /// checks before prompting is met client-side too (ai.md): credential
  /// storage configured, provider enabled, a key on file, and the last
  /// connection test reported `ready`.
  final bool providerReady;

  bool get generativeEnabled => settings?.generativeEnabled ?? false;
  bool get perceptionEnabled => settings?.perceptionEnabled ?? false;
}

final wardrobeAiAvailabilityProvider =
    FutureProvider.autoDispose<WardrobeAiAvailability>((ref) async {
      // Settings are per group — re-derive after a collection switch.
      ref.watch(activeGroupIdProvider);
      final repository = ref.watch(wardrobeAiRepositoryProvider);
      try {
        final settings = await repository.fetchSettings();
        final ready =
            settings.credentialStorageAvailable &&
            settings.providerEnabled &&
            settings.apiKeyConfigured &&
            settings.lastCheck.status == 'ready';
        return WardrobeAiAvailability(settings: settings, providerReady: ready);
      } catch (_) {
        return WardrobeAiAvailability.unavailable;
      }
    });
