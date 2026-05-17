import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/data/settings_repository.dart';
import '../models/notification_models.dart';

class NotificationPreferencesState {
  const NotificationPreferencesState({
    required this.preferences,
    required this.isSubmitting,
    this.sectionError,
  });

  const NotificationPreferencesState.initial()
    : preferences = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null;

  final AsyncValue<NotificationPreferences> preferences;
  final bool isSubmitting;
  final String? sectionError;

  NotificationPreferencesState copyWith({
    AsyncValue<NotificationPreferences>? preferences,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return NotificationPreferencesState(
      preferences: preferences ?? this.preferences,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final notificationPreferencesControllerProvider =
    StateNotifierProvider<NotificationPreferencesController,
        NotificationPreferencesState>((ref) {
  return NotificationPreferencesController(
    repository: ref.read(settingsRepositoryProvider),
  )..load();
});

class NotificationPreferencesController
    extends StateNotifier<NotificationPreferencesState> {
  NotificationPreferencesController({required SettingsRepository repository})
    : _repository = repository,
      super(const NotificationPreferencesState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      preferences: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final prefs = await _repository.fetchNotificationPreferences();
      state = state.copyWith(preferences: AsyncData(prefs));
    } catch (e, st) {
      state = state.copyWith(preferences: AsyncError(e, st));
    }
  }

  Future<void> updatePreferences(NotificationPreferences prefs) async {
    if (state.isSubmitting) return;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateNotificationPreferences(prefs);
      state = state.copyWith(preferences: AsyncData(prefs), isSubmitting: false);
    } catch (e) {
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      rethrow;
    }
  }
}
