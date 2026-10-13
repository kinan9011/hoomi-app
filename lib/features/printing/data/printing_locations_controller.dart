import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../settings/controllers/active_group_notifier.dart';

enum PrintingLocationsStatus { initial, loading, loaded, empty, failure }

class PrintingLocationsState {
  const PrintingLocationsState({
    required this.status,
    required this.locations,
    this.error,
  });

  const PrintingLocationsState.initial()
    : status = PrintingLocationsStatus.initial,
      locations = const <LocationSummary>[],
      error = null;

  final PrintingLocationsStatus status;
  final List<LocationSummary> locations;
  final Object? error;

  PrintingLocationsState copyWith({
    PrintingLocationsStatus? status,
    List<LocationSummary>? locations,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingLocationsState(
      status: status ?? this.status,
      locations: locations ?? this.locations,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Cached locations for the printing feature's spool form + detail chip.
/// Eager-loads on first read; refresh() is explicit. Mirrors the
/// PrintingLabelPresetsController shape so the UI layer reads it the
/// same way as the other list providers.
class PrintingLocationsController
    extends StateNotifier<PrintingLocationsState> {
  PrintingLocationsController(this._repository)
    : super(const PrintingLocationsState.initial()) {
    refresh();
  }

  final LocationsRepository _repository;
  CancelToken? _cancelToken;

  Future<void> refresh() async {
    _cancelToken?.cancel('superseded');
    _cancelToken = CancelToken();
    state = state.copyWith(
      status: state.locations.isEmpty
          ? PrintingLocationsStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final items = await _repository.fetchLocations(cancelToken: _cancelToken);
      if (!mounted) return;
      state = PrintingLocationsState(
        status: items.isEmpty
            ? PrintingLocationsStatus.empty
            : PrintingLocationsStatus.loaded,
        locations: items,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[PrintingLocationsController] refresh failed');
      state = state.copyWith(status: PrintingLocationsStatus.failure, error: e);
    } catch (e) {
      if (!mounted) return;
      printError(e, null, '[PrintingLocationsController] refresh failed');
      state = state.copyWith(status: PrintingLocationsStatus.failure, error: e);
    }
  }

  /// Lookup by id (used by the spool detail chip). Returns null when the
  /// id is not in the cache; caller falls back to the raw UUID.
  LocationSummary? findById(String id) {
    for (final loc in state.locations) {
      if (loc.id == id) return loc;
    }
    return null;
  }

  @override
  void dispose() {
    _cancelToken?.cancel('dispose');
    super.dispose();
  }
}

final printingLocationsControllerProvider =
    StateNotifierProvider<PrintingLocationsController, PrintingLocationsState>((
      ref,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final repo = ref.watch(locationsRepositoryProvider);
      return PrintingLocationsController(repo);
    });
