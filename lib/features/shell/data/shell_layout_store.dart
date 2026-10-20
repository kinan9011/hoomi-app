import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../models/shell_layout.dart';

/// Device-local copy of the [ShellLayout] (D5), JSON in SharedPreferences.
class ShellLayoutStore {
  const ShellLayoutStore();

  /// Saved layout, or null when nothing is saved or the JSON is corrupt.
  Future<ShellLayout?> read() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getString(Env.keyShellLayout);
      if (raw == null) return null;
      return ShellLayout.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (e) {
      printLog('[ShellLayoutStore] read failed: $e');
      return null;
    }
  }

  Future<void> write(ShellLayout l) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.setString(Env.keyShellLayout, jsonEncode(l.toJson()));
    } catch (e) {
      printLog('[ShellLayoutStore] write failed: $e');
    }
  }

  /// Old dashboard customisation (section order + hidden), or null when the
  /// user never customised it. The old keys are left in place.
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final order = sp.getStringList(Env.keyDashboardSectionOrder);
      final hidden = sp.getStringList(Env.keyDashboardHiddenSections);
      if (order == null && hidden == null) return null;
      return (order: order ?? const <String>[], hidden: {...?hidden});
    } catch (e) {
      printLog('[ShellLayoutStore] legacy read failed: $e');
      return null;
    }
  }
}
