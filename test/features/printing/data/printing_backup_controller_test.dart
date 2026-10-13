import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_backup_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  BackupExportResponse exportResult = const BackupExportResponse(
    version: 1,
    filaments: [],
    spools: [],
    printJobs: [],
    manufacturers: [],
    extraFieldDefs: [],
  );
  BackupImportResult? importResult;
  DioException? exportError;
  DioException? importError;
  int exportCalls = 0;
  int importCalls = 0;

  @override
  Future<BackupExportResponse> exportBackup({CancelToken? cancelToken}) async {
    exportCalls += 1;
    if (exportError != null) throw exportError!;
    return exportResult;
  }

  @override
  Future<BackupImportResult> importBackup(
    List<int> bytes, {
    CancelToken? cancelToken,
  }) async {
    importCalls += 1;
    if (importError != null) throw importError!;
    return importResult ?? BackupImportResult(imported: 5, skipped: 0);
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingBackupController _controller(_FakeRepo repo) {
  return PrintingBackupController(repository: repo, cancelToken: CancelToken());
}

void main() {
  group('previewFromBytes', () {
    test('counts arrays and detects settings map', () {
      final json = '''
{
  "filaments": [{}, {}, {}],
  "spools": [{}],
  "printJobs": [{}, {}],
  "manufacturers": [],
  "extraFieldDefs": [{}],
  "settings": {"lowStockThreshold": 0.10}
}
''';
      final preview = PrintingBackupController.previewFromBytes(
        Uint8List.fromList(json.codeUnits),
      );
      expect(preview.filaments, 3);
      expect(preview.spools, 1);
      expect(preview.printJobs, 2);
      expect(preview.manufacturers, 0);
      expect(preview.extraFieldDefs, 1);
      expect(preview.hasSettings, true);
      expect(preview.total, 7);
    });

    test('returns zero preview for empty bytes', () {
      final preview = PrintingBackupController.previewFromBytes(Uint8List(0));
      expect(preview.total, 0);
      expect(preview.hasSettings, false);
    });

    test('returns zero preview for invalid JSON', () {
      final preview = PrintingBackupController.previewFromBytes(
        Uint8List.fromList('not json'.codeUnits),
      );
      expect(preview.total, 0);
    });
  });

  group('exportBackup / importBackup', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('printing-backup-test-');
    });

    tearDown(() async {
      if (tempDir.existsSync()) await tempDir.delete(recursive: true);
    });

    test('exportBackup sets state to success and stores response', () async {
      final repo = _FakeRepo()
        ..exportResult = const BackupExportResponse(
          version: 1,
          filaments: [{}],
          spools: [],
          printJobs: [],
          manufacturers: [],
          extraFieldDefs: [],
        );
      final controller = _controller(repo);
      final result = await controller.exportBackup();

      expect(repo.exportCalls, 1);
      expect(result?.version, 1);
      expect(controller.state.exportStatus, PrintingBackupExportStatus.success);
      expect(controller.state.lastExport, isNotNull);
    });

    test('exportBackup sets failure on DioException', () async {
      final repo = _FakeRepo()
        ..exportError = DioException(
          requestOptions: RequestOptions(path: '/backup/export'),
          type: DioExceptionType.badResponse,
        );
      final controller = _controller(repo);
      final result = await controller.exportBackup();

      expect(result, isNull);
      expect(controller.state.exportStatus, PrintingBackupExportStatus.failure);
    });

    test('importBackup submits payload and stores result', () async {
      final repo = _FakeRepo()
        ..importResult = BackupImportResult(imported: 12, skipped: 1);
      final file = File('${tempDir.path}/backup.json')..writeAsStringSync('{}');
      final controller = _controller(repo);
      final result = await controller.importBackup(file);

      expect(repo.importCalls, 1);
      expect(result?.imported, 12);
      expect(controller.state.importStatus, PrintingBackupImportStatus.success);
    });

    test('importBackup asks the open lists to refresh', () async {
      final repo = _FakeRepo()..importResult = BackupImportResult(imported: 3);
      final file = File('${tempDir.path}/b.json')..writeAsStringSync('{}');
      var refreshed = 0;
      final controller = PrintingBackupController(
        repository: repo,
        cancelToken: CancelToken(),
        onImported: () => refreshed++,
      );
      await controller.importBackup(file);

      expect(refreshed, 1);
    });

    test('importBackup rejects files exceeding 25 MiB', () async {
      final repo = _FakeRepo();
      // Use a fake file whose `length()` returns over the cap.
      final hugeBytes = List<int>.filled(kPrintingBackupMaxBytes + 1, 1);
      final fakeFile = _FakeFile(hugeBytes);
      final controller = _controller(repo);
      final result = await controller.importBackup(fakeFile);

      expect(result, isNull);
      expect(controller.state.importStatus, PrintingBackupImportStatus.failure);
      expect(controller.state.importError, isA<StateError>());
    });
  });
}

class _FakeFile implements File {
  _FakeFile(this._bytes);
  final List<int> _bytes;

  @override
  Future<bool> exists() async => true;

  @override
  Future<int> length() async => _bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => Uint8List.fromList(_bytes);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
