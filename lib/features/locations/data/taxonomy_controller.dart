import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../tags/data/tags_repository.dart';
import '../../tags/models/tag_models.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

enum TaxonomyLoadStatus { initial, loading, loaded, empty, failure }

enum TaxonomyMutationStatus { idle, submitting, success, failure }

enum TaxonomyMutationNoteType { success, staleFiltersPruned, refreshFailure }

class TaxonomyStaleIds {
  const TaxonomyStaleIds({
    this.locationIds = const <String>[],
    this.tagIds = const <String>[],
  });

  final List<String> locationIds;
  final List<String> tagIds;

  bool get hasAny => locationIds.isNotEmpty || tagIds.isNotEmpty;
}

class TaxonomyMutationNote {
  const TaxonomyMutationNote({
    required this.type,
    this.staleIds = const TaxonomyStaleIds(),
  });

  final TaxonomyMutationNoteType type;
  final TaxonomyStaleIds staleIds;
}

class TaxonomyState {
  const TaxonomyState({
    required this.locationTree,
    required this.tags,
    required this.locationsStatus,
    required this.tagsStatus,
    required this.isRefreshing,
    required this.mutationStatus,
    this.locationsError,
    this.tagsError,
    this.mutationError,
    required this.expandedLocationIds,
    this.mutationNote,
    this.lastStaleIds = const TaxonomyStaleIds(),
    this.showItems = false,
  });

  const TaxonomyState.initial()
    : locationTree = const <LocationTreeNode>[],
      tags = const <InventoryTag>[],
      locationsStatus = TaxonomyLoadStatus.initial,
      tagsStatus = TaxonomyLoadStatus.initial,
      isRefreshing = false,
      mutationStatus = TaxonomyMutationStatus.idle,
      locationsError = null,
      tagsError = null,
      mutationError = null,
      expandedLocationIds = const <String>{},
      mutationNote = null,
      lastStaleIds = const TaxonomyStaleIds(),
      showItems = false;

  final List<LocationTreeNode> locationTree;
  final List<InventoryTag> tags;
  final TaxonomyLoadStatus locationsStatus;
  final TaxonomyLoadStatus tagsStatus;
  final bool isRefreshing;
  final TaxonomyMutationStatus mutationStatus;
  final Object? locationsError;
  final Object? tagsError;
  final Object? mutationError;
  final Set<String> expandedLocationIds;
  final TaxonomyMutationNote? mutationNote;
  final TaxonomyStaleIds lastStaleIds;
  final bool showItems;

  bool get hasAnyData => locationTree.isNotEmpty || tags.isNotEmpty;

  TaxonomyState copyWith({
    List<LocationTreeNode>? locationTree,
    List<InventoryTag>? tags,
    TaxonomyLoadStatus? locationsStatus,
    TaxonomyLoadStatus? tagsStatus,
    bool? isRefreshing,
    TaxonomyMutationStatus? mutationStatus,
    Object? locationsError,
    bool clearLocationsError = false,
    Object? tagsError,
    bool clearTagsError = false,
    Object? mutationError,
    bool clearMutationError = false,
    Set<String>? expandedLocationIds,
    TaxonomyMutationNote? mutationNote,
    bool clearMutationNote = false,
    TaxonomyStaleIds? lastStaleIds,
    bool? showItems,
  }) {
    return TaxonomyState(
      locationTree: locationTree ?? this.locationTree,
      tags: tags ?? this.tags,
      locationsStatus: locationsStatus ?? this.locationsStatus,
      tagsStatus: tagsStatus ?? this.tagsStatus,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      locationsError: clearLocationsError
          ? null
          : (locationsError ?? this.locationsError),
      tagsError: clearTagsError ? null : (tagsError ?? this.tagsError),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      expandedLocationIds: expandedLocationIds ?? this.expandedLocationIds,
      mutationNote: clearMutationNote ? null : (mutationNote ?? this.mutationNote),
      lastStaleIds: lastStaleIds ?? this.lastStaleIds,
      showItems: showItems ?? this.showItems,
    );
  }
}

