import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../tags/data/tags_repository.dart';
import '../../tags/models/tag_models.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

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
    this.parentOfId = const <String, String>{},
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
      parentOfId = const <String, String>{};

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
  final Map<String, String> parentOfId;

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
    Map<String, String>? parentOfId,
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
      mutationNote: clearMutationNote
          ? null
          : (mutationNote ?? this.mutationNote),
      lastStaleIds: lastStaleIds ?? this.lastStaleIds,
      parentOfId: parentOfId ?? this.parentOfId,
    );
  }
}

final taxonomyControllerProvider =
    StateNotifierProvider<TaxonomyController, TaxonomyState>((ref) {
      // Rebuild for the new collection after a switch (shell keeps this
      // alive); `select` compares by value so startup re-sets are no-ops.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = TaxonomyController(
        locationsRepository: ref.read(locationsRepositoryProvider),
        tagsRepository: ref.read(tagsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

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
  }) : _locationsRepository = locationsRepository,
       _tagsRepository = tagsRepository,
       _cancelToken = cancelToken,
       super(const TaxonomyState.initial());

  final LocationsRepository _locationsRepository;
  final TagsRepository _tagsRepository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    if (!mounted) return;
    state = state.copyWith(
      locationsStatus: TaxonomyLoadStatus.loading,
      tagsStatus: TaxonomyLoadStatus.loading,
      clearLocationsError: true,
      clearTagsError: true,
    );

    await _reloadData();
  }

  Future<void> refresh() async {
    if (!mounted) return;
    state = state.copyWith(
      isRefreshing: true,
      clearLocationsError: true,
      clearTagsError: true,
    );

    try {
      await _reloadData();
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  void toggleExpanded(String id) {
    final next = {...state.expandedLocationIds};
    if (!next.add(id)) {
      next.remove(id);
    }

    state = state.copyWith(expandedLocationIds: next);
  }

  Future<bool> createLocation(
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

  Future<bool> updateLocation(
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

  Future<bool> deleteLocation(
    String id, {
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) {
    return _runMutation(
      action: () => _locationsRepository.deleteLocation(id, items: items),
      activeLocationFilterIds: activeLocationFilterIds,
      activeTagFilterIds: activeTagFilterIds,
    );
  }

  Future<bool> createTag(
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

  Future<bool> updateTag(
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

  Future<bool> deleteTag(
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

  Future<void> _reloadData() async {
    final previousExpanded = state.expandedLocationIds;
    List<LocationTreeNode>? nextLocationTree;
    List<InventoryTag>? nextTags;
    Object? locationsError;
    Object? tagsError;

    try {
      nextLocationTree = await _locationsRepository.fetchLocationTree(
        cancelToken: _cancelToken,
      );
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

    // The provider is rebuilt on group switch and on every location/tag
    // WebSocket event (which our own mutations trigger), so this controller
    // may be gone by the time the requests return.
    if (!mounted) return;

    final resolvedLocationTree = nextLocationTree ?? state.locationTree;
    final resolvedTags = nextTags ?? state.tags;
    final prunedExpanded = _pruneExpandedIds(
      previousExpanded,
      resolvedLocationTree,
    );
    final parentIndex = nextLocationTree != null
        ? _buildParentIndex(nextLocationTree)
        : state.parentOfId;

    state = state.copyWith(
      locationTree: resolvedLocationTree,
      tags: resolvedTags,
      parentOfId: parentIndex,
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

  /// Runs [action] and reloads. Returns whether the mutation itself
  /// succeeded — callers should use this rather than reading
  /// `mutationStatus` afterwards, because a WebSocket echo of the mutation
  /// can rebuild the provider (fresh, idle state) before the await returns.
  Future<bool> _runMutation({
    required Future<void> Function() action,
    required Iterable<String> activeLocationFilterIds,
    required Iterable<String> activeTagFilterIds,
  }) async {
    if (mounted) {
      state = state.copyWith(
        mutationStatus: TaxonomyMutationStatus.submitting,
        clearMutationError: true,
        clearMutationNote: true,
      );
    }

    try {
      await action();
    } catch (error) {
      printError(error, null, '[TaxonomyController] _runMutation failed');
      if (mounted) {
        state = state.copyWith(
          mutationStatus: TaxonomyMutationStatus.failure,
          mutationError: error,
        );
      }
      return false;
    }

    try {
      await _reloadData();
      if (!mounted) return true;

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
      // The mutation landed; only the follow-up reload failed.
      printError(error, null, '[TaxonomyController] reload after mutation');
      if (mounted) {
        state = state.copyWith(
          mutationStatus: TaxonomyMutationStatus.success,
          mutationNote: const TaxonomyMutationNote(
            type: TaxonomyMutationNoteType.refreshFailure,
          ),
        );
      }
    }
    return true;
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

  Map<String, String> _buildParentIndex(List<LocationTreeNode> roots) {
    final index = <String, String>{};

    void visit(LocationTreeNode node, String? parentId) {
      if (parentId != null) {
        index[node.id] = parentId;
      }
      for (final child in node.children) {
        visit(child, node.id);
      }
    }

    for (final root in roots) {
      visit(root, null);
    }

    return index;
  }
}
