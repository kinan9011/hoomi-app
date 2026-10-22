import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/migration_models.dart';
import 'migration_repository.dart';
import 'migration_errors.dart';
import 'source_error.dart';
import 'spoolman_client.dart';
import 'spoolman_import.dart';

class SpoolmanImportController extends StateNotifier<SpoolmanImportState> {
  SpoolmanImportController({
    required MigrationRepository repository,
    required Dio Function() sourceDio,
    void Function()? onSpoolsChanged,
  }) : _repo = repository,
       _sourceDio = sourceDio,
       _onSpoolsChanged = onSpoolsChanged,
       super(const SpoolmanImportState());

  final MigrationRepository _repo;
  final Dio Function() _sourceDio;
  final void Function()? _onSpoolsChanged;
  final CancelToken _cancel = CancelToken();
  int _run = 0;

  List<Map<String, dynamic>> _spools = const [];

  bool get busy =>
      state.phase == MigrationPhase.connecting ||
      state.phase == MigrationPhase.importing;

  @override
  void dispose() {
    _run++;
    if (!_cancel.isCancelled) _cancel.cancel('dispose');
    super.dispose();
  }

  /// Back to the source step, forgetting what was read.
  void reset() {
    if (!mounted || busy) return;
    _run++;
    _spools = const [];
    state = const SpoolmanImportState();
  }

  /// `GET {url}/api/v1/export/spools?fmt=json` from the user's server.
  Future<void> loadFromServer(String baseUrl) async {
    if (busy) return;
    final run = ++_run;
    state = const SpoolmanImportState(phase: MigrationPhase.connecting);
    try {
      final spools = await SpoolmanClient(
        dio: _sourceDio(),
        baseUrl: baseUrl,
      ).exportSpools();
      if (!_alive(run)) return;
      await _prepare(run, spools);
    } catch (e) {
      _fail(run, e);
    }
  }

  /// A saved export file's content.
  Future<void> loadFromFile(List<int> bytes) async {
    if (busy) return;
    final run = ++_run;
    state = const SpoolmanImportState(phase: MigrationPhase.connecting);
    try {
      final spools = parseSpoolmanExport(
        utf8.decode(bytes, allowMalformed: true),
      );
      await _prepare(run, spools);
    } on FormatException {
      _fail(run, const SourceException(SourceErrorKind.notRecognised));
    } catch (e) {
      _fail(run, e);
    }
  }

  Future<void> _prepare(int run, List<Map<String, dynamic>> spools) async {
    if (spools.isEmpty) {
      state = const SpoolmanImportState(
        phase: MigrationPhase.failed,
        error: MigrationError.nothingToImport,
      );
      return;
    }
    _spools = spools;
    final uses = collectSpoolmanLocations(spools);
    var map = const <String, String>{};
    var loaded = true;
    if (uses.isNotEmpty) {
      try {
        final existing = await _repo.locations();
        if (!_alive(run)) return;
        map = matchLocationsByName([for (final u in uses) u.name], existing);
      } catch (e) {
        // Locations are optional: import without placing spools.
        printLog('[SpoolmanImport] locations unavailable: $e');
        loaded = false;
      }
    }
    if (!_alive(run)) return;
    state = SpoolmanImportState(
      phase: MigrationPhase.idle,
      spoolCount: spools.length,
      locationNames: [for (final u in uses) u.name],
      locationSpools: {for (final u in uses) u.name: u.spoolCount},
      locationMap: map,
      locationsLoaded: loaded,
    );
  }

  /// Creates Hoomi locations for every Spoolman location still unmatched.
  /// Returns how many could not be created.
  Future<int> createMissingLocations() async {
    if (busy) return 0;
    final run = _run;
    var failed = 0;
    final map = {...state.locationMap};
    for (final name in state.locationNames) {
      if (map.containsKey(name)) continue;
      try {
        map[name] = await _repo.createPrintingLocation(name);
      } catch (e) {
        printLog('[SpoolmanImport] create location "$name" failed: $e');
        failed++;
      }
      if (!_alive(run)) return failed;
    }
    state = state.copyWith(locationMap: map);
    return failed;
  }

  /// Drops one location mapping (the spools of that location go unplaced).
  void unmapLocation(String name) {
    if (busy) return;
    state = state.copyWith(locationMap: {...state.locationMap}..remove(name));
  }

  /// `POST /printing/import/spoolman`.
  Future<void> runImport() async {
    if (busy || _spools.isEmpty) return;
    final run = ++_run;
    state = state.copyWith(
      phase: MigrationPhase.importing,
      error: null,
      errorDetail: null,
    );
    try {
      final summary = await _repo.importSpoolman(
        _spools,
        state.locationMap,
        cancelToken: _cancel,
      );
      if (!_alive(run)) return;
      _onSpoolsChanged?.call();
      state = state.copyWith(phase: MigrationPhase.done, summary: summary);
    } catch (e) {
      _fail(run, e, keepPrepared: true);
    }
  }

  bool _alive(int run) => mounted && run == _run;

  void _fail(int run, Object e, {bool keepPrepared = false}) {
    if (!_alive(run)) return;
    if (e is DioException && e.type == DioExceptionType.cancel) return;
    printLog('[SpoolmanImport] failed: $e');
    final c = classifyMigrationError(e);
    final next = keepPrepared ? state : const SpoolmanImportState();
    state = next.copyWith(
      phase: keepPrepared ? MigrationPhase.idle : MigrationPhase.failed,
      error: c.kind,
      errorDetail: c.detail,
    );
  }
}
