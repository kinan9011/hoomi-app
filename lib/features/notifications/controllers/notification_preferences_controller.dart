import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';
import '../data/notifications_repository.dart';
import '../models/notification_models.dart';

/// Topics the backend documents for per-user preferences (D-19). Topics
/// the server already has a preference row for are shown as well.
const kNotificationPreferenceTopics = [
  'low_stock',
  'warranty_expiration',
  'maintenance_due',
];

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

  /// Non-null when the last save failed (the edit was rolled back).
  final String? saveError;

  /// Canonical topics first, then any extra topic the server knows about.
  List<String> get topics => [
    ...kNotificationPreferenceTopics,
    for (final p in preferences.valueOrNull ?? const <NotificationPreference>[])
      if (!kNotificationPreferenceTopics.contains(p.eventTopic)) p.eventTopic,
  ];

  /// The stored preference for [topic], or the backend default (all on).
  NotificationPreference preferenceFor(String topic) =>
      (preferences.valueOrNull ?? const <NotificationPreference>[])
          .where((p) => p.eventTopic == topic)
          .firstOrNull ??
      NotificationPreference(eventTopic: topic);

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

/// Auto-disposed so leaving the screen never leaves edits behind, and the
/// (collection-scoped) notifier list is re-fetched on every visit.
final notificationPreferencesControllerProvider =
    StateNotifierProvider.autoDispose<
      NotificationPreferencesController,
      NotificationPreferencesState
    >((ref) {
      final cancelToken = CancelToken();
      final controller = NotificationPreferencesController(
        notifRepo: ref.read(notificationsRepositoryProvider),
        settingsRepo: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      );
      ref.onDispose(() {
        // Send a change still waiting for its debounce before cancelling.
        controller.flushPending();
        cancelToken.cancel();
      });
      return controller..load();
    });

/// Every toggle is saved on its own after a short debounce; a failed save
/// rolls the screen back to what the server last confirmed.
class NotificationPreferencesController
    extends StateNotifier<NotificationPreferencesState> {
  NotificationPreferencesController({
    required NotificationsRepository notifRepo,
    required SettingsRepository settingsRepo,
    required CancelToken cancelToken,
    this.debounce = const Duration(milliseconds: 600),
  }) : _notifRepo = notifRepo,
       _settingsRepo = settingsRepo,
       _cancelToken = cancelToken,
       super(const NotificationPreferencesState.initial());

  final NotificationsRepository _notifRepo;
  final SettingsRepository _settingsRepo;
  final CancelToken _cancelToken;
  final Duration debounce;

  Timer? _debounceTimer;
  bool _savePending = false;

  /// What the server last confirmed; the rollback target.
  List<NotificationPreference> _savedPrefs = const [];
  Map<String, Map<String, bool>> _savedTriggers = const {};

  Future<void> load() async {
    state = state.copyWith(preferences: const AsyncLoading());
    try {
      final results = await Future.wait([
        _notifRepo.fetchPreferencesList(cancelToken: _cancelToken),
        _settingsRepo.fetchNotifiers(cancelToken: _cancelToken),
        _notifRepo.fetchTriggers(cancelToken: _cancelToken),
      ]);
      if (!mounted) return;
      final prefs = results[0] as List<NotificationPreference>;
      final notifiers = results[1] as List<GroupNotifier>;
      final triggers = results[2] as List<NotificationTrigger>;

      final triggerMap = <String, Map<String, bool>>{};
      for (final t in triggers) {
        triggerMap.putIfAbsent(t.eventTopic, () => {})[t.notifierId] =
            t.enabled;
      }

      _savedPrefs = prefs;
      _savedTriggers = triggerMap;
      state = state.copyWith(
        preferences: AsyncData(prefs),
        notifiers: notifiers,
        triggers: triggerMap,
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, st);
    } catch (e, st) {
      _onLoadError(e, st);
    }
  }

  void _onLoadError(Object e, StackTrace st) {
    printError(e, st, '[NotificationPreferencesController] load failed');
    if (mounted) state = state.copyWith(preferences: AsyncError(e, st));
  }

  /// Updates one field for [eventTopic], adding the row when the server has
  /// none yet (a fresh account has no preference rows at all).
  void setPreference(
    String eventTopic, {
    bool? enabled,
    bool? externalEnabled,
    bool? inAppEnabled,
  }) {
    final current = state.preferences.valueOrNull;
    if (current == null) return;
    final base = state.preferenceFor(eventTopic);
    final next = base.copyWith(
      enabled: enabled ?? base.enabled,
      externalEnabled: externalEnabled ?? base.externalEnabled,
      inAppEnabled: inAppEnabled ?? base.inAppEnabled,
    );
    final exists = current.any((p) => p.eventTopic == eventTopic);
    state = state.copyWith(
      preferences: AsyncData([
        for (final p in current) p.eventTopic == eventTopic ? next : p,
        if (!exists) next,
      ]),
    );
    _scheduleSave();
  }

  /// Updates the enabled state for a specific notifier trigger.
  void setTrigger(String eventTopic, String notifierId, bool enabled) {
    final updatedTriggers = Map<String, Map<String, bool>>.from(state.triggers);
    updatedTriggers[eventTopic] = Map<String, bool>.from(
      updatedTriggers[eventTopic] ?? {},
    )..[notifierId] = enabled;
    state = state.copyWith(triggers: updatedTriggers);
    _scheduleSave();
  }

  void _scheduleSave() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounce, save);
  }

  /// Fires a debounced save right away, without the screen's cancel token
  /// (it is about to be cancelled). Called when the screen goes away.
  void flushPending() {
    if (_debounceTimer?.isActive != true) return;
    _debounceTimer!.cancel();
    unawaited(
      _persist(
        state.preferences.valueOrNull ?? const [],
        state.triggers,
        null,
      ).catchError((Object e) {
        printError(e, null, '[NotificationPreferencesController] flush failed');
      }),
    );
  }

  Future<void> save() async {
    _debounceTimer?.cancel();
    if (!mounted) return;
    if (state.isSubmitting) {
      _savePending = true;
      return;
    }
    final prefs = state.preferences.valueOrNull ?? const [];
    final triggers = state.triggers;
    state = state.copyWith(isSubmitting: true, clearSaveError: true);
    try {
      await _persist(prefs, triggers, _cancelToken);
      _savedPrefs = prefs;
      _savedTriggers = triggers;
      if (mounted) state = state.copyWith(isSubmitting: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _rollback(e);
    } catch (e) {
      _rollback(e);
    }
    if (_savePending && mounted) {
      _savePending = false;
      await save();
    }
  }

  Future<void> _persist(
    List<NotificationPreference> prefs,
    Map<String, Map<String, bool>> triggers,
    CancelToken? cancelToken,
  ) async {
    final triggerList = [
      for (final entry in triggers.entries)
        for (final notifierEntry in entry.value.entries)
          NotificationTrigger(
            eventTopic: entry.key,
            notifierId: notifierEntry.key,
            enabled: notifierEntry.value,
          ),
    ];
    await Future.wait([
      _notifRepo.updatePreferencesList(prefs, cancelToken: cancelToken),
      if (triggerList.isNotEmpty)
        _notifRepo.updateTriggers(triggerList, cancelToken: cancelToken),
    ]);
  }

  void _rollback(Object e) {
    printError(e, null, '[NotificationPreferencesController] save failed');
    _savePending = false;
    if (!mounted) return;
    state = state.copyWith(
      preferences: AsyncData(_savedPrefs),
      triggers: _savedTriggers,
      isSubmitting: false,
      saveError: e.toString(),
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
