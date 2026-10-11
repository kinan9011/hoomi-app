// Wardrobe single-look controller (Phase 4) — `/wardrobe/looks/:id` and
// `/wardrobe/looks/:id/edit`: fetch, meta update, item add (via full
// replace — there is no dedicated "add" endpoint, see looks.md), item swap,
// and item remove. List-level create/delete/clone lives in
// wardrobe_looks_controller.dart.
//
// NOTE (looks.md blocker): `LookDetail` has no JSON tags, so its `Look`
// field is PascalCase and its own nested shape was not independently
// confirmed — kept as a raw JSON value in [WardrobeLookDetail.look]. This
// controller extracts only the handful of meta fields it needs
// defensively, the same tolerant approach as the looks list controller.
//
// `SwapLookItem`/`RemoveLookItem`/a generic "look not found" on `UpdateLook`
// all surface as 422, not 404 — this controller does not attempt to
// re-guess a 404 for these operations; it trusts whatever AppException
// subtype the repository already mapped.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeLookDetailStatus { initial, loading, loaded, notFound, failure }

/// Best-effort meta extracted from the untyped `Look` value — see the file
/// doc comment.
class WardrobeLookMeta {
  const WardrobeLookMeta({
    this.name,
    this.occasion,
    this.season,
    this.weather,
    this.dressCode,
    this.notes,
    this.rating,
  });

  factory WardrobeLookMeta.fromRaw(Object? look) {
    if (look is! Map<String, dynamic>) return const WardrobeLookMeta();
    String? readString(List<String> keys) {
      for (final key in keys) {
        final value = look[key];
        if (value is String && value.isNotEmpty) return value;
      }
      return null;
    }

    int? readInt(List<String> keys) {
      for (final key in keys) {
        final value = look[key];
        if (value is int) return value;
        if (value is num) return value.toInt();
      }
      return null;
    }

    return WardrobeLookMeta(
      name: readString(['name', 'Name']),
      occasion: readString(['occasion', 'Occasion']),
      season: readString(['season', 'Season']),
      weather: readString(['weather', 'Weather']),
      dressCode: readString(['dress_code', 'DressCode']),
      notes: readString(['notes', 'Notes']),
      rating: readInt(['rating', 'Rating']),
    );
  }

  final String? name;
  final String? occasion;
  final String? season;
  final String? weather;
  final String? dressCode;
  final String? notes;
  final int? rating;
}

class WardrobeLookDetailState {
  const WardrobeLookDetailState({
    required this.lookId,
    required this.status,
    this.meta,
    required this.items,
    this.error,
    required this.isRefreshing,
    required this.saveStatus,
    this.saveError,
    this.saveBlocks,
    required this.itemMutationStatus,
    this.itemMutationError,
  });

  WardrobeLookDetailState.initial(this.lookId)
    : status = WardrobeLookDetailStatus.initial,
      meta = null,
      items = const <WardrobeLookItem>[],
      error = null,
      isRefreshing = false,
      saveStatus = WardrobeMutationStatus.idle,
      saveError = null,
      saveBlocks = null,
      itemMutationStatus = WardrobeMutationStatus.idle,
      itemMutationError = null;

  final String lookId;
  final WardrobeLookDetailStatus status;
  final WardrobeLookMeta? meta;
  final List<WardrobeLookItem> items;
  final Object? error;
  final bool isRefreshing;
  final WardrobeMutationStatus saveStatus;
  final Object? saveError;
  final List<WardrobeRuleFinding>? saveBlocks;
  final WardrobeMutationStatus itemMutationStatus;
  final Object? itemMutationError;

  WardrobeLookDetailState copyWith({
    WardrobeLookDetailStatus? status,
    WardrobeLookMeta? meta,
    List<WardrobeLookItem>? items,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
    WardrobeMutationStatus? saveStatus,
    Object? saveError,
    bool clearSaveError = false,
    List<WardrobeRuleFinding>? saveBlocks,
    bool clearSaveBlocks = false,
    WardrobeMutationStatus? itemMutationStatus,
    Object? itemMutationError,
    bool clearItemMutationError = false,
  }) {
    return WardrobeLookDetailState(
      lookId: lookId,
      status: status ?? this.status,
      meta: meta ?? this.meta,
      items: items ?? this.items,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      saveStatus: saveStatus ?? this.saveStatus,
      saveError: clearSaveError ? null : (saveError ?? this.saveError),
      saveBlocks: clearSaveBlocks ? null : (saveBlocks ?? this.saveBlocks),
      itemMutationStatus: itemMutationStatus ?? this.itemMutationStatus,
      itemMutationError: clearItemMutationError
          ? null
          : (itemMutationError ?? this.itemMutationError),
    );
  }
}

final wardrobeLookDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeLookDetailController, WardrobeLookDetailState, String>((
      ref,
      lookId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeLookDetailController(
        lookId: lookId,
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class WardrobeLookDetailController
    extends StateNotifier<WardrobeLookDetailState> {
  WardrobeLookDetailController({
    required String lookId,
    required WardrobePlanningRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(WardrobeLookDetailState.initial(lookId));

  final WardrobePlanningRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.meta == null
          ? WardrobeLookDetailStatus.loading
          : state.status,
      clearError: true,
    );
    await _loadDetail();
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadDetail();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _loadDetail() async {
    try {
      final detail = await _repository.fetchLook(
        state.lookId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeLookDetailStatus.loaded,
        meta: WardrobeLookMeta.fromRaw(detail.look),
        items: detail.items,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeLookDetailController] load failed');
      state = state.copyWith(
        status: WardrobeLookDetailStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeLookDetailController] load failed');
      state = state.copyWith(
        status: WardrobeLookDetailStatus.failure,
        error: error,
      );
    }
  }

  // ─── Meta update (name/occasion/season/weather/dress_code/notes/rating) ──
  //
  // Callers MUST build [request] without an `items` field (leave it null).
  // An omitted/null `items` leaves the existing item set untouched
  // server-side (see looks.md), so meta edits never risk clobbering the
  // item list — the edit form only ever presents meta fields, never items.

  Future<bool> updateMeta(
    WardrobeLookWriteRequest request, {
    bool forceSave = false,
  }) => _save(request.copyWith(forceSave: forceSave));

  // ─── Item add (full-replace — no dedicated "add" endpoint exists) ────────

  Future<bool> addItem(WardrobeLookItemInput newItem) {
    final currentMeta = state.meta;
    final request = WardrobeLookWriteRequest(
      name: currentMeta?.name ?? '',
      occasion: currentMeta?.occasion,
      season: currentMeta?.season,
      weather: currentMeta?.weather,
      dressCode: currentMeta?.dressCode,
      notes: currentMeta?.notes,
      rating: currentMeta?.rating,
      items: [
        ...state.items.map(
          (item) => WardrobeLookItemInput(
            itemId: item.itemId,
            role: item.role,
            slot: item.slot,
            position: item.position,
            isRequired: item.isRequired,
          ),
        ),
        newItem,
      ],
    );
    return _save(request);
  }

  Future<bool> _save(WardrobeLookWriteRequest request) async {
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.submitting,
      clearSaveError: true,
      clearSaveBlocks: true,
    );
    try {
      final result = await _repository.updateLook(
        state.lookId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        meta: WardrobeLookMeta.fromRaw(result.look),
        items: result.items,
        saveStatus: WardrobeMutationStatus.success,
      );
      return true;
    } on WardrobeLookBlockedException catch (error) {
      if (!mounted) return false;
      state = state.copyWith(
        saveStatus: WardrobeMutationStatus.failure,
        saveError: error,
        saveBlocks: error.blocks,
      );
      return false;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLookDetailController] save failed');
      state = state.copyWith(
        saveStatus: WardrobeMutationStatus.failure,
        saveError: error,
      );
      return false;
    }
  }

  void clearSaveFeedback() {
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.idle,
      clearSaveError: true,
      clearSaveBlocks: true,
    );
  }

  // ─── Swap / remove a single item ──────────────────────────────────────────

  Future<bool> swapItem(String oldItemId, WardrobeLookItemInput newItem) async {
    state = state.copyWith(
      itemMutationStatus: WardrobeMutationStatus.submitting,
      clearItemMutationError: true,
    );
    try {
      await _repository.swapLookItem(
        state.lookId,
        oldItemId,
        newItem,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      await _loadDetail();
      if (!mounted) return true;
      state = state.copyWith(
        itemMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLookDetailController] swapItem failed');
      state = state.copyWith(
        itemMutationStatus: WardrobeMutationStatus.failure,
        itemMutationError: error,
      );
      return false;
    }
  }

  Future<bool> removeItem(String itemId) async {
    state = state.copyWith(
      itemMutationStatus: WardrobeMutationStatus.submitting,
      clearItemMutationError: true,
    );
    try {
      await _repository.removeLookItem(
        state.lookId,
        itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        items: state.items
            .where((item) => item.itemId != itemId)
            .toList(growable: false),
        itemMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLookDetailController] removeItem failed',
      );
      state = state.copyWith(
        itemMutationStatus: WardrobeMutationStatus.failure,
        itemMutationError: error,
      );
      return false;
    }
  }

  void clearItemMutationFeedback() {
    state = state.copyWith(
      itemMutationStatus: WardrobeMutationStatus.idle,
      clearItemMutationError: true,
    );
  }
}
