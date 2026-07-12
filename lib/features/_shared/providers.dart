import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../preferences/data/preferences_controller.dart';
import 'module_definitions.dart';

/// Effective set of module ids the user has enabled: every core module plus
/// every module id the user has opted into via preferences.
///
/// Unknown ids from the backend are tolerated — they still count as enabled
/// so app surfaces continue to render (defensive against stale persisted ids).
final enabledModulesProvider = Provider<Set<String>>((ref) {
  final saved = ref.watch(preferencesControllerProvider).enabledModules;
  return <String>{for (final m in coreModules) m.id, ...saved};
});