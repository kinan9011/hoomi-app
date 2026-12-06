// Wardrobe looks list controller (Phase 4) — `/wardrobe/looks`: list,
// create, delete, and clone. Per-look editing/item-swap lives in
// wardrobe_look_detail_controller.dart (family by lookId).
//
// NOTE (looks.md, "could not verify"): the exact per-row shape of
// `GET /looks` was never independently confirmed by the Phase 0 freeze —
// only the `{"looks": [...]}` envelope key is certain. This controller
// therefore treats each row as an opaque JSON map and extracts only the
// handful of display fields defensively (never asserting a wire contract
// the freeze didn't confirm), rather than deserializing into a strict
// Freezed model.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

/// A defensively-extracted display summary of one `GET /looks` row. Every
/// field is best-effort — the exact wire shape of this list row was not
/// independently confirmed in the Phase 0 freeze (see looks.md).
class WardrobeLookSummary {
  const WardrobeLookSummary({
    required this.id,
    this.name,
    this.occasion,
    this.season,
    this.dressCode,
    this.coverUrl,
  });

  factory WardrobeLookSummary.fromRawRow(WardrobeRawRow row) {
    String? readString(List<String> keys) {
      for (final key in keys) {
        final value = row[key];
        if (value is String && value.isNotEmpty) return value;
      }
      return null;
    }

    return WardrobeLookSummary(
      id: readString(['id', 'Id', 'ID']) ?? '',
      name: readString(['name', 'Name']),
      occasion: readString(['occasion', 'Occasion']),
      season: readString(['season', 'Season']),
      dressCode: readString(['dress_code', 'DressCode']),
      coverUrl: readString(['cover_url']),
    );
  }

  final String id;
  final String? name;
  final String? occasion;
  final String? season;
  final String? dressCode;

  /// Relative cover photo path: the look's stored cover, else the first
  /// piece (by position) with a photo; null when no piece has one.
  final String? coverUrl;
}

enum WardrobeLooksListStatus { initial, loading, loaded, empty, failure }

class WardrobeLooksState {
  const WardrobeLooksState({
    required this.status,
    required this.looks,
    required this.isRefreshing,
    this.error,
    required this.createStatus,
    this.createError,
    this.lastCreatedLookId,
    required this.pendingDeleteIds,
    this.deleteError,
    required this.pendingCloneIds,
    this.cloneError,
    this.lastClonedLookId,
  });

  const WardrobeLooksState.initial()
    : status = WardrobeLooksListStatus.initial,
      looks = const <WardrobeLookSummary>[],
      isRefreshing = false,
      error = null,
      createStatus = WardrobeMutationStatus.idle,
      createError = null,
      lastCreatedLookId = null,
      pendingDeleteIds = const <String>{},
      deleteError = null,
      pendingCloneIds = const <String>{},
      cloneError = null,
      lastClonedLookId = null;

  final WardrobeLooksListStatus status;
  final List<WardrobeLookSummary> looks;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus createStatus;
  final Object? createError;
  final String? lastCreatedLookId;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;
  final Set<String> pendingCloneIds;
  final Object? cloneError;
  final String? lastClonedLookId;

  WardrobeLooksState copyWith({
    WardrobeLooksListStatus? status,
    List<WardrobeLookSummary>? looks,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    String? lastCreatedLookId,
    bool clearLastCreatedLookId = false,
    Set<String>? pendingDeleteIds,
    Object? deleteError,
    bool clearDeleteError = false,
    Set<String>? pendingCloneIds,
    Object? cloneError,
    bool clearCloneError = false,
    String? lastClonedLookId,
    bool clearLastClonedLookId = false,
  }) {
    return WardrobeLooksState(
      status: status ?? this.status,
      looks: looks ?? this.looks,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      lastCreatedLookId: clearLastCreatedLookId
          ? null
          : (lastCreatedLookId ?? this.lastCreatedLookId),
      pendingDeleteIds: pendingDeleteIds ?? this.pendingDeleteIds,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      pendingCloneIds: pendingCloneIds ?? this.pendingCloneIds,
      cloneError: clearCloneError ? null : (cloneError ?? this.cloneError),
      lastClonedLookId: clearLastClonedLookId
          ? null
          : (lastClonedLookId ?? this.lastClonedLookId),
    );
  }
}

