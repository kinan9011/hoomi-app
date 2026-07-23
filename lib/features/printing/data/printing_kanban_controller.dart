import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/logging/logs.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';

enum PrintingKanbanStatus { initial, loading, loaded, empty, failure }

class PrintingKanbanState {
  const PrintingKanbanState({
    required this.status,
    required this.locations,
    this.error,
  });

  const PrintingKanbanState.initial()
    : status = PrintingKanbanStatus.initial,
      locations = const <LocationTreeNode>[],
      error = null;

  final PrintingKanbanStatus status;
  final List<LocationTreeNode> locations;
  final Object? error;

  PrintingKanbanState copyWith({
    PrintingKanbanStatus? status,
    List<LocationTreeNode>? locations,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingKanbanState(
      status: status ?? this.status,
      locations: locations ?? this.locations,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class PrintingKanbanController extends StateNotifier<PrintingKanbanState> {
  PrintingKanbanController({
    required LocationsRepository locationsRepository,
    required ItemsRepository itemsRepository,
  })  : _locationsRepository = locationsRepository,
        _itemsRepository = itemsRepository,
        super(const PrintingKanbanState.initial()) {
    refresh();
  }

  final LocationsRepository _locationsRepository;
  final ItemsRepository _itemsRepository;
  CancelToken? _cancelToken;

  Future<void> refresh() async {
    _cancelToken?.cancel('superseded');
    _cancelToken = CancelToken();
    state = state.copyWith(
      status: state.locations.isEmpty ? PrintingKanbanStatus.loading : state.status,
      clearError: true,
    );
    try {
      final tree = await _locationsRepository.fetchLocationTree(
        cancelToken: _cancelToken,
        assignedModules: ['3d-printing'],
      );
      if (!mounted) return;
      
      // Flatten the tree to just the locations we care about
      final List<LocationTreeNode> flatLocations = [];
      void traverse(List<LocationTreeNode> nodes) {
        for (final node in nodes) {
          if (node.assignedModules.contains('3d-printing')) {
            flatLocations.add(node);
          }
          traverse(node.children);
        }
      }
      traverse(tree);

      state = PrintingKanbanState(
        status: flatLocations.isEmpty ? PrintingKanbanStatus.empty : PrintingKanbanStatus.loaded,
        locations: flatLocations,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[PrintingKanbanController] refresh failed');
      state = state.copyWith(status: PrintingKanbanStatus.failure, error: e);
    } catch (e) {
      if (!mounted) return;
      printError(e, null, '[PrintingKanbanController] refresh failed');
      state = state.copyWith(status: PrintingKanbanStatus.failure, error: e);
    }
  }

  Future<void> moveItem(String itemId, String sourceLocationId, String targetLocationId) async {
    if (sourceLocationId == targetLocationId) return;
    
    // Optimistic update
    final oldLocations = state.locations;
    final newLocations = oldLocations.map((loc) {
      if (loc.id == sourceLocationId) {
        return loc.copyWith(items: loc.items.where((i) => i.id != itemId).toList());
      }
      if (loc.id == targetLocationId) {
        // We need the item to add it. We can find it from the source location in the old state.
        final sourceLoc = oldLocations.firstWhere((l) => l.id == sourceLocationId);
        final item = sourceLoc.items.firstWhere((i) => i.id == itemId);
        return loc.copyWith(items: [...loc.items, item]);
      }
      return loc;
    }).toList();
    
    state = state.copyWith(locations: newLocations);

    try {
      await _itemsRepository.bulkEdit(
        BulkEditRequest(
          itemIds: [itemId],
          action: BulkEditAction.setLocation,
          value: targetLocationId,
        ),
      );
    } catch (e) {
      // Revert on error
      if (!mounted) return;
      printError(e, null, '[PrintingKanbanController] moveItem failed');
      state = state.copyWith(locations: oldLocations);
    }
  }

  @override
  void dispose() {
    _cancelToken?.cancel('dispose');
    super.dispose();
  }
}

final printingKanbanControllerProvider =
    StateNotifierProvider<PrintingKanbanController, PrintingKanbanState>((ref) {
  return PrintingKanbanController(
    locationsRepository: ref.watch(locationsRepositoryProvider),
    itemsRepository: ref.watch(itemsRepositoryProvider),
  );
});
