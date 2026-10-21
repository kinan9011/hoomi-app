// The old dashboard's SharedPreferences keys (section order, hidden
// sections, the dismissed Discover card). The shell layout migration
// (`ShellLayoutController` via `ShellLayoutStore.readLegacyDashboard`) reads
// order + hidden only while no shell layout is saved, so once a valid
// `shell_layout_v1` exists they are never read again and can go.

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../shell/models/shell_layout.dart';

const kLegacyDashboardPrefKeys = [
  Env.keyDashboardSectionOrder,
  Env.keyDashboardHiddenSections,
  Env.keyDashboardDiscoverDismissed,
];

/// Removes the old dashboard keys once the shell layout they migrate into is
/// saved and readable; before that (first launch after the update, or a
/// corrupt saved layout that falls back to migrating again) they are kept.
/// Returns whether anything was removed. Never throws.
Future<bool> clearLegacyDashboardPrefs(SharedPreferences prefs) async {
  try {
    final raw = prefs.getString(Env.keyShellLayout);
    if (raw == null) return false;
    // Same parse as `ShellLayoutStore.read`: a layout that would not load
    // keeps the keys for the migration fallback.
    ShellLayout.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    var removed = false;
    for (final key in kLegacyDashboardPrefKeys) {
      if (prefs.containsKey(key)) {
        await prefs.remove(key);
        removed = true;
      }
    }
    return removed;
  } catch (e) {
    printLog('[clearLegacyDashboardPrefs] skipped: $e');
    return false;
  }
}
