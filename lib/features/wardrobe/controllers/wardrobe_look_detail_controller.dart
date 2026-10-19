// Wardrobe single-look controller (Phase 4) — `/wardrobe/looks/:id` and
// `/wardrobe/looks/:id/edit`: fetch, meta update, item add (via full
// replace — there is no dedicated "add" endpoint, see looks.md), item swap,
// and item remove. List-level create/delete/clone lives in
// wardrobe_looks_controller.dart.
//
// `GET /looks/{id}` returns `look` (snake_case `LookRow`) + `items`. Only the
// meta fields this screen needs are extracted.
//
// A meta-only `PUT /looks/{id}` omits `items`, which keeps the look's items
// (WR23). Item add still sends the full list (there is no add endpoint).
//
// A deleted look, or an item no longer in it, is a 404 on update/swap/remove
// (WR30/WR31): the controller then reloads, which lands on
// [WardrobeLookDetailStatus.notFound] when the look itself is gone.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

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
      name: readString(['name']),
      occasion: readString(['occasion']),
      season: readString(['season']),
      weather: readString(['weather']),
      dressCode: readString(['dress_code']),
      notes: readString(['notes']),
      rating: readInt(['rating']),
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
    this.lastWarnings = const <WardrobeRuleFinding>[],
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
      itemMutationError = null,
      lastWarnings = const <WardrobeRuleFinding>[];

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

  /// Warning-severity rule findings from the most recent successful save
  /// (never blocks). Empty when the save raised none.
  final List<WardrobeRuleFinding> lastWarnings;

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
    List<WardrobeRuleFinding>? lastWarnings,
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
      lastWarnings: lastWarnings ?? this.lastWarnings,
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
      final controller = WardrobeLookDetailController(
        lookId: lookId,
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'look'}, id: lookId),
        controller.refresh,
      );
      return controller;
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
    } on NotFoundException catch (error) {
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeLookDetailStatus.notFound,
        error: error,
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
  // The edit form only presents meta fields; `items` is left out so the
  // server keeps the look's items (see the file doc comment).

  Future<bool> updateMeta(
    WardrobeLookWriteRequest request, {
    bool forceSave = false,
  }) => _save(request.copyWith(items: null, forceSave: forceSave));

  // ─── Item add (full-replace — no dedicated "add" endpoint exists) ────────

  /// Appends [newItem] (placed after the last item when it has no explicit
  /// position). Pass [forceSave] to override a `block` rule finding the
  /// previous attempt reported in [WardrobeLookDetailState.saveBlocks].
  Future<bool> addItem(
    WardrobeLookItemInput newItem, {
    bool forceSave = false,
  }) {
    final placed = newItem.position == null
        ? newItem.copyWith(position: _nextPosition())
        : newItem;
    return _save(
      _metaRequest().copyWith(
        items: [..._currentItemInputs(), placed],
        forceSave: forceSave,
      ),
    );
  }

  /// The meta fields as last loaded, as a write request (no items).
  WardrobeLookWriteRequest _metaRequest() {
    final currentMeta = state.meta;
    return WardrobeLookWriteRequest(
      name: currentMeta?.name ?? '',
      occasion: currentMeta?.occasion,
      season: currentMeta?.season,
      weather: currentMeta?.weather,
      dressCode: currentMeta?.dressCode,
      notes: currentMeta?.notes,
      rating: currentMeta?.rating,
    );
  }

  List<WardrobeLookItemInput> _currentItemInputs() => [
    for (final item in state.items)
      WardrobeLookItemInput(
        itemId: item.itemId,
        role: item.role,
        slot: item.slot,
        position: item.position,
        isRequired: item.isRequired,
      ),
  ];

  int _nextPosition() {
    var next = 0;
    for (final item in state.items) {
      if (item.position >= next) next = item.position + 1;
    }
    return next;
  }

  Future<bool> _save(WardrobeLookWriteRequest request) async {
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.submitting,
      clearSaveError: true,
      clearSaveBlocks: true,
      lastWarnings: const <WardrobeRuleFinding>[],
    );
    try {
      final result = await _repository.updateLook(
        state.lookId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      final meta = WardrobeLookMeta.fromRaw(result.look);
      state = state.copyWith(
        // The ent row omits zero values; fall back to what was sent so an
        // emptied note or a cleared rating do not resurrect stale values.
        meta: WardrobeLookMeta(
          name: meta.name ?? request.name,
          occasion: meta.occasion ?? request.occasion,
          season: meta.season ?? request.season,
          weather: meta.weather ?? request.weather,
          dressCode: meta.dressCode ?? request.dressCode,
          notes: meta.notes ?? request.notes,
          rating: meta.rating ?? request.rating,
        ),
        items: result.items,
        saveStatus: WardrobeMutationStatus.success,
        lastWarnings: result.warnings,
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
      await _reloadIfGone(error);
      return false;
    }
  }

  void clearSaveFeedback() {
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.idle,
      clearSaveError: true,
      clearSaveBlocks: true,
      lastWarnings: const <WardrobeRuleFinding>[],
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
      await _reloadIfGone(error);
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
      await _reloadIfGone(error);
      return false;
    }
  }

  /// A 404 on a write means the look was deleted or the item is no longer
  /// in it: reload so the screen shows what is really there.
  Future<void> _reloadIfGone(Object error) async {
    if (error is NotFoundException && mounted) await _loadDetail();
  }

  void clearItemMutationFeedback() {
    state = state.copyWith(
      itemMutationStatus: WardrobeMutationStatus.idle,
      clearItemMutationError: true,
    );
  }
}
