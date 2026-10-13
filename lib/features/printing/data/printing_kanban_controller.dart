import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../items/data/items_repository.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

enum PrintingKanbanStatus { initial, loading, loaded, empty, failure }

class PrintingLocationColumn {
  const PrintingLocationColumn({
    required this.location,
    required this.spools,
    this.localColorHex,
    this.localIconName,
  });

  final LocationTreeNode location;
  final List<SpoolOut> spools;
  final String? localColorHex;
  final String? localIconName;

  PrintingLocationColumn copyWith({
    LocationTreeNode? location,
    List<SpoolOut>? spools,
    String? localColorHex,
    String? localIconName,
  }) {
    return PrintingLocationColumn(
      location: location ?? this.location,
      spools: spools ?? this.spools,
      localColorHex: localColorHex ?? this.localColorHex,
      localIconName: localIconName ?? this.localIconName,
    );
  }
}

class PrintingKanbanState {
  const PrintingKanbanState({
    required this.status,
    required this.columns,
    required this.viewMode,
    this.error,
  });

  const PrintingKanbanState.initial()
    : status = PrintingKanbanStatus.initial,
      columns = const <PrintingLocationColumn>[],
      viewMode = 'kanban',
      error = null;

  final PrintingKanbanStatus status;
  final List<PrintingLocationColumn> columns;
  final String viewMode;
  final Object? error;

  PrintingKanbanState copyWith({
    PrintingKanbanStatus? status,
    List<PrintingLocationColumn>? columns,
    String? viewMode,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingKanbanState(
      status: status ?? this.status,
      columns: columns ?? this.columns,
      viewMode: viewMode ?? this.viewMode,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class PrintingKanbanController extends StateNotifier<PrintingKanbanState> {
  PrintingKanbanController({
    required LocationsRepository locationsRepository,
    // Unused since moves go through the spool PUT; kept so callers and
    // tests constructing the controller stay source-compatible.
    required ItemsRepository itemsRepository,
    required PrintingRepository printingRepository,
    required SharedPreferences prefs,
  }) : _locationsRepository = locationsRepository,
       _printingRepository = printingRepository,
       _prefs = prefs,
       super(
         PrintingKanbanState(
           status: PrintingKanbanStatus.initial,
           columns: const [],
           viewMode:
               prefs.getString('printing_locations_view_mode') ?? 'kanban',
         ),
       ) {
    refresh();
  }

  final LocationsRepository _locationsRepository;
  final PrintingRepository _printingRepository;
  final SharedPreferences _prefs;
  CancelToken? _cancelToken;

  Future<void> refresh() async {
    _cancelToken?.cancel('superseded');
    _cancelToken = CancelToken();
    state = state.copyWith(
      status: state.columns.isEmpty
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
      final List<PrintingLocationColumn> flatColumns = [];
      void traverse(List<LocationTreeNode> nodes) {
        for (final node in nodes) {
          if (node.assignedModules.contains('printing')) {
            // Find spools for this location
            final locationSpools = spools
                .where((s) => s.locationId == node.id)
                .toList();

            flatColumns.add(
              PrintingLocationColumn(
                location: node,
                spools: locationSpools,
                localColorHex: _prefs.getString(
                  'printing_kanban_color_${node.id}',
                ),
                localIconName: _prefs.getString(
                  'printing_kanban_icon_${node.id}',
                ),
              ),
            );
          }
          traverse(node.children);
        }
      }

      traverse(tree);

      final savedOrder =
          _prefs.getStringList('printing_kanban_column_order') ?? [];
      if (savedOrder.isNotEmpty) {
        flatColumns.sort((a, b) {
          final indexA = savedOrder.indexOf(a.location.id);
          final indexB = savedOrder.indexOf(b.location.id);
          if (indexA == -1 && indexB == -1) return 0;
          if (indexA == -1) return 1;
          if (indexB == -1) return -1;
          return indexA.compareTo(indexB);
        });
      }

      state = PrintingKanbanState(
        status: flatColumns.isEmpty
            ? PrintingKanbanStatus.empty
            : PrintingKanbanStatus.loaded,
        columns: flatColumns,
        viewMode: state.viewMode,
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
    final newColumns = List<PrintingLocationColumn>.from(state.columns);
    final item = newColumns.removeAt(oldIndex);
    newColumns.insert(newIndex, item);
    state = state.copyWith(columns: newColumns);
    _prefs.setStringList(
      'printing_kanban_column_order',
      newColumns.map((l) => l.location.id).toList(),
    );
  }

  /// Moves spool [itemId] to [targetLocationId] optimistically. Returns
  /// false (columns reverted, [PrintingKanbanState.error] set) when the
  /// server rejects it, so the screen can show failure feedback.
  Future<bool> moveItem(
    String itemId,
    String sourceLocationId,
    String targetLocationId,
  ) async {
    if (sourceLocationId == targetLocationId) return true;

    // Optimistic update
    final oldColumns = state.columns;
    final newColumns = oldColumns.map((col) {
      if (col.location.id == sourceLocationId) {
        return col.copyWith(
          spools: col.spools.where((i) => i.id != itemId).toList(),
        );
      }
      if (col.location.id == targetLocationId) {
        final sourceCol = oldColumns.firstWhere(
          (l) => l.location.id == sourceLocationId,
        );
        final item = sourceCol.spools.firstWhere((i) => i.id == itemId);
        return col.copyWith(
          spools: [
            ...col.spools,
            item.copyWith(locationId: targetLocationId),
          ],
        );
      }
      return col;
    }).toList();

    state = state.copyWith(columns: newColumns, clearError: true);

    try {
      // Columns hold spools, not items: the items bulk-edit endpoint never
      // matched these ids, so the move reverted on the next refresh.
      // Spool PUT only touches the keys sent (plus locationId).
      await _printingRepository.updateSpool(
        itemId,
        SpoolUpdate(locationId: targetLocationId),
      );
      return true;
    } catch (e) {
      // Revert on error
      if (!mounted) return false;
      printError(e, null, '[PrintingKanbanController] moveItem failed');
      state = state.copyWith(columns: oldColumns, error: e);
      return false;
    }
  }

  Future<void> setViewMode(String mode) async {
    await _prefs.setString('printing_locations_view_mode', mode);
    state = state.copyWith(viewMode: mode);
  }

  Future<void> setLocationCustomizations(
    String locationId,
    String? colorHex,
    String? iconName,
  ) async {
    if (colorHex != null) {
      await _prefs.setString('printing_kanban_color_$locationId', colorHex);
    } else {
      await _prefs.remove('printing_kanban_color_$locationId');
    }

    if (iconName != null) {
      await _prefs.setString('printing_kanban_icon_$locationId', iconName);
    } else {
      await _prefs.remove('printing_kanban_icon_$locationId');
    }

    final newColumns = state.columns.map((col) {
      if (col.location.id == locationId) {
        return col.copyWith(localColorHex: colorHex, localIconName: iconName);
      }
      return col;
    }).toList();
    state = state.copyWith(columns: newColumns);
  }

  @override
  void dispose() {
    _cancelToken?.cancel('dispose');
    super.dispose();
  }
}

final printingKanbanControllerProvider =
    StateNotifierProvider<PrintingKanbanController, PrintingKanbanState>((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      return PrintingKanbanController(
        locationsRepository: ref.watch(locationsRepositoryProvider),
        itemsRepository: ref.watch(itemsRepositoryProvider),
        printingRepository: ref.watch(printingRepositoryProvider),
        prefs: ref.watch(sharedPreferencesProvider),
      );
    });
