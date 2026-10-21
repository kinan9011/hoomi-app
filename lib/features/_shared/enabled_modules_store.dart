import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/env.dart';
import '../../core/logging/logs.dart';
import '../preferences/data/preferences_controller.dart';
import 'module_definitions.dart';

class EnabledModulesStore {
  const EnabledModulesStore();

  Future<bool> exists() async {
    try {
      final sp = await SharedPreferences.getInstance();
      return sp.containsKey(Env.keyEnabledModules);
    } catch (e) {
      printLog('[EnabledModulesStore] exists failed: $e');
      return false;
    }
  }

  Future<Set<String>> read() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getStringList(Env.keyEnabledModules);
      if (raw == null) return const <String>{};
      return raw.toSet();
    } catch (e) {
      printLog('[EnabledModulesStore] read failed: $e');
      return const <String>{};
    }
  }

  Future<void> write(Set<String> ids) async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.setStringList(Env.keyEnabledModules, ids.toList()..sort());
    } catch (e) {
      printLog('[EnabledModulesStore] write failed: $e');
    }
  }
}

final enabledModulesStoreProvider = Provider<EnabledModulesStore>(
  (ref) => const EnabledModulesStore(),
);

class EnabledModulesController extends StateNotifier<Set<String>> {
  EnabledModulesController(
    this._store, [
    Iterable<String> serverModules = const <String>[],
  ]) : _serverModules = serverModules,
       super(<String>{for (final m in coreModules) m.id});

  final EnabledModulesStore _store;
  final Iterable<String> _serverModules;
  bool _hasLocalState = false;

  /// True once [load] has resolved (success or empty). Consumers that gate
  /// routes on enabled modules should wait on this — initial state contains
  /// only core modules, so an early redirect could bounce a route whose
  /// optional module is just slow to load.
  bool loaded = false;
  Future<void>? _loading;

  final _toggles = StreamController<({String id, bool enabled})>.broadcast();

  /// Modules the user turned on or off ([toggle] / [setAll]); not emitted
  /// for [load] or the server backfill. The shell layout listens to this.
  Stream<({String id, bool enabled})> get userToggles => _toggles.stream;

  void _emitChanges(Set<String> before, Set<String> after) {
    for (final id in after.difference(before)) {
      _toggles.add((id: id, enabled: true));
    }
    for (final id in before.difference(after)) {
      _toggles.add((id: id, enabled: false));
    }
  }

  @override
  void dispose() {
    _toggles.close();
    super.dispose();
  }

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    _hasLocalState = await _store.exists();
    final saved = await _store.read();
    final backfill = _hasLocalState
        ? const <String>{}
        : _optional(_serverModules);
    final next = <String>{
      for (final m in coreModules) m.id,
      ...saved,
      ...backfill,
    };
    if (backfill.isNotEmpty) {
      _hasLocalState = true;
      await _store.write(backfill);
    }
    loaded = true;
    state = next;
  }

  /// ponytail: one-time backfill for installs that picked modules before the
  /// local store existed. Caller invokes this after auth so a network call
  /// is expected. No-op when the local store already has data.
  Future<void> backfillFromServerPrefs(Iterable<String> fromServer) async {
    await load();
    if (_hasLocalState) return;
    final extra = _optional(fromServer);
    if (extra.isEmpty) return;
    _hasLocalState = true;
    state = <String>{...state, ...extra};
    await _store.write(extra);
  }

  Future<void> toggle(String id) async {
    await load();
    if (coreModules.any((m) => m.id == id)) return;
    final next = <String>{...state};
    next.contains(id) ? next.remove(id) : next.add(id);
    _emitChanges(state, next);
    state = next;
    _hasLocalState = true;
    await _store.write(_optional(next));
  }

  /// With [notify] false the change is not a [userToggles] event (the
  /// shell layout keeps its blocks, bar and pins as they are).
  Future<void> setAll(Iterable<String> ids, {bool notify = true}) async {
    await load();
    final next = <String>{for (final m in coreModules) m.id, ...ids};
    if (notify) _emitChanges(state, next);
    state = next;
    _hasLocalState = true;
    await _store.write(_optional(next));
  }

  Set<String> _optional(Iterable<String> all) =>
      all.where((id) => !coreModules.any((m) => m.id == id)).toSet();
}

final enabledModulesControllerProvider =
    StateNotifierProvider<EnabledModulesController, Set<String>>((ref) {
      final serverModules = ref.exists(preferencesControllerProvider)
          ? ref.read(preferencesControllerProvider).enabledModules
          : const <String>[];
      final c = EnabledModulesController(
        ref.watch(enabledModulesStoreProvider),
        serverModules,
      );
      // ponytail: mirror PreferencesController — kick off load() so the route guard
      // unblocks without waiting for an explicit trigger. Errors are swallowed
      // inside load(); a missing prefs-controller override (in tests) is the only
      // realistic failure mode and must never bubble.
      c.load();
      return c;
    });
