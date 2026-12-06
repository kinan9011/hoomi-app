// Phase 24 (v2.3) — Envelope budgeting controllers.
//
// Three controllers cover the envelope surface:
//   - envelopesListControllerProvider: list with status filter
//   - envelopeFormControllerProvider: create/edit form state
//   - envelopeDetailControllerProvider: detail (envelope + forecast +
//     funding events) for a single envelope id

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import 'expenses_repository.dart';

// ─── List ────────────────────────────────────────────────────────────────────

enum EnvelopesListStatus { idle, loading, loaded, error }

class EnvelopesListState {
  const EnvelopesListState({
    required this.status,
    required this.statusFilter,
    required this.envelopes,
    required this.error,
  });

  const EnvelopesListState.initial()
    : status = EnvelopesListStatus.idle,
      // '' = backend default: everything except archived (active AND
      // completed). Filtering on 'active' hid completed envelopes entirely.
      statusFilter = '',
      envelopes = const <EnvelopeOutV2>[],
      error = null;

  final EnvelopesListStatus status;
  final String statusFilter;
  final List<EnvelopeOutV2> envelopes;
  final Object? error;

  EnvelopesListState copyWith({
    EnvelopesListStatus? status,
    String? statusFilter,
    List<EnvelopeOutV2>? envelopes,
    Object? error,
    bool clearError = false,
  }) {
    return EnvelopesListState(
      status: status ?? this.status,
      statusFilter: statusFilter ?? this.statusFilter,
      envelopes: envelopes ?? this.envelopes,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class EnvelopesListController extends StateNotifier<EnvelopesListState> {
  EnvelopesListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const EnvelopesListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  void setStatusFilter(String filter) {
    if (filter == state.statusFilter) return;
    state = state.copyWith(statusFilter: filter, clearError: true);
    load();
  }

  int _generation = 0;

  Future<void> load() async {
    final generation = ++_generation;
    final filter = state.statusFilter;
    state = state.copyWith(
      status: EnvelopesListStatus.loading,
      clearError: true,
    );
    try {
      final list = await _repository.fetchEnvelopes(
        status: filter,
        cancelToken: _cancelToken,
      );
      // A newer load (e.g. the archived toggle) owns the state now.
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        status: EnvelopesListStatus.loaded,
        envelopes: list,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || generation != _generation) return;
      printError(e, null, '[EnvelopesListController] load failed');
      state = state.copyWith(status: EnvelopesListStatus.error, error: e);
    } catch (e, st) {
      if (!mounted || generation != _generation) return;
      printError(e, st, '[EnvelopesListController] load failed');
      state = state.copyWith(status: EnvelopesListStatus.error, error: e);
    }
  }
}

final envelopesListControllerProvider =
    StateNotifierProvider.autoDispose<
      EnvelopesListController,
      EnvelopesListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = EnvelopesListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });

// ─── Form (create + edit) ────────────────────────────────────────────────────

enum EnvelopeFormMode { create, edit }

enum EnvelopeFormStatus { idle, saving, saved, error }

class EnvelopeFormState {
  const EnvelopeFormState({
    required this.mode,
    required this.draft,
    required this.status,
    required this.error,
  });

  const EnvelopeFormState.createInitial()
    : mode = EnvelopeFormMode.create,
      draft = null,
      status = EnvelopeFormStatus.idle,
      error = null;

  const EnvelopeFormState.editInitial(this.draft)
    : mode = EnvelopeFormMode.edit,
      status = EnvelopeFormStatus.idle,
      error = null;

  final EnvelopeFormMode mode;
  final EnvelopeOutV2? draft;
  final EnvelopeFormStatus status;
  final Object? error;