final taxonomyControllerProvider =
    StateNotifierProvider<TaxonomyController, TaxonomyState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = TaxonomyController(
        locationsRepository: ref.read(locationsRepositoryProvider),
        tagsRepository: ref.read(tagsRepositoryProvider),
        cancelToken: cancelToken,
      )..load().._loadShowItems();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            locationMutated: (_) => ref.invalidateSelf(),
            tagMutated: (_) => ref.invalidateSelf(),
          );
        });
      });

      return controller;
    });

class TaxonomyController extends StateNotifier<TaxonomyState> {
  TaxonomyController({
    required LocationsRepository locationsRepository,
    required TagsRepository tagsRepository,
    required CancelToken cancelToken,
    SharedPreferencesAsync? prefs,
  }) : _locationsRepository = locationsRepository,
       _tagsRepository = tagsRepository,
       _cancelToken = cancelToken,
       _prefs = prefs ?? SharedPreferencesAsync(),
       super(const TaxonomyState.initial());

  final LocationsRepository _locationsRepository;
  final TagsRepository _tagsRepository;
  final CancelToken _cancelToken;
  final SharedPreferencesAsync _prefs;

  Future<void> load() async {
    state = state.copyWith(
      locationsStatus: TaxonomyLoadStatus.loading,
      tagsStatus: TaxonomyLoadStatus.loading,
      clearLocationsError: true,
      clearTagsError: true,
    );

    await _reloadData();
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearLocationsError: true,
      clearTagsError: true,
    );

