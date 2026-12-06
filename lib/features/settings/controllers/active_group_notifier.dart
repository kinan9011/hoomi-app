import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_config_provider.dart'
    show sharedPreferencesProvider;
import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

/// SharedPreferences key for the persisted active group id.
const kActiveGroupIdPrefKey = 'active_group_id';
const _activeGroupIdKey = kActiveGroupIdPrefKey;

/// Simple [StateProvider] that holds the active group ID as a string.
///
/// [GroupHeaderInterceptor] reads this via `ref.read` (not watch) to inject
/// the `X-Tenant` header on every Dio request.
///
/// Seeded synchronously from the persisted id so group-keyed offline caches
/// resolve on a cold start without the server (the notifier's own `init()`
/// only runs once a drawer/header widget builds, and then needs the network).
final activeGroupIdProvider = StateProvider<String?>((ref) {
  try {
    return ref.read(sharedPreferencesProvider).getString(_activeGroupIdKey);
  } catch (_) {
    return null; // prefs not overridden (tests / early boot)
  }
});

/// Manages the currently active group ([GroupInfo]) with persistence.
///
/// - [setGroup] updates state, syncs [activeGroupIdProvider], and persists
///   the group ID to [SharedPreferences].
/// - [init] restores the persisted group ID on app startup.
final activeGroupNotifierProvider =
    StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>((ref) {
      // Rebuild on login/logout so a new session refetches its own group.
      final token = ref.watch(activeAuthTokenProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final notifier = ActiveGroupNotifier(cancelToken: cancelToken);
      notifier._ref = ref;
      if (token != null) notifier.init();
      return notifier;
    });

class ActiveGroupNotifier extends StateNotifier<GroupInfo?> {
  ActiveGroupNotifier({CancelToken? cancelToken})
    : _cancelToken = cancelToken ?? CancelToken(),
      super(null);

  final CancelToken _cancelToken;

  /// Set by the production provider; null in tests.
  Ref? _ref;

  /// Restores the persisted group ID for the Dio header, then fetches the
  /// full [GroupInfo] to populate state (fixes empty AppBar title on cold start).
  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedId = prefs.getString(_activeGroupIdKey);
      if (storedId != null && mounted) {
        _ref?.read(activeGroupIdProvider.notifier).state = storedId;
      }
    } catch (e) {
      printLog('[ActiveGroupNotifier] init prefs: $e');
    }
    try {
      final repo = _ref?.read(settingsRepositoryProvider);
      if (repo != null && mounted) {
        final group = await repo.fetchGroup(cancelToken: _cancelToken);
        if (mounted) {
          state = group;
          _ref?.read(activeGroupIdProvider.notifier).state = group.id;
          await _persist(group.id);
        }
      }
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printLog('[ActiveGroupNotifier] init fetchGroup: $e');
    }
  }

  /// Switches the active group: updates state, syncs the string provider
  /// for the Dio interceptor, persists to [SharedPreferences] and, without
  /// waiting, saves it as the user's server-side default (SS2).
  Future<void> setGroup(GroupInfo group) async {
    final changed = state?.id != group.id;
    state = group;
    _ref?.read(activeGroupIdProvider.notifier).state = group.id;
    if (changed) _saveDefault(group.id);
    await _persist(group.id);
  }

  void _saveDefault(String groupId) {
    try {
      _ref
          ?.read(settingsRepositoryProvider)
          .setDefaultGroup(groupId)
          .catchError(
            (Object e) => printLog('[ActiveGroupNotifier] setDefault: $e'),
          );
    } catch (e) {
      printLog('[ActiveGroupNotifier] setDefault: $e');
    }
  }

  Future<void> _persist(String groupId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_activeGroupIdKey, groupId);
    } catch (e) {
      printLog('[ActiveGroupNotifier] _persist: $e');
    }
  }
}