  EnvelopeFormState copyWith({
    EnvelopeFormMode? mode,
    EnvelopeOutV2? draft,
    EnvelopeFormStatus? status,
    Object? error,
    bool clearError = false,
  }) {
    return EnvelopeFormState(
      mode: mode ?? this.mode,
      draft: draft ?? this.draft,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class EnvelopeFormController extends StateNotifier<EnvelopeFormState> {
  EnvelopeFormController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    String? editId,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _editId = editId,
       super(
         editId == null
             ? const EnvelopeFormState.createInitial()
             : _loadEdit(repository, cancelToken, editId),
       );

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String? _editId;

  static EnvelopeFormState _loadEdit(
    ExpensesRepository repo,
    CancelToken token,
    String id,
  ) {
    // Initial state is empty; the screen awaits `loadExisting(id)` on init.
    return EnvelopeFormState(
      mode: EnvelopeFormMode.edit,
      draft: null,
      status: EnvelopeFormStatus.idle,
      error: null,
    );
  }

  Future<void> loadExisting(String id) async {
    if (state.mode != EnvelopeFormMode.edit) return;
    state = state.copyWith(clearError: true);
    try {
      final env = await _repository.fetchEnvelope(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(draft: env);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[EnvelopeFormController] load failed');
      state = state.copyWith(error: e);
    } catch (e, st) {
      if (!mounted) return;
      printError(e, st, '[EnvelopeFormController] load failed');
      state = state.copyWith(error: e);
    }
  }

  Future<EnvelopeOutV2?> submit({
    String? name,
    String? kind,
    String? targetAmount,
    String? currency,
    String? fundingAccountId,
    DateTime? dueDate,
    String? cadence,
    String? amountPerOccurrence,
    DateTime? startDate,
    bool? rolloverSurplus,
    String? notes,
  }) async {
    // Double-tap guard: a second submit while saving would create twice.
    if (state.status == EnvelopeFormStatus.saving) return null;
    state = state.copyWith(status: EnvelopeFormStatus.saving, clearError: true);
    try {
      final EnvelopeOutV2 result;
      switch (state.mode) {
        case EnvelopeFormMode.create:
          if (name == null ||
              kind == null ||
              targetAmount == null ||
              currency == null ||
              fundingAccountId == null ||
              dueDate == null ||
              cadence == null ||
              amountPerOccurrence == null) {
            state = state.copyWith(
              status: EnvelopeFormStatus.error,
              error: ArgumentError('Missing required fields'),
            );
            return null;
          }
          result = await _repository.createEnvelope(
            EnvelopeCreate(
              name: name,
              kind: kind,
              targetAmount: targetAmount,
              currency: currency,
              fundingAccountId: fundingAccountId,
              dueDate: dueDate,
              cadence: cadence,
              amountPerOccurrence: amountPerOccurrence,
              startDate: startDate,
              rolloverSurplus: rolloverSurplus ?? false,
              notes: notes,
            ),
            cancelToken: _cancelToken,
          );
          break;
        case EnvelopeFormMode.edit:
          final id = _editId;
          if (id == null) {
            state = state.copyWith(
              status: EnvelopeFormStatus.error,
              error: ArgumentError('Missing envelope id for edit'),
            );
            return null;
          }
          result = await _repository.updateEnvelope(
            id,
            EnvelopeUpdate(
              name: name,
              targetAmount: targetAmount,
              currency: currency,
              fundingAccountId: fundingAccountId,
              dueDate: dueDate,
              cadence: cadence,
              amountPerOccurrence: amountPerOccurrence,
              startDate: startDate,
              rolloverSurplus: rolloverSurplus,
              notes: notes,
            ),
            cancelToken: _cancelToken,
          );
          break;
      }
      if (!mounted) return result;
      state = state.copyWith(status: EnvelopeFormStatus.saved, draft: result);
      return result;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(e, null, '[EnvelopeFormController] submit failed');
      state = state.copyWith(status: EnvelopeFormStatus.error, error: e);
      return null;
    } catch (e, st) {
      if (!mounted) return null;
      printError(e, st, '[EnvelopeFormController] submit failed');
      state = state.copyWith(status: EnvelopeFormStatus.error, error: e);
      return null;
    }
  }
}

/// Key: nullable envelope id. null = create mode, non-null = edit mode.
final envelopeFormControllerProvider = StateNotifierProvider.autoDispose
    .family<EnvelopeFormController, EnvelopeFormState, String?>((ref, editId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return EnvelopeFormController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        editId: editId,
      );
    });

// ─── Funding account options ────────────────────────────────────────────────

/// Accounts offered as the envelope's funding account (visible, not deleted).
/// One `/accounts` call; errors surface so the form can offer a retry.
final envelopeFundingAccountsProvider =
    FutureProvider.autoDispose<List<AccountOut>>((ref) async {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final accounts = await ref
          .read(expensesRepositoryProvider)
          .fetchAccounts(cancelToken: cancelToken);
      return accounts.where((a) => !a.deleted).toList(growable: false);
    });

// ─── Detail (envelope + forecast + funding events) ──────────────────────────

enum EnvelopeDetailSectionStatus { idle, loading, loaded, error }

class EnvelopeDetailState {
  const EnvelopeDetailState({
    required this.status,
    required this.envelope,
    required this.forecast,
    required this.events,
    required this.error,
  });

  const EnvelopeDetailState.initial()
    : status = EnvelopeDetailSectionStatus.idle,
      envelope = null,
      forecast = null,
      events = const <FundingEventOutV2>[],
      error = null;

  final EnvelopeDetailSectionStatus status;
  final EnvelopeOutV2? envelope;
  final EnvelopeForecastOutV2? forecast;
  final List<FundingEventOutV2> events;
  final Object? error;

  EnvelopeDetailState copyWith({
    EnvelopeDetailSectionStatus? status,
    EnvelopeOutV2? envelope,
    EnvelopeForecastOutV2? forecast,
    List<FundingEventOutV2>? events,
    Object? error,
    bool clearError = false,
  }) {
    return EnvelopeDetailState(
      status: status ?? this.status,
      envelope: envelope ?? this.envelope,
      forecast: forecast ?? this.forecast,
      events: events ?? this.events,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class EnvelopeDetailController extends StateNotifier<EnvelopeDetailState> {
  EnvelopeDetailController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    required String envelopeId,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _envelopeId = envelopeId,
       super(const EnvelopeDetailState.initial()) {
    load();
  }

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String _envelopeId;

  Future<void> load({bool silent = false}) async {
    // `silent` keeps the current content on screen (pull-to-refresh, return
    // from edit) instead of swapping it for a spinner.
    state = state.copyWith(
      status: silent && state.envelope != null
          ? state.status
          : EnvelopeDetailSectionStatus.loading,
      clearError: true,
    );
    try {
      final results = await Future.wait(<Future<Object?>>[
        _repository.fetchEnvelope(_envelopeId, cancelToken: _cancelToken),
        _repository.fetchEnvelopeForecast(
          _envelopeId,
          cancelToken: _cancelToken,
        ),
        _repository.fetchFundingEvents(_envelopeId, cancelToken: _cancelToken),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        status: EnvelopeDetailSectionStatus.loaded,
        envelope: results[0] as EnvelopeOutV2,
        forecast: results[1] as EnvelopeForecastOutV2,
        events: results[2] as List<FundingEventOutV2>,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[EnvelopeDetailController] load failed');
      state = state.copyWith(
        status: EnvelopeDetailSectionStatus.error,
        error: e,
      );
    } catch (e, st) {
      if (!mounted) return;
      printError(e, st, '[EnvelopeDetailController] load failed');
      state = state.copyWith(
        status: EnvelopeDetailSectionStatus.error,
        error: e,
      );
    }
  }

  /// Soft archive — Phase 24 §4.5. Idempotent: returns the archived row
  /// even if the envelope was already archived.
  Future<EnvelopeOutV2?> archive() async {
    try {
      final archived = await _repository.archiveEnvelope(
        _envelopeId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return archived;
      state = state.copyWith(envelope: archived);
      return archived;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(e, null, '[EnvelopeDetailController] archive failed');
      state = state.copyWith(error: e);
      return null;
    } catch (e, st) {
      if (!mounted) return null;
      printError(e, st, '[EnvelopeDetailController] archive failed');
      state = state.copyWith(error: e);
      return null;
    }
  }
}

final envelopeDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<EnvelopeDetailController, EnvelopeDetailState, String>((
      ref,
      envelopeId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return EnvelopeDetailController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        envelopeId: envelopeId,
      );
    });
