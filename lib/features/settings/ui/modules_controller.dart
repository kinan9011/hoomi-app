import 'dart:async';

import '../../preferences/models/user_preferences.dart';

class ModulesController {
  ModulesController({
    required UserPreferences Function() read,
    required Future<void> Function(UserPreferences) patch,
  })  : _read = read,
        _patch = patch;

  final UserPreferences Function() _read;
  final Future<void> Function(UserPreferences) _patch;
  Set<String>? _pending;
  Timer? _debounce;

  void toggle(String moduleId) {
    final pending = _pending ??= _read().enabledModules.toSet();
    pending.contains(moduleId)
        ? pending.remove(moduleId)
        : pending.add(moduleId);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _flush);
  }

  Future<void> _flush() async {
    final enabledModules = _pending?.toList() ?? const <String>[];
    _pending = null;
    await _patch(_read().copyWith(enabledModules: enabledModules));
  }

  void dispose() => _debounce?.cancel();
}
