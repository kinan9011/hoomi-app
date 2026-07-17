import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';
import '../data/notifications_repository.dart';
import '../models/notification_models.dart';

class NotificationPreferencesState {
  const NotificationPreferencesState({
    required this.preferences,
    required this.notifiers,
    required this.triggers,
    required this.isSubmitting,
    this.saveError,
  });

  const NotificationPreferencesState.initial()
    : preferences = const AsyncLoading(),
      notifiers = const [],
      triggers = const {},
      isSubmitting = false,
      saveError = null;

  /// Per-topic preferences loaded from GET /api/v1/notifications/preferences.
  final AsyncValue<List<NotificationPreference>> preferences;

  /// Webhook notifiers loaded from GET /api/v1/notifiers.
  final List<GroupNotifier> notifiers;

  /// Trigger matrix: eventTopic → notifierId → enabled.
  final Map<String, Map<String, bool>> triggers;

  final bool isSubmitting;

  /// Non-null when a save attempt failed; cleared on next save attempt.
  final String? saveError;

  NotificationPreferencesState copyWith({
    AsyncValue<List<NotificationPreference>>? preferences,
    List<GroupNotifier>? notifiers,
    Map<String, Map<String, bool>>? triggers,
    bool? isSubmitting,
    String? saveError,
    bool clearSaveError = false,
  }) {
    return NotificationPreferencesState(
      preferences: preferences ?? this.preferences,
      notifiers: notifiers ?? this.notifiers,
      triggers: triggers ?? this.triggers,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      saveError: clearSaveError ? null : (saveError ?? this.saveError),
    );
  }
}

final notificationPreferencesControllerProvider =
    StateNotifierProvider<
      NotificationPreferencesController,
      NotificationPreferencesState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return NotificationPreferencesController(
        notifRepo: ref.read(notificationsRepositoryProvider),
        settingsRepo: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class NotificationPreferencesController
    extends StateNotifier<NotificationPreferencesState> {
  NotificationPreferencesController({
    required NotificationsRepository notifRepo,
    required SettingsRepository settingsRepo,
    required CancelToken cancelToken,
  }) : _notifRepo = notifRepo,
       _settingsRepo = settingsRepo,
       _cancelToken = cancelToken,
       super(const NotificationPreferencesState.initial());

  final NotificationsRepository _notifRepo;
  final SettingsRepository _settingsRepo;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(preferences: const AsyncLoading());
    try {
      final results = await Future.wait([
        _notifRepo.fetchPreferencesList(cancelToken: _cancelToken),
        _settingsRepo.fetchNotifiers(cancelToken: _cancelToken),
        _notifRepo.fetchTriggers(cancelToken: _cancelToken),
      ]);
      final prefs = results[0] as List<NotificationPreference>;
      final notifiers = results[1] as List<GroupNotifier>;
      final triggers = results[2] as List<NotificationTrigger>;

      // Build trigger map: eventTopic → notifierId → enabled
      final triggerMap = <String, Map<String, bool>>{};
      for (final t in triggers) {
        triggerMap.putIfAbsent(t.eventTopic, () => {})[t.notifierId] =
            t.enabled;
      }

      state = state.copyWith(
        preferences: AsyncData(prefs),
        notifiers: notifiers,
        triggers: triggerMap,
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[NotificationPreferencesController] load failed');
      state = state.copyWith(preferences: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[NotificationPreferencesController] load failed');
      state = state.copyWith(preferences: AsyncError(e, st));
    }
  }

  /// Updates a single preference field for the given [eventTopic].
  void setPreference(
    String eventTopic, {
    bool? enabled,
    bool? externalEnabled,
    bool? inAppEnabled,
  }) {
    final current = state.preferences.value;
    if (current == null) return;
    final updated = current.map((p) {
      if (p.eventTopic != eventTopic) return p;
      return p.copyWith(
        enabled: enabled ?? p.enabled,
        externalEnabled: externalEnabled ?? p.externalEnabled,
        inAppEnabled: inAppEnabled ?? p.inAppEnabled,
      );
    }).toList();
    state = state.copyWith(preferences: AsyncData(updated));
  }

  /// Updates the enabled state for a specific notifier trigger.
  void setTrigger(String eventTopic, String notifierId, bool enabled) {
    final updatedTriggers = Map<String, Map<String, bool>>.from(state.triggers);
    updatedTriggers[eventTopic] = Map<String, bool>.from(
      updatedTriggers[eventTopic] ?? {},
    )..[notifierId] = enabled;
    state = state.copyWith(triggers: updatedTriggers);
  }

  Future<void> save() async {
    if (state.isSubmitting) return;
    state = state.copyWith(isSubmitting: true, clearSaveError: true);
    try {
      // Build trigger list from the map
      final triggerList = <NotificationTrigger>[];
      for (final entry in state.triggers.entries) {
        for (final notifierEntry in entry.value.entries) {
          triggerList.add(
            NotificationTrigger(
              eventTopic: entry.key,
              notifierId: notifierEntry.key,
              enabled: notifierEntry.value,
            ),
          );
        }
      }
      await Future.wait([
        _notifRepo.updatePreferencesList(
          state.preferences.value ?? [],
          cancelToken: _cancelToken,
        ),
        _notifRepo.updateTriggers(triggerList, cancelToken: _cancelToken),
      ]);
      state = state.copyWith(isSubmitting: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[NotificationPreferencesController] save failed');
      state = state.copyWith(isSubmitting: false, saveError: e.toString());
    } catch (e) {
      // Store error in state so the UI can surface it via ref.listen.
      printError(e, null, '[NotificationPreferencesController] save failed');
      state = state.copyWith(isSubmitting: false, saveError: e.toString());
    }
  }
}
