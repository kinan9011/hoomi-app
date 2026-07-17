import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'enabled_modules_store.dart';

export 'enabled_modules_store.dart' show enabledModulesControllerProvider;

/// Effective set of module ids the user has enabled: every core module plus
/// every module id the user has opted into. Backed by [enabledModulesControllerProvider]
/// (device-local SharedPreferences) — the server never owns this set.
final enabledModulesProvider = Provider<Set<String>>(
  (ref) => ref.watch(enabledModulesControllerProvider),
);
