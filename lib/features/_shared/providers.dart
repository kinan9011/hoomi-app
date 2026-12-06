import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';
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

/// [enabledModulesProvider] minus modules whose
/// [HoomiModule.requiredPermission] the signed-in user lacks in the active
/// collection. Superusers bypass permissions server-side, so they keep all.
/// Drawer, More, dashboard and the route guard read this.
final permittedModulesProvider = Provider<Set<String>>((ref) {
  final enabled = ref.watch(enabledModulesProvider);
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  if (user == null || user.isSuperuser) return enabled;
  return enabled.where((id) {
    final module = HoomiModule.values.where((m) => m.id == id).firstOrNull;
    final permission = module?.requiredPermission;
    return permission == null || user.permissions.contains(permission);
  }).toSet();
});

/// Module ids that are both enabled *and* actually usable right now: premium
/// modules are excluded when the user's tier doesn't cover them. Any code
/// that fires a request per module (dashboard, calendar, search, quick-create)
/// should gate on this instead of [enabledModulesProvider] alone, so disabled
/// or locked modules never trigger a doomed/402 request.
// ponytail: reads enabledModulesProvider, not permittedModulesProvider — no
// usable-module consumer fetches reports, and this keeps it auth-free.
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
