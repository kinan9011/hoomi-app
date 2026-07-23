import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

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
    required PrintingRepository printingRepository,
    required SharedPreferences prefs,
  }) : _locationsRepository = locationsRepository,
       _itemsRepository = itemsRepository,
       _printingRepository = printingRepository,
       _prefs = prefs,
       super(const PrintingKanbanState.initial()) {
    refresh();
  }

  final LocationsRepository _locationsRepository;
  final ItemsRepository _itemsRepository;
  final PrintingRepository _printingRepository;
  final SharedPreferences _prefs;
  CancelToken? _cancelToken;

  Future<void> refresh() async {
    _cancelToken?.cancel('superseded');
    _cancelToken = CancelToken();
    state = state.copyWith(
      status: state.locations.isEmpty
          ? PrintingKanbanStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final treeFuture = _locationsRepository.fetchLocationTree(
        cancelToken: _cancelToken,
        itemTypes: ['filament', 'bottle', 'spool'],
      );
      final spoolsFuture = _printingRepository.fetchSpools(
        cancelToken: _cancelToken,
        archived: false,
      );

      final results = await Future.wait([treeFuture, spoolsFuture]);
      final tree = results[0] as List<LocationTreeNode>;
      final spools = results[1] as List<SpoolOut>;

      if (!mounted) return;

      // Flatten the tree to just the locations we care about
      final List<LocationTreeNode> flatLocations = [];
      void traverse(List<LocationTreeNode> nodes) {
        for (final node in nodes) {
          if (node.assignedModules.contains('printing')) {
            // Find spools for this location
            final locationSpools = spools
                .where((s) => s.locationId == node.id)
                .toList();
            final items = locationSpools
                .map(
                  (s) => ItemTreeNode(
                    id: s.id,
                    name: s.filament?.name ?? 'Unknown Material',
                  ),
                )
                .toList();

            flatLocations.add(node.copyWith(items: items));
          }
          traverse(node.children);
        }
      }

      traverse(tree);

      final savedOrder =
          _prefs.getStringList('printing_kanban_column_order') ?? [];
      if (savedOrder.isNotEmpty) {
        flatLocations.sort((a, b) {
          final indexA = savedOrder.indexOf(a.id);
          final indexB = savedOrder.indexOf(b.id);
          if (indexA == -1 && indexB == -1) return 0;
          if (indexA == -1) return 1;
          if (indexB == -1) return -1;
          return indexA.compareTo(indexB);
        });
      }

      state = PrintingKanbanState(
        status: flatLocations.isEmpty
            ? PrintingKanbanStatus.empty
            : PrintingKanbanStatus.loaded,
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

  void reorderColumns(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final newLocations = List<LocationTreeNode>.from(state.locations);
    final item = newLocations.removeAt(oldIndex);
    newLocations.insert(newIndex, item);
    state = state.copyWith(locations: newLocations);
    _prefs.setStringList(
      'printing_kanban_column_order',
      newLocations.map((l) => l.id).toList(),
    );
  }

  Future<void> moveItem(
    String itemId,
    String sourceLocationId,
    String targetLocationId,
  ) async {
    if (sourceLocationId == targetLocationId) return;

    // Optimistic update
    final oldLocations = state.locations;
    final newLocations = oldLocations.map((loc) {
      if (loc.id == sourceLocationId) {
        return loc.copyWith(
          items: loc.items.where((i) => i.id != itemId).toList(),
        );
      }
      if (loc.id == targetLocationId) {
        // We need the item to add it. We can find it from the source location in the old state.
        final sourceLoc = oldLocations.firstWhere(
          (l) => l.id == sourceLocationId,
        );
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
        printingRepository: ref.watch(printingRepositoryProvider),
        prefs: ref.watch(sharedPreferencesProvider),
      );
    });
