import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/live_import_controller.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/data/source_error.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';

class _Source implements LiveSource {
  _Source({this.readError, this.count = 3});

  final Object? readError;
  final int count;
  Completer<void>? gate;
  Set<String>? seenModules;
  var wrote = 0;

  @override
  Future<Object> read(SourceCtx ctx) async {
    ctx.progress?.call(1, 2);
    await gate?.future;
    if (readError != null) throw readError!;
    return count;
  }

  @override
  Map<LiveKind, int> counts(Object data) => {LiveKind.recipes: data as int};

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async {
    seenModules = ctx.modules;
    wrote++;
    return ImportSummary(imported: data as int);
  }
}

LiveImportController _controller(_Source s, {void Function()? onChanged}) =>
    LiveImportController(
      source: s,
      repository: MigrationRepository(Dio()),
      sourceDio: Dio.new,
      modules: () => {'recipes'},
      onChanged: onChanged,
    );

void main() {
  test('connect reads, then runImport writes and reports', () async {
    final s = _Source();
    var changed = 0;
    final c = _controller(s, onChanged: () => changed++);
    addTearDown(c.dispose);

    await c.connect('http://x.lan', 'key');
    expect(c.state.phase, MigrationPhase.idle);
    expect(c.state.counts, {LiveKind.recipes: 3});

    await c.runImport();
    expect(c.state.phase, MigrationPhase.done);
    expect(c.state.summary?.imported, 3);
    expect(s.seenModules, {'recipes'});
    expect(changed, 1);
  });

  test('an empty server is "nothing to import"', () async {
    final c = _controller(_Source(count: 0));
    addTearDown(c.dispose);
    await c.connect('http://x.lan', 'key');
    expect(c.state.phase, MigrationPhase.failed);
    expect(c.state.error, MigrationError.nothingToImport);
  });

  test('a refused key is "unauthorized"', () async {
    final c = _controller(
      _Source(readError: const SourceException(SourceErrorKind.unauthorized)),
    );
    addTearDown(c.dispose);
    await c.connect('http://x.lan', 'bad');
    expect(c.state.phase, MigrationPhase.failed);
    expect(c.state.error, MigrationError.unauthorized);
  });

  test('cancel while reading drops the run', () async {
    final s = _Source()..gate = Completer<void>();
    final c = _controller(s);
    addTearDown(c.dispose);
    final run = c.connect('http://x.lan', 'key');
    await Future<void>.delayed(Duration.zero);
    expect(c.state.phase, MigrationPhase.connecting);
    expect(c.state.total, 2);
    c.cancel();
    expect(c.state.phase, MigrationPhase.idle);
    s.gate!.complete();
    await run;
    expect(c.state.phase, MigrationPhase.idle);
    expect(c.state.counts, isEmpty);
  });

  test('reset forgets what was read', () async {
    final s = _Source();
    final c = _controller(s);
    addTearDown(c.dispose);
    await c.connect('http://x.lan', 'key');
    c.reset();
    await c.runImport();
    expect(s.wrote, 0);
    expect(c.state.counts, isEmpty);
  });
}
