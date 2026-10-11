// Derives whether the AI surface should actually be shown, from the
// settings GET (ai.md). A settings fetch failure (network, 403 for a
// member without read access, or otherwise) is treated as unavailable —
// never as "assume ready" — since showing AI actions that then fail is
// worse than hiding them.

import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  /// connection test reported `ready`. Perception submit ignores all of
  /// this and 503s unconditionally on the installed host regardless — see
  /// [WardrobeAiAvailability.perceptionReallyAvailable].
  final bool providerReady;

  bool get generativeEnabled => settings?.generativeEnabled ?? false;
  bool get perceptionEnabled => settings?.perceptionEnabled ?? false;

  /// Perception submit is unconditionally 503 on the installed host (nil
  /// run callback, ai.md) — never claim it is available regardless of
  /// settings. Kept as its own getter so a future host that wires the
  /// runner only needs this one place updated.
  bool get perceptionReallyAvailable => false;
}

final wardrobeAiAvailabilityProvider =
    FutureProvider.autoDispose<WardrobeAiAvailability>((ref) async {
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
