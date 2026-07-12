import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../preferences/data/preferences_controller.dart';
import '../../preferences/models/user_preferences.dart';

final modulesControllerProvider = Provider.autoDispose<ModulesController>((
  ref,
) {
  final controller = ModulesController(
    read: () => ref.read(preferencesControllerProvider),
    patch: ref.read(preferencesControllerProvider.notifier).patch,
  );
  ref.onDispose(controller.dispose);
  return controller;
});

class ModulesController {
  ModulesController({
    required UserPreferences Function() read,
    required Future<void> Function(UserPreferences) patch,
  }) : _read = read,
       _patch = patch;

  final UserPreferences Function() _read;
  final Future<void> Function(UserPreferences) _patch;
  Set<String>? _enabledModules;
  Timer? _debounce;

  void toggle(String moduleId) {
    final enabledModules = _enabledModules ??= _read().enabledModules.toSet();
    enabledModules.contains(moduleId)
        ? enabledModules.remove(moduleId)
        : enabledModules.add(moduleId);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _flush);
  }

  Future<void> _flush() async {
    final enabledModules = _enabledModules?.toList() ?? const <String>[];
    await _patch(_read().copyWith(enabledModules: enabledModules));
  }

  void dispose() => _debounce?.cancel();
}