final wardrobeLooksControllerProvider =
    StateNotifierProvider<WardrobeLooksController, WardrobeLooksState>((ref) {
      // Keep-alive list: rebuild (and refetch) when the active collection
      // changes, otherwise the previous collection's looks stay on screen.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeLooksController(
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'look'}),
        controller.refresh,
      );
      return controller;
    });

class WardrobeLooksController extends StateNotifier<WardrobeLooksState> {
  WardrobeLooksController({
    required WardrobePlanningRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeLooksState.initial());

  final WardrobePlanningRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.looks.isEmpty);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _fetch({required bool showLoading}) async {
    if (showLoading) {
      state = state.copyWith(
        status: WardrobeLooksListStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchLooks(cancelToken: _cancelToken);
      if (!mounted) return;
      final looks = response.looks
          .map(WardrobeLookSummary.fromRawRow)
          .toList(growable: false);
      state = state.copyWith(
        status: looks.isEmpty
            ? WardrobeLooksListStatus.empty
            : WardrobeLooksListStatus.loaded,
        looks: looks,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeLooksController] load failed');
      state = state.copyWith(status: WardrobeLooksListStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeLooksController] load failed');
      state = state.copyWith(
        status: WardrobeLooksListStatus.failure,
        error: error,
      );
    }
  }

  // ─── Create ───────────────────────────────────────────────────────────────

  Future<bool> createLook(WardrobeLookWriteRequest request) async {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.submitting,
      clearCreateError: true,
      clearLastCreatedLookId: true,
    );
    try {
      final result = await _repository.createLook(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      final createdId = _extractLookId(result.look);
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.success,
        lastCreatedLookId: createdId,
      );
      await _fetch(showLoading: false);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLooksController] createLook failed');
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.failure,
        createError: error,
      );
      return false;
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.idle,
      clearCreateError: true,
      clearLastCreatedLookId: true,
    );
  }

  // ─── Delete ───────────────────────────────────────────────────────────────

  Future<bool> deleteLook(String id) async {
    if (state.pendingDeleteIds.contains(id)) return false;
    state = state.copyWith(
      pendingDeleteIds: {...state.pendingDeleteIds, id},
      clearDeleteError: true,
    );
    try {
      try {
        await _repository.deleteLook(id, cancelToken: _cancelToken);
      } on NotFoundException {
        // Already deleted (WR31: a second delete is a 404) — same outcome.
      }
      if (!mounted) return true;
      final remaining = state.looks
          .where((l) => l.id != id)
          .toList(growable: false);
      state = state.copyWith(
        looks: remaining,
        status: remaining.isEmpty
            ? WardrobeLooksListStatus.empty
            : state.status,
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLooksController] deleteLook failed');
      state = state.copyWith(
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
        deleteError: error,
      );
      return false;
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(clearDeleteError: true);
  }

  // ─── Clone ────────────────────────────────────────────────────────────────

  Future<String?> cloneLook(String id) async {
    if (state.pendingCloneIds.contains(id)) return null;
    state = state.copyWith(
      pendingCloneIds: {...state.pendingCloneIds, id},
      clearCloneError: true,
      clearLastClonedLookId: true,
    );
    try {
      final result = await _repository.cloneLook(id, cancelToken: _cancelToken);
      if (!mounted) return result.newLookId;
      state = state.copyWith(
        pendingCloneIds: {...state.pendingCloneIds}..remove(id),
        lastClonedLookId: result.newLookId,
      );
      await _fetch(showLoading: false);
      return result.newLookId;
    } catch (error) {
      if (!mounted) return null;
      printError(error, null, '[WardrobeLooksController] cloneLook failed');
      state = state.copyWith(
        pendingCloneIds: {...state.pendingCloneIds}..remove(id),
        cloneError: error,
      );
      return null;
    }
  }

  void clearCloneFeedback() {
    state = state.copyWith(clearCloneError: true, clearLastClonedLookId: true);
  }

  String? _extractLookId(Object? look) {
    if (look is Map<String, dynamic>) {
      for (final key in ['id', 'Id', 'ID']) {
        final value = look[key];
        if (value is String && value.isNotEmpty) return value;
      }
    }
    return null;
  }
}
