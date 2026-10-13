import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_filaments_controller.dart';
import 'printing_manufacturers_controller.dart';
import 'printing_repository.dart';
import 'printing_spools_controller.dart';

enum PrintingBackupExportStatus { idle, exporting, success, failure }

enum PrintingBackupImportStatus { idle, importing, success, failure }

class PrintingBackupState {
  const PrintingBackupState({
    required this.exportStatus,
    required this.importStatus,
    this.lastExport,
    this.lastImport,
    this.exportError,
    this.importError,
  });

  const PrintingBackupState.initial()
    : exportStatus = PrintingBackupExportStatus.idle,
      importStatus = PrintingBackupImportStatus.idle,
      lastExport = null,
      lastImport = null,
      exportError = null,
      importError = null;

  final PrintingBackupExportStatus exportStatus;
  final PrintingBackupImportStatus importStatus;
  final BackupExportResponse? lastExport;
  final BackupImportResult? lastImport;
  final Object? exportError;
  final Object? importError;

  bool get isExporting => exportStatus == PrintingBackupExportStatus.exporting;
  bool get isImporting => importStatus == PrintingBackupImportStatus.importing;

  PrintingBackupState copyWith({
    PrintingBackupExportStatus? exportStatus,
    PrintingBackupImportStatus? importStatus,
    BackupExportResponse? lastExport,
    BackupImportResult? lastImport,
    Object? exportError,
    Object? importError,
    bool clearExportError = false,
    bool clearImportError = false,
  }) {
    return PrintingBackupState(
      exportStatus: exportStatus ?? this.exportStatus,
      importStatus: importStatus ?? this.importStatus,
      lastExport: lastExport ?? this.lastExport,
      lastImport: lastImport ?? this.lastImport,
      exportError: clearExportError ? null : (exportError ?? this.exportError),
      importError: clearImportError ? null : (importError ?? this.importError),
    );
  }
}

const int kPrintingBackupMaxBytes = 25 * 1024 * 1024;

class BackupExportPreview {
  const BackupExportPreview({
    this.filaments = 0,
    this.spools = 0,
    this.printJobs = 0,
    this.manufacturers = 0,
    this.extraFieldDefs = 0,
    this.hasSettings = false,
  });

  final int filaments;
  final int spools;
  final int printJobs;
  final int manufacturers;
  final int extraFieldDefs;
  final bool hasSettings;

  int get total =>
      filaments + spools + printJobs + manufacturers + extraFieldDefs;
}

final printingBackupControllerProvider =
    StateNotifierProvider<PrintingBackupController, PrintingBackupState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingBackupController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
        // An import merges rows server-side; refresh the open lists.
        onImported: () {
          if (ref.exists(printingSpoolsControllerProvider)) {
            ref.read(printingSpoolsControllerProvider.notifier).load();
          }
          if (ref.exists(printingFilamentsControllerProvider)) {
            ref.read(printingFilamentsControllerProvider.notifier).load();
          }
          if (ref.exists(printingManufacturersControllerProvider)) {
            ref.read(printingManufacturersControllerProvider.notifier).load();
          }
        },
      );
    });

class PrintingBackupController extends StateNotifier<PrintingBackupState> {
  PrintingBackupController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
    void Function()? onImported,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onImported = onImported,
       super(const PrintingBackupState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;
  final void Function()? _onImported;

  Future<BackupExportResponse?> exportBackup() async {
    state = state.copyWith(
      exportStatus: PrintingBackupExportStatus.exporting,
      clearExportError: true,
    );
    try {
      final response = await _repository.exportBackup(
        cancelToken: _cancelToken,
      );
      if (!mounted) return null;
      state = state.copyWith(
        exportStatus: PrintingBackupExportStatus.success,
        lastExport: response,
      );
      return response;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(error, null, '[PrintingBackupController] export failed');
      state = state.copyWith(
        exportStatus: PrintingBackupExportStatus.failure,
        exportError: error,
      );
      return null;
    } catch (error) {
      if (!mounted) return null;
      printError(error, null, '[PrintingBackupController] export failed');
      state = state.copyWith(
        exportStatus: PrintingBackupExportStatus.failure,
        exportError: error,
      );
      return null;
    }
  }

  Future<BackupImportResult?> importBackup(File file) async {
    if (!await file.exists()) {
      state = state.copyWith(
        importStatus: PrintingBackupImportStatus.failure,
        importError: StateError('File does not exist'),
      );
      return null;
    }
    final size = await file.length();
    if (size > kPrintingBackupMaxBytes) {
      state = state.copyWith(
        importStatus: PrintingBackupImportStatus.failure,
        importError: StateError('Backup file exceeds 25 MiB cap'),
      );
      return null;
    }

    state = state.copyWith(
      importStatus: PrintingBackupImportStatus.importing,
      clearImportError: true,
    );
    try {
      final bytes = await file.readAsBytes();
      final result = await _repository.importBackup(
        bytes,
        cancelToken: _cancelToken,
      );
      if (!mounted) return null;
      state = state.copyWith(
        importStatus: PrintingBackupImportStatus.success,
        lastImport: result,
      );
      _onImported?.call();
      return result;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(error, null, '[PrintingBackupController] import failed');
      state = state.copyWith(
        importStatus: PrintingBackupImportStatus.failure,
        importError: error,
      );
      return null;
    } catch (error) {
      if (!mounted) return null;
      printError(error, null, '[PrintingBackupController] import failed');
      state = state.copyWith(
        importStatus: PrintingBackupImportStatus.failure,
        importError: error,
      );
      return null;
    }
  }

  /// Build a typed preview of an export payload for the pre-import
  /// confirmation screen. Reads top-level array lengths (decoded JSON).
  /// Returns a zeroed preview if the bytes are empty or not valid JSON.
  static BackupExportPreview previewFromBytes(Uint8List bytes) {
    if (bytes.isEmpty) return const BackupExportPreview();
    try {
      final dynamic decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is! Map) return const BackupExportPreview();
      int len(String key) {
        final v = decoded[key];
        return v is List ? v.length : 0;
      }

      bool hasSettings() {
        final v = decoded['settings'];
        return v is Map && v.isNotEmpty;
      }

      return BackupExportPreview(
        filaments: len('filaments'),
        spools: len('spools'),
        printJobs: len('printJobs'),
        manufacturers: len('manufacturers'),
        extraFieldDefs: len('extraFieldDefs'),
        hasSettings: hasSettings(),
      );
    } catch (_) {
      return const BackupExportPreview();
    }
  }
}
