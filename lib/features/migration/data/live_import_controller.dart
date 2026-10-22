import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/migration_models.dart';
import 'live_source.dart';
import 'migration_errors.dart';
import 'migration_repository.dart';

/// Read a service on the user's server, show what was found, then import it.
/// One run at a time; a stale run (reset, cancel, dispose) never writes state.
class LiveImportController extends StateNotifier<LiveImportState> {
  LiveImportController({
    required LiveSource source,
    required MigrationRepository repository,
    required Dio Function() sourceDio,
    required Set<String> Function() modules,
    void Function()? onChanged,
  }) : _source = source,
       _repo = repository,
       _sourceDio = sourceDio,
       _modules = modules,
       _onChanged = onChanged,
       super(const LiveImportState());

  final LiveSource _source;
  final MigrationRepository _repo;
  final Dio Function() _sourceDio;
  final Set<String> Function() _modules;
  final void Function()? _onChanged;

  CancelToken _cancel = CancelToken();
  int _run = 0;
  Object? _data;
  String _base = '';
  String _key = '';

  bool get busy =>
      state.phase == MigrationPhase.connecting ||
      state.phase == MigrationPhase.importing;

  @override
  void dispose() {
    _run++;
    if (!_cancel.isCancelled) _cancel.cancel('dispose');
    super.dispose();
  }

  /// Back to the connect step, forgetting what was read.
  void reset() {
    if (!mounted || busy) return;
    _run++;
    _data = null;
    state = const LiveImportState();
  }

  /// Stops the current read or import. A finished read stays available.
  void cancel() {
    if (!mounted || !busy) return;
    _run++;
    _cancel.cancel('user');
    final data = _data;
    state = data == null
        ? const LiveImportState()
        : LiveImportState(counts: _source.counts(data));
  }

  /// Reads the server at [baseUrl] (already normalised) with [key].
  Future<void> connect(String baseUrl, String key) async {
    if (busy) return;
    final run = ++_run;
    _cancel = CancelToken();
    _base = baseUrl;
    _key = key;
    _data = null;
    state = const LiveImportState(phase: MigrationPhase.connecting);
    try {
      final data = await _source.read(_ctx(run));
      if (!_alive(run)) return;
      final counts = _source.counts(data);
      if (counts.values.every((n) => n == 0)) {
        state = const LiveImportState(
          phase: MigrationPhase.failed,
          error: MigrationError.nothingToImport,
        );
        return;
      }
      _data = data;
      state = LiveImportState(counts: counts);
    } catch (e) {
      _fail(run, e);
    }
  }

  /// Writes what [connect] read into Hoomi.
  Future<void> runImport() async {
    final data = _data;
    if (busy || data == null) return;
    final run = ++_run;
    _cancel = CancelToken();
    state = state.copyWith(
      phase: MigrationPhase.importing,
      done: 0,
      total: 0,
      error: null,
      errorDetail: null,
    );
    try {
      final summary = await _source.write(data, _repo, _ctx(run));
      if (!_alive(run)) return;
      _onChanged?.call();
      state = state.copyWith(phase: MigrationPhase.done, summary: summary);
    } catch (e) {
      _fail(run, e, keepRead: true);
    }
  }

  SourceCtx _ctx(int run) => SourceCtx(
    dio: _sourceDio(),
    base: _base,
    key: _key,
    cancel: _cancel,
    modules: _modules(),
    progress: (done, total) {
      if (_alive(run)) state = state.copyWith(done: done, total: total);
    },
  );

  bool _alive(int run) => mounted && run == _run;

  void _fail(int run, Object e, {bool keepRead = false}) {
    if (!_alive(run)) return;
    if (e is DioException && e.type == DioExceptionType.cancel) return;
    printLog('[LiveImport] failed: $e');
    final c = classifyMigrationError(e);
    final next = keepRead ? state : const LiveImportState();
    state = next.copyWith(
      phase: keepRead ? MigrationPhase.idle : MigrationPhase.failed,
      error: c.kind,
      errorDetail: c.detail,
    );
  }
}
