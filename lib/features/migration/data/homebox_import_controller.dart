import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/migration_models.dart';
import 'homebox_client.dart';
import 'homebox_csv.dart';
import 'migration_repository.dart';
import 'migration_errors.dart';
import 'source_error.dart';

/// Credentials for the live Homebox import: an API key / token, or a login.
class HomeboxLogin {
  const HomeboxLogin.token(String this.token)
    : username = null,
      password = null;
  const HomeboxLogin.password(String this.username, String this.password)
    : token = null;

  final String? token;
  final String? username;
  final String? password;
}

class HomeboxImportController extends StateNotifier<HomeboxImportState> {
  HomeboxImportController({
    required MigrationRepository repository,
    required Dio Function() sourceDio,
    void Function()? onItemsChanged,
  }) : _repo = repository,
       _sourceDio = sourceDio,
       _onItemsChanged = onItemsChanged,
       super(const HomeboxImportState());

  final MigrationRepository _repo;
  final Dio Function() _sourceDio;
  final void Function()? _onItemsChanged;
  final CancelToken _cancel = CancelToken();
  int _run = 0;

  bool get running =>
      state.phase != MigrationPhase.idle &&
      state.phase != MigrationPhase.done &&
      state.phase != MigrationPhase.failed;

  /// Stops after the request in flight; what was imported stays.
  void cancel() {
    _run++;
    if (!_cancel.isCancelled) _cancel.cancel('user');
    if (mounted && running) state = state.copyWith(phase: MigrationPhase.idle);
  }

  void reset() {
    if (mounted && !running) state = const HomeboxImportState();
  }

  @override
  void dispose() {
    _run++;
    if (!_cancel.isCancelled) _cancel.cancel('dispose');
    super.dispose();
  }

  /// Homebox CSV export picked from a file.
  Future<void> importFile(Uint8List bytes) async {
    if (running) return;
    final run = ++_run;
    if (bytes.isEmpty) {
      state = const HomeboxImportState(
        phase: MigrationPhase.failed,
        error: MigrationError.fileRead,
      );
      return;
    }
    state = const HomeboxImportState(phase: MigrationPhase.importing);
    try {
      final result = await _repo.importItemsCsv(
        bytes,
        filename: 'homebox.csv',
        cancelToken: _cancel,
      );
      if (!_alive(run)) return;
      _onItemsChanged?.call();
      state = state.copyWith(
        phase: MigrationPhase.done,
        importedItems: result.count,
      );
    } catch (e) {
      _fail(run, e);
    }
  }

  /// Reads a live Homebox server, imports it, then copies its files.
  Future<void> importLive(String baseUrl, HomeboxLogin login) async {
    if (running) return;
    final run = ++_run;
    state = const HomeboxImportState(phase: MigrationPhase.connecting);
    try {
      final client = HomeboxClient(dio: _sourceDio(), baseUrl: baseUrl);
      if (login.token != null) {
        client.useToken(login.token!);
      } else {
        await client.login(login.username!, login.password!);
      }
      if (!_alive(run)) return;

      state = state.copyWith(phase: MigrationPhase.fetching);
      final snapshot = await client.fetchSnapshot(
        onProgress: (done, total) {
          if (_alive(run)) {
            state = state.copyWith(fetched: done, fetchTotal: total);
          }
        },
        onItem: (name) {
          if (_alive(run)) state = state.copyWith(currentItem: name);
        },
      );
      if (!_alive(run)) return;

      final built = buildHomeboxCsv(
        snapshot.items,
        snapshot.locations,
        tagNames: snapshot.tagNames,
      );
      if (built.rowCount == 0) {
        state = state.copyWith(
          phase: MigrationPhase.failed,
          error: MigrationError.nothingToImport,
        );
        return;
      }

      state = state.copyWith(phase: MigrationPhase.importing, currentItem: '');
      final result = await _repo.importItemsCsv(
        Uint8List.fromList(utf8.encode(built.csv)),
        filename: 'homebox.csv',
        cancelToken: _cancel,
      );
      if (!_alive(run)) return;
      _onItemsChanged?.call();
      state = state.copyWith(
        importedItems: result.count,
        skippedItems: built.skipped.length,
      );

      await _copyFiles(run, client, snapshot, result.refs);
      if (!_alive(run)) return;
      state = state.copyWith(phase: MigrationPhase.done, currentItem: '');
    } catch (e) {
      _fail(run, e);
    }
  }

