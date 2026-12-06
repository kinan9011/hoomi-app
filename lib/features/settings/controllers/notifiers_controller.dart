import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class NotifiersState {
  const NotifiersState({
    required this.notifiers,
    required this.isSubmitting,
    this.testingId,
    this.deletingId,
    this.sectionError,
  });

  const NotifiersState.initial()
    : notifiers = const AsyncLoading(),
      isSubmitting = false,
      testingId = null,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupNotifier>> notifiers;
  final bool isSubmitting;
  final String? testingId;
  final String? deletingId;
  final Object? sectionError;

  NotifiersState copyWith({
    AsyncValue<List<GroupNotifier>>? notifiers,
    bool? isSubmitting,
    String? testingId,
    bool clearTestingId = false,
    String? deletingId,
    bool clearDeletingId = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return NotifiersState(
      notifiers: notifiers ?? this.notifiers,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      testingId: clearTestingId ? null : (testingId ?? this.testingId),
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final notifiersControllerProvider =
    StateNotifierProvider<NotifiersController, NotifiersState>((ref) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return NotifiersController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class NotifiersController extends StateNotifier<NotifiersState> {
  NotifiersController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const NotifiersState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      notifiers: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final data = await _repository.fetchNotifiers(cancelToken: _cancelToken);
      state = state.copyWith(notifiers: AsyncData(data));
    } catch (error, stack) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, stack, '[NotifiersController] load failed');
      state = state.copyWith(notifiers: AsyncError(error, stack));
    }
  }

  Future<void> createNotifier(String name, String url, bool isActive) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final newNotifier = await _repository.createNotifier(
        name,
        url,
        isActive,
        cancelToken: _cancelToken,
      );
      final current = state.notifiers.valueOrNull ?? [];
      state = state.copyWith(
        notifiers: AsyncData([newNotifier, ...current]),
        isSubmitting: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[NotifiersController] createNotifier failed');
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
  }

  Future<void> updateNotifier(
    String id, {
    required String name,
    String? url,
    required bool isActive,
  }) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateNotifier(
        id,
        name: name,
        url: url,
        isActive: isActive,
        cancelToken: _cancelToken,
      );
      final current = state.notifiers.valueOrNull ?? [];
      final updated = current
          .map(
            (n) => n.id == id
                ? n.copyWith(name: name, url: url ?? n.url, isActive: isActive)
                : n,
          )
          .toList();
      state = state.copyWith(
        notifiers: AsyncData(updated),
        isSubmitting: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[NotifiersController] updateNotifier failed');
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
  }

  Future<void> toggleActive(String id, bool isActive) async {
    final current = state.notifiers.valueOrNull ?? [];
    final notifier = current.where((n) => n.id == id).firstOrNull;
    if (notifier == null) return;
    // Optimistic update
    state = state.copyWith(
      notifiers: AsyncData(
        current
            .map((n) => n.id == id ? n.copyWith(isActive: isActive) : n)
            .toList(),
      ),
    );
    try {
      await _repository.updateNotifier(
        id,
        name: notifier.name,
        isActive: isActive,
        cancelToken: _cancelToken,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[NotifiersController] toggleActive failed');
      // Roll back
      state = state.copyWith(
        notifiers: AsyncData(current),
        sectionError: error,
      );
    }
  }

  Future<void> deleteNotifier(String id) async {
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteNotifier(id, cancelToken: _cancelToken);
      final current = state.notifiers.valueOrNull ?? [];
      state = state.copyWith(
        notifiers: AsyncData(current.where((n) => n.id != id).toList()),
        clearDeletingId: true,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[NotifiersController] deleteNotifier failed');
      state = state.copyWith(clearDeletingId: true, sectionError: error);
    }
  }

  /// Sends a test message through notifier [id]. Returns true when the
  /// server delivered it. The backend tests a URL, so this sends the saved
  /// notifier's URL.
  Future<bool> testNotifier(String id) async {
    final notifier = (state.notifiers.valueOrNull ?? [])
        .where((n) => n.id == id)
        .firstOrNull;
    if (notifier == null || state.testingId != null) return false;
    state = state.copyWith(testingId: id, clearSectionError: true);
    try {
      await _repository.testNotifier(notifier.url, cancelToken: _cancelToken);
      state = state.copyWith(clearTestingId: true);
      return true;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return false;
      }
      printError(error, null, '[NotifiersController] testNotifier failed');
      state = state.copyWith(clearTestingId: true, sectionError: error);
      return false;
    }
  }
}
