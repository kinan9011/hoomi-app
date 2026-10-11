import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../payments/data/subscription_status_notifier.dart';
import '../payments/models/subscription_models.dart';
import 'enabled_modules_store.dart';
import 'module_definitions.dart';

export 'enabled_modules_store.dart' show enabledModulesControllerProvider;

/// Effective set of module ids the user has enabled: every core module plus
/// every module id the user has opted into. Backed by [enabledModulesControllerProvider]
/// (device-local SharedPreferences) — the server never owns this set.
final enabledModulesProvider = Provider<Set<String>>(
  (ref) => ref.watch(enabledModulesControllerProvider),
);

/// Module ids that are both enabled *and* actually usable right now: premium
/// modules are excluded when the user's tier doesn't cover them. Any code
/// that fires a request per module (dashboard, calendar, search, quick-create)
/// should gate on this instead of [enabledModulesProvider] alone, so disabled
/// or locked modules never trigger a doomed/402 request.
final usableModulesProvider = Provider<Set<String>>((ref) {
  final enabled = ref.watch(enabledModulesProvider);
  final hasPremium =
      ref
          .watch(subscriptionStatusNotifierProvider)
          .valueOrNull
          ?.tier
          .hasAccess(SubscriptionTier.premium) ??
      false;
  if (hasPremium) return enabled;
  return enabled.where((id) {
    final module = HoomiModule.values.where((m) => m.id == id).firstOrNull;
    return module == null || !module.isPremium;
  }).toSet();
});
