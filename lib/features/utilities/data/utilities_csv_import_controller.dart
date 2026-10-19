import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_reading_history_controller.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum CsvImportStatus { idle, parsing, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class CsvImportState {
  const CsvImportState({
    required this.status,
    required this.imported,
    required this.failed,
    required this.total,
    this.error,
  });

  const CsvImportState.initial()
    : status = CsvImportStatus.idle,
      imported = 0,
      failed = const <ImportRowError>[],
      total = 0,
      error = null;

  final CsvImportStatus status;
  final int imported;
  final List<ImportRowError> failed;
  final int total;
  final Object? error;

  CsvImportState copyWith({
    CsvImportStatus? status,
    int? imported,
    List<ImportRowError>? failed,
    int? total,
    Object? error,
    bool clearError = false,
  }) {
    return CsvImportState(
      status: status ?? this.status,
      imported: imported ?? this.imported,
      failed: failed ?? this.failed,
      total: total ?? this.total,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Errors ───────────────────────────────────────────────────────────────────

class CsvImportHeaderException implements Exception {
  const CsvImportHeaderException(this.message);
  final String message;
  @override
  String toString() => 'CsvImportHeaderException: $message';
}

class CsvImportRowException implements Exception {
  const CsvImportRowException(this.rowIndex, this.message);
  final int rowIndex;
  final String message;
  @override
  String toString() => 'CsvImportRowException(row=$rowIndex): $message';
}

// ─── Parsing helpers ──────────────────────────────────────────────────────────

const List<String> _requiredCsvHeader = ['readingAt', 'value', 'readingType'];

/// Trims a header cell and maps the server export's snake_case names
/// (`reading_at`, `device_id`) to the camelCase keys the importer reads, so an
/// exported file imports back unchanged.
String normalizeCsvHeader(String h) =>
    h.trim().replaceAllMapped(RegExp(r'_([a-z])'), (m) => m[1]!.toUpperCase());

({List<String> header, List<List<String>> rows, List<String> warnings})
_parseRawCsv(String text) {
  final warnings = <String>[];
  final lines = const LineSplitter()
      .convert(text)
      .where((l) => l.isNotEmpty)
      .toList();
  if (lines.isEmpty) {
    return (
      header: const <String>[],
      rows: const <List<String>>[],
      warnings: warnings,
    );
  }
  final rawHeader = _splitCsvLine(lines.first);
  final header = rawHeader.map(normalizeCsvHeader).toList(growable: false);
  final rows = <List<String>>[];
  for (var i = 1; i < lines.length; i++) {
    rows.add(_splitCsvLine(lines[i]));
  }
  return (header: header, rows: rows, warnings: warnings);
}

List<String> _splitCsvLine(String line) {
  final out = <String>[];
  final buf = StringBuffer();
  var inQuotes = false;
  for (var i = 0; i < line.length; i++) {
    final c = line[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < line.length && line[i + 1] == '"') {
          buf.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        buf.write(c);
      }
    } else {
      if (c == ',') {
        out.add(buf.toString());
        buf.clear();
      } else if (c == '"' && buf.isEmpty) {
        inQuotes = true;
      } else {
        buf.write(c);
      }
    }
  }
  out.add(buf.toString());
  return out;
}

ReadingType _readingTypeFromString(String s) {
  switch (s.trim()) {
    case 'cumulative':
      return ReadingType.cumulative;
    case 'delta':
      return ReadingType.delta;
    default:
      throw const FormatException('invalid readingType');
  }
}

ReadingSource _readingSourceFromString(String s) {
  switch (s.trim()) {
    case 'manual':
      return ReadingSource.manual;
    case 'api':
      return ReadingSource.api;
    case 'homeassistant':
      return ReadingSource.homeassistant;
    case 'import':
      return ReadingSource.import;
    default:
      return ReadingSource.manual;
  }
}

({List<ImportReadingRow> rows, List<ImportRowError> failed})
_parseValidatedRows(List<String> header, List<List<String>> body) {
  final ixReadingAt = header.indexOf('readingAt');
  final ixValue = header.indexOf('value');
  final ixReadingType = header.indexOf('readingType');
  final ixSource = header.indexOf('source');
  final ixDeviceId = header.indexOf('deviceId');
  final ixNote = header.indexOf('note');

  final rows = <ImportReadingRow>[];
  final failed = <ImportRowError>[];
  for (var i = 0; i < body.length; i++) {
    final line = body[i];
    final rowNum = i + 2;
    try {
      if (ixReadingAt < 0 || ixValue < 0 || ixReadingType < 0) {
        throw const FormatException('required column missing');
      }
      final readingAt = DateTime.parse(line[ixReadingAt].trim());
      final value = double.parse(line[ixValue].trim());
      final readingType = _readingTypeFromString(line[ixReadingType]);
      final source = ixSource >= 0 && line.length > ixSource
          ? _readingSourceFromString(line[ixSource])
          : ReadingSource.import;
      final deviceId = ixDeviceId >= 0 && line.length > ixDeviceId
          ? line[ixDeviceId].trim().isEmpty
                ? null
                : line[ixDeviceId].trim()
          : null;
      final note = ixNote >= 0 && line.length > ixNote ? line[ixNote] : '';
      rows.add(
        ImportReadingRow(
          readingAt: readingAt,
          value: value,
          readingType: readingType,
          source: source,
          deviceId: deviceId,
          note: note,
        ),
      );
    } catch (e) {
      failed.add(ImportRowError(row: rowNum, error: e.toString()));
    }
  }
  return (rows: rows, failed: failed);
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final csvImportControllerProvider =
    StateNotifierProvider.autoDispose<
      UtilitiesCsvImportController,
      CsvImportState
    >(
      (ref) => UtilitiesCsvImportController(
        ref: ref,
        repository: ref.read(utilitiesRepositoryProvider),
      ),
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class UtilitiesCsvImportController extends StateNotifier<CsvImportState> {
  UtilitiesCsvImportController({
    required Ref ref,
    required UtilitiesRepository repository,
  }) : _ref = ref,
       _repository = repository,
       super(const CsvImportState.initial());

  final Ref _ref;
  final UtilitiesRepository _repository;

  static const int _rowChunk = 1000;

  /// Parse pasted CSV, validate header (`readingAt,value,readingType` required),
  /// POST via `importReadings`. Returns the resulting `CsvImportState` aggregate:
  /// `{imported, failed[], total}`.
  Future<CsvImportState> importFromText(String meterId, String csvText) async {
    state = state.copyWith(
      status: CsvImportStatus.parsing,
      imported: 0,
      failed: const [],
      total: 0,
      clearError: true,
    );

    final parsed = _parseRawCsv(csvText);
    final header = parsed.header;
    final missing = _requiredCsvHeader
        .where((k) => !header.contains(k))
        .toList(growable: false);
    if (missing.isNotEmpty) {
      state = state.copyWith(
        status: CsvImportStatus.failure,
        error: CsvImportHeaderException(
          'Missing required column(s): ${missing.join(', ')}',
        ),
      );
      return state;
    }

    final validated = _parseValidatedRows(header, parsed.rows);
    final total = validated.rows.length + validated.failed.length;
    if (validated.rows.isEmpty) {
      state = state.copyWith(
        status: total == 0 ? CsvImportStatus.failure : CsvImportStatus.success,
        imported: 0,
        failed: validated.failed,
        total: total,
      );
      return state;
    }

    state = state.copyWith(
      status: CsvImportStatus.submitting,
      total: total,
      failed: validated.failed,
    );

    var imported = 0;
    final failed = <ImportRowError>[...validated.failed];
    try {
      for (var i = 0; i < validated.rows.length; i += _rowChunk) {
        final chunk = validated.rows.sublist(
          i,
          i + _rowChunk > validated.rows.length
              ? validated.rows.length
              : i + _rowChunk,
        );
        final result = await _repository.importReadings(meterId, chunk);
        imported += result.imported;
        failed.addAll(result.failed);
      }
      if (mounted) {
        state = state.copyWith(
          status: CsvImportStatus.success,
          imported: imported,
          failed: failed,
          total: total,
        );
        _ref.invalidate(readingHistoryControllerProvider(meterId));
      }
      return state;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[UtilitiesCsvImportController] import failed');
      state = state.copyWith(
        status: CsvImportStatus.failure,
        error: error,
        imported: imported,
        failed: failed,
        total: total,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[UtilitiesCsvImportController] import failed');
      state = state.copyWith(
        status: CsvImportStatus.failure,
        error: error,
        imported: imported,
        failed: failed,
        total: total,
      );
      rethrow;
    }
  }

  void clearFeedback() {
    state = const CsvImportState.initial();
  }
}
