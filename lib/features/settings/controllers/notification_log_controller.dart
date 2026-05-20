import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class NotificationLogState {
  const NotificationLogState({
    required this.entries,
    required this.isClearing,
    this.topicFilter,
    this.statusFilter,
  });

  const NotificationLogState.initial()
    : entries = const AsyncLoading(),
      isClearing = false,
      topicFilter = null,
      statusFilter = null;

  final AsyncValue<List<NotificationLogEntry>> entries;
  final bool isClearing;
  final String? topicFilter;
  final String? statusFilter;

  NotificationLogState copyWith({
    AsyncValue<List<NotificationLogEntry>>? entries,
    bool? isClearing,
    String? topicFilter,
    String? statusFilter,
  }) {
    return NotificationLogState(
      entries: entries ?? this.entries,
      isClearing: isClearing ?? this.isClearing,
      topicFilter: topicFilter ?? this.topicFilter,
      statusFilter: statusFilter ?? this.statusFilter,
    );
  }
}

final notificationLogControllerProvider =
    StateNotifierProvider<NotificationLogController, NotificationLogState>((
      ref,
    ) {
      return NotificationLogController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });

class NotificationLogController
    extends StateNotifier<NotificationLogState> {
  NotificationLogController({required SettingsRepository repository})
    : _repository = repository,
      super(const NotificationLogState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(entries: const AsyncLoading());
    try {
      final result = await _repository.fetchNotificationLog(
        topic: state.topicFilter,
        status: state.statusFilter,
        limit: 100,
      );
      state = state.copyWith(entries: AsyncData(result));
    } catch (e, st) {
      printError(e, st, '[NotificationLogController] load failed');
      state = state.copyWith(entries: AsyncError(e, st));
    }
  }

  void setTopicFilter(String? topic) {
    state = state.copyWith(topicFilter: topic);
    load();
  }

  void setStatusFilter(String? status) {
    state = state.copyWith(statusFilter: status);
    load();
  }

  Future<void> clearLog() async {
    state = state.copyWith(isClearing: true);
    try {
      await _repository.clearNotificationLog();
      state = state.copyWith(
        isClearing: false,
        entries: const AsyncData([]),
      );
    } catch (e, st) {
      printError(e, st, '[NotificationLogController] clearLog failed');
      state = state.copyWith(isClearing: false, entries: AsyncError(e, st));
    }
  }
}