  Future<void> _copyFiles(
    int run,
    HomeboxClient client,
    HomeboxSnapshot snapshot,
    Map<String, String> refs,
  ) async {
    final jobs = <({Map<String, dynamic> item, List<HomeboxAttachment> files})>[
      for (final item in snapshot.items)
        if (homeboxAttachmentsOf(item).isNotEmpty)
          (item: item, files: homeboxAttachmentsOf(item)),
    ];
    final total = jobs.fold<int>(0, (n, j) => n + j.files.length);
    if (total == 0) return;
    if (refs.isEmpty) {
      // Older Hoomi server: it imports the items but can't say which is which.
      state = state.copyWith(filesUnavailable: true, filesTotal: total);
      return;
    }

    state = state.copyWith(
      phase: MigrationPhase.attachments,
      filesTotal: total,
    );
    final maxBytes = await _repo.maxUploadBytes();
    for (final job in jobs) {
      if (!_alive(run)) return;
      final id = '${job.item['id']}';
      final name = '${job.item['name'] ?? id}';
      final hoomiId = refs[homeboxImportRef(id)];
      state = state.copyWith(currentItem: name);
      if (hoomiId == null) {
        _fileDone(
          run,
          failures: [
            for (final f in job.files)
              AttachmentFailure(
                itemName: name,
                fileName: _fileName(f),
                reason: 'not imported',
              ),
          ],
          count: job.files.length,
        );
        continue;
      }
      final have = await _repo.attachmentTitles(hoomiId);
      for (final f in job.files) {
        if (!_alive(run)) return;
        final fileName = _fileName(f);
        if (have.contains(fileName)) {
          _fileDone(run, count: 1);
          continue;
        }
        try {
          final bytes = await client.downloadAttachment(snapshot.api, id, f.id);
          if (bytes.isEmpty) throw const FormatException('empty file');
          if (bytes.length > maxBytes) throw const _TooLarge();
          await _repo.uploadAttachment(
            hoomiId,
            bytes: bytes,
            name: fileName,
            type: f.type,
            primary: f.primary,
            cancelToken: _cancel,
          );
          have.add(fileName);
          _fileDone(run, count: 1);
        } catch (e) {
          if (e is DioException && e.type == DioExceptionType.cancel) return;
          printLog('[HomeboxImport] file "$fileName" of "$name" failed: $e');
          _fileDone(
            run,
            failures: [
              AttachmentFailure(
                itemName: name,
                fileName: fileName,
                reason: e is _TooLarge ? 'too large' : _reason(e),
              ),
            ],
            count: 1,
          );
        }
      }
    }
  }

  void _fileDone(
    int run, {
    List<AttachmentFailure> failures = const [],
    required int count,
  }) {
    if (!_alive(run)) return;
    state = state.copyWith(
      filesDone: state.filesDone + count,
      failures: [...state.failures, ...failures],
    );
  }

  bool _alive(int run) => mounted && run == _run;

  void _fail(int run, Object e) {
    if (!_alive(run)) return;
    if (e is DioException && e.type == DioExceptionType.cancel) return;
    printLog('[HomeboxImport] failed: $e');
    final c = classifyMigrationError(e);
    state = state.copyWith(
      phase: MigrationPhase.failed,
      error: c.kind,
      errorDetail: c.detail,
    );
  }

  static String _fileName(HomeboxAttachment f) {
    final title = f.title.trim();
    final fromPath = f.path.split(RegExp(r'[\\/]')).last;
    final ext = RegExp(r'\.[A-Za-z0-9]{1,5}$').firstMatch(fromPath)?.group(0);
    if (title.isEmpty) return fromPath.isEmpty ? f.id : fromPath;
    if (ext != null && !title.toLowerCase().endsWith(ext.toLowerCase())) {
      return '$title$ext';
    }
    return title;
  }

  static String _reason(Object e) => e is AppException
      ? userErrorMessage(e, 'upload failed')
      : e is SourceException
      ? 'download failed'
      : 'failed';
}

class _TooLarge implements Exception {
  const _TooLarge();
}
