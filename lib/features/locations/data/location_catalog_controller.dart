import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

class LocationCatalogState {
  const LocationCatalogState({
    required this.catalog,
    required this.isLoading,
    required this.loaded,
    this.error,
  });

  factory LocationCatalogState.initial() => const LocationCatalogState(
    catalog: LocationCatalog(),
    isLoading: false,
    loaded: false,
  );

  final LocationCatalog catalog;
  final bool isLoading;
  final bool loaded;
  final Object? error;

  LocationCatalogState copyWith({
    LocationCatalog? catalog,
    bool? isLoading,
    bool? loaded,
    Object? error,
    bool clearError = false,
  }) {
    return LocationCatalogState(
      catalog: catalog ?? this.catalog,
      isLoading: isLoading ?? this.isLoading,
      loaded: loaded ?? this.loaded,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// The catalog is server-global (module registry), so one load per app run
// is enough; CatalogChips triggers it via loadIfNeeded(). Known keys are
// labelled client-side (catalogTypeLabel), so read-only badges do not need
// the fetch.
final locationCatalogProvider =
    StateNotifierProvider<LocationCatalogController, LocationCatalogState>(
      (ref) => LocationCatalogController(
        repository: ref.read(locationsRepositoryProvider),
      ),
    );

class LocationCatalogController extends StateNotifier<LocationCatalogState> {
  LocationCatalogController({required LocationsRepository repository})
    : _repository = repository,
      super(LocationCatalogState.initial());

  final LocationsRepository _repository;

  /// Loads once; a failed load is retried on the next call (e.g. the next
  /// time a catalog editor opens) instead of sticking with the empty catalog.
  Future<void> loadIfNeeded() async {
    if ((state.loaded && state.error == null) || state.isLoading) return;
    await load();
  }

  Future<void> load() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final catalog = await _repository.fetchCatalog();
      if (!mounted) return;
      state = state.copyWith(catalog: catalog, isLoading: false, loaded: true);
    } catch (error) {
      // ponytail: catalog is non-critical for UX — degrade to empty
      // instead of surfacing an error toast. Chips hide when empty.
      printLog('[LocationCatalogController] load failed: $error');
      if (!mounted) return;
      state = state.copyWith(
        catalog: LocationCatalog.empty(),
        isLoading: false,
        loaded: true,
        error: error,
      );
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(loaded: false);
    await load();
  }
}