    try {
      await _reloadData();
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  void toggleExpanded(String id) {
    final next = {...state.expandedLocationIds};
    if (!next.add(id)) {
      next.remove(id);
    }

    state = state.copyWith(expandedLocationIds: next);
  }

  Future<void> createLocation(
    LocationCreateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _locationsRepository.createLocation(input),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<void> updateLocation(
    String id,
    LocationUpdateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _locationsRepository.updateLocation(id, input),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<void> deleteLocation(
    String id, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _locationsRepository.deleteLocation(id),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<void> createTag(
    TagCreateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _tagsRepository.createTag(input),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<void> updateTag(
    String id,
    TagUpdateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _tagsRepository.updateTag(id, input),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<void> deleteTag(
    String id, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _tagsRepository.deleteTag(id),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  void clearMutationNote() {
    state = state.copyWith(clearMutationNote: true);
  }

  void expandAll() {
    final allIds = _flattenLocationIds(state.locationTree).toSet();
    state = state.copyWith(expandedLocationIds: allIds);
  }

  void collapseAll() {
    state = state.copyWith(expandedLocationIds: const <String>{});
  }

  Future<void> toggleShowItems() async {
    final next = !state.showItems;
    state = state.copyWith(showItems: next);
    await _prefs.setBool(Env.keyShowItems, next);
    await _reloadData();
  }

  TaxonomyStaleIds findStaleFilterIds({
    required Iterable<String> activeLocationIds,
    required Iterable<String> activeTagIds,
    List<LocationTreeNode>? locationTree,
    List<InventoryTag>? tags,
  }) {
    final availableLocationIds = _flattenLocationIds(
      locationTree ?? state.locationTree,
    ).toSet();
    final availableTagIds = (tags ?? state.tags).map((tag) => tag.id).toSet();

    return TaxonomyStaleIds(
      locationIds: activeLocationIds
          .where((id) => !availableLocationIds.contains(id))
          .toList(growable: false),
      tagIds: activeTagIds
          .where((id) => !availableTagIds.contains(id))
          .toList(growable: false),
    );
  }

  Future<void> _loadShowItems() async {
    try {
      final stored = await _prefs.getBool(Env.keyShowItems) ?? false;
      state = state.copyWith(showItems: stored);
    } catch (e) {
      printLog('[TaxonomyController] _loadShowItems failed: $e');
    }
  }

  Future<void> _reloadData() async {
    final previousExpanded = state.expandedLocationIds;
    List<LocationTreeNode>? nextLocationTree;
    List<InventoryTag>? nextTags;
    Object? locationsError;
    Object? tagsError;

    try {
      nextLocationTree = await _locationsRepository.fetchLocationTree(withItems: state.showItems, cancelToken: _cancelToken);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TaxonomyController] fetchLocationTree failed');
      locationsError = e;
    } catch (error) {
      printError(error, null, '[TaxonomyController] fetchLocationTree failed');
      locationsError = error;
    }

    try {
      nextTags = await _tagsRepository.fetchTags(cancelToken: _cancelToken);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TaxonomyController] fetchTags failed');
      tagsError = e;
    } catch (error) {
      printError(error, null, '[TaxonomyController] fetchTags failed');
      tagsError = error;
    }

    final resolvedLocationTree = nextLocationTree ?? state.locationTree;
    final resolvedTags = nextTags ?? state.tags;
    final prunedExpanded = _pruneExpandedIds(previousExpanded, resolvedLocationTree);

    state = state.copyWith(
      locationTree: resolvedLocationTree,
      tags: resolvedTags,
      locationsStatus: _resolveStatus(
        dataIsEmpty: resolvedLocationTree.isEmpty,
        error: locationsError,
      ),
      tagsStatus: _resolveStatus(
        dataIsEmpty: resolvedTags.isEmpty,
        error: tagsError,
      ),
      locationsError: locationsError,
      clearLocationsError: locationsError == null,
      tagsError: tagsError,
      clearTagsError: tagsError == null,
      expandedLocationIds: prunedExpanded,
    );
  }

  Future<void> _runMutation({
    required Future<void> Function() action,
    required Iterable<String> activeLocationFilterIds,
    required Iterable<String> activeTagFilterIds,
  }) async {
    state = state.copyWith(
      mutationStatus: TaxonomyMutationStatus.submitting,
      clearMutationError: true,
      clearMutationNote: true,
    );

    try {
      await action();
      await _reloadData();

      final staleIds = findStaleFilterIds(
        activeLocationIds: activeLocationFilterIds,
        activeTagIds: activeTagFilterIds,
      );
      final refreshFailed =
          state.locationsStatus == TaxonomyLoadStatus.failure ||
          state.tagsStatus == TaxonomyLoadStatus.failure;

      state = state.copyWith(
        mutationStatus: TaxonomyMutationStatus.success,
        lastStaleIds: staleIds,
        mutationNote: TaxonomyMutationNote(
          type: refreshFailed
              ? TaxonomyMutationNoteType.refreshFailure
              : staleIds.hasAny
              ? TaxonomyMutationNoteType.staleFiltersPruned
              : TaxonomyMutationNoteType.success,
          staleIds: staleIds,
        ),
      );
    } catch (error) {
      printError(error, null, '[TaxonomyController] _runMutation failed');
      state = state.copyWith(
        mutationStatus: TaxonomyMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  TaxonomyLoadStatus _resolveStatus({
    required bool dataIsEmpty,
    required Object? error,
  }) {
    if (error != null) {
      return TaxonomyLoadStatus.failure;
    }

    return dataIsEmpty ? TaxonomyLoadStatus.empty : TaxonomyLoadStatus.loaded;
  }

  Set<String> _pruneExpandedIds(
    Set<String> expandedIds,
    List<LocationTreeNode> tree,
  ) {
    final availableIds = _flattenLocationIds(tree).toSet();
    return expandedIds.where(availableIds.contains).toSet();
  }

  List<String> _flattenLocationIds(List<LocationTreeNode> nodes) {
    final ids = <String>[];

    void visit(LocationTreeNode node) {
      ids.add(node.id);
      for (final child in node.children) {
        visit(child);
      }
    }

    for (final node in nodes) {
      visit(node);
    }

    return ids;
  }
}
