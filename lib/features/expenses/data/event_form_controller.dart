import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (event id).

final eventFormControllerProvider =
    StateNotifierProvider.family<
      EventFormController,
      AsyncValue<void>,
      String?
    >((ref, eventId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return EventFormController(
        repository: ref.read(expensesRepositoryProvider),
        eventId: eventId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class EventFormController extends StateNotifier<AsyncValue<void>> {
  EventFormController({
    required ExpensesRepository repository,
    required String? eventId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _eventId = eventId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _eventId;
  final CancelToken _cancelToken;

  Future<FinanceEventOut> saveCreate(FinanceEventCreate request) async {
    state = const AsyncValue.loading();
    try {
      final event = await _repository.createEvent(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return event;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[EventFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[EventFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<FinanceEventOut> saveEdit(
    String id,
    FinanceEventUpdate request,
  ) async {
    state = const AsyncValue.loading();
    try {
      final event = await _repository.updateEvent(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return event;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[EventFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[EventFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns eventId when in edit mode, null when in create mode.
  String? get eventId => _eventId;
}
