import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum EventListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class EventListState {
  const EventListState({
    required this.status,
    required this.events,
    this.error,
  });

  const EventListState.initial()
    : status = EventListStatus.initial,
      events = const <FinanceEventOut>[],
      error = null;

  final EventListStatus status;
  final List<FinanceEventOut> events;
  final Object? error;

  EventListState copyWith({
    EventListStatus? status,
    List<FinanceEventOut>? events,
    Object? error,
    bool clearError = false,
  }) {
    return EventListState(
      status: status ?? this.status,
      events: events ?? this.events,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final eventListControllerProvider =
    StateNotifierProvider<EventListController, EventListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return EventListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class EventListController extends StateNotifier<EventListState> {
  EventListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const EventListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: EventListStatus.loading, clearError: true);
    try {
      final events = await _repository.fetchEvents(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: EventListStatus.loaded,
        events: events,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[EventListController] load failed');
      state = state.copyWith(status: EventListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[EventListController] load failed');
      state = state.copyWith(status: EventListStatus.error, error: error);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteEvent(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.events
          .where((e) => e.id != id)
          .toList(growable: false);
      state = state.copyWith(events: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[EventListController] delete failed');
      await load();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[EventListController] delete failed');
      await load();
    }
  }

  /// Links a transaction to the event and refreshes the event's totalSpend.
  Future<void> linkTransaction(String eventId, String txId) async {
    try {
      await _repository.linkTransactionToEvent(
        eventId,
        txId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      await _refreshEvent(eventId);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[EventListController] linkTransaction failed');
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[EventListController] linkTransaction failed');
      rethrow;
    }
  }

  /// Unlinks a transaction from the event and refreshes the event's totalSpend.
  Future<void> unlinkTransaction(String eventId, String txId) async {
    try {
      await _repository.unlinkTransactionFromEvent(
        eventId,
        txId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      await _refreshEvent(eventId);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[EventListController] unlinkTransaction failed');
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[EventListController] unlinkTransaction failed');
      rethrow;
    }
  }

  /// Fetches the latest event data and replaces the matching entry in the list.
  Future<void> _refreshEvent(String eventId) async {
    try {
      final updated = await _repository.fetchEvent(
        eventId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        events: [
          for (final event in state.events)
            if (event.id == updated.id) updated else event,
        ],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      // Non-fatal: totalSpend may be stale but list is still functional.
      printError(error, null, '[EventListController] _refreshEvent failed');
    } catch (error) {
      printError(error, null, '[EventListController] _refreshEvent failed');
    }
  }
}
