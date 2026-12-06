import 'package:freezed_annotation/freezed_annotation.dart';

part 'migration_models.freezed.dart';

/// Where an import run is.
enum MigrationPhase {
  idle,
  connecting,
  fetching,
  importing,
  attachments,
  done,
  failed,
}

/// Why a run stopped.
enum MigrationError {
  unreachable,
  unauthorized,
  notRecognised,
  fileRead,
  nothingToImport,
  server,
}

/// Services Hoomi can read live (the phone talks to the user's own server).
enum LiveSourceId { wallos, firefly, mealie, tandoor, grocy }

/// What a live source found, for the preview list.
enum LiveKind {
  subscriptions,
  accounts,
  transactions,
  recipes,
  locations,
  products,
  shoppingLists,
}

/// What Hoomi's import routes return: `{imported, skipped, errors[]}`.
@freezed
abstract class ImportSummary with _$ImportSummary {
  const ImportSummary._();

  const factory ImportSummary({
    @Default(0) int imported,
    @Default(0) int skipped,
    @Default(<String>[]) List<String> errors,
  }) = _ImportSummary;

  /// Lenient: counts may be missing or strings, errors may be non-strings.
  factory ImportSummary.fromJson(Map<String, dynamic> json) {
    int n(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;
    final errs = json['errors'];
    return ImportSummary(
      imported: n(json['imported'] ?? json['count']),
      skipped: n(json['skipped']),
      errors: [
        if (errs is List)
          for (final e in errs) '$e',
      ],
    );
  }
}

/// Result of `POST /items/import`: rows created or updated, and (newer
/// servers) the Hoomi item id for each `HB.import_ref`.
@freezed
abstract class ItemsImportResult with _$ItemsImportResult {
  const factory ItemsImportResult({
    @Default(0) int count,
    @Default(<String, String>{}) Map<String, String> refs,
  }) = _ItemsImportResult;

  factory ItemsImportResult.fromResponse(Object? data) {
    if (data is! Map) return const ItemsImportResult();
    final count = data['count'];
    final refs = data['refs'];
    return ItemsImportResult(
      count: count is num ? count.toInt() : 0,
      refs: {
        if (refs is Map)
          for (final e in refs.entries)
            if (e.value is String) '${e.key}': e.value as String,
      },
    );
  }
}

/// A photo or document that could not be copied.
@freezed
abstract class AttachmentFailure with _$AttachmentFailure {
  const factory AttachmentFailure({
    required String itemName,
    required String fileName,
    required String reason,
  }) = _AttachmentFailure;
}

@freezed
abstract class HomeboxImportState with _$HomeboxImportState {
  const factory HomeboxImportState({
    @Default(MigrationPhase.idle) MigrationPhase phase,

    /// Item details read from the server so far / in total.
    @Default(0) int fetched,
    @Default(0) int fetchTotal,

    /// Item being read or whose files are being copied.
    @Default('') String currentItem,
    @Default(0) int importedItems,
    @Default(0) int skippedItems,
    @Default(0) int filesDone,
    @Default(0) int filesTotal,

    /// The server returned no `refs` (not updated yet), so files were skipped.
    @Default(false) bool filesUnavailable,
    @Default(<AttachmentFailure>[]) List<AttachmentFailure> failures,
    MigrationError? error,
    String? errorDetail,
  }) = _HomeboxImportState;
}

/// Live import of Wallos / Firefly III / Mealie / Tandoor / Grocy: read the
/// server, show what was found, then write into Hoomi.
@freezed
abstract class LiveImportState with _$LiveImportState {
  const factory LiveImportState({
    @Default(MigrationPhase.idle) MigrationPhase phase,

    /// What the server holds, set once it was read.
    @Default(<LiveKind, int>{}) Map<LiveKind, int> counts,

    /// Progress of the current step.
    @Default(0) int done,
    @Default(0) int total,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  }) = _LiveImportState;
}

@freezed
abstract class SpoolmanImportState with _$SpoolmanImportState {
  const factory SpoolmanImportState({
    @Default(MigrationPhase.idle) MigrationPhase phase,
    @Default(0) int spoolCount,

    /// Distinct Spoolman locations, how Hoomi will place them.
    @Default(<String>[]) List<String> locationNames,
    @Default(<String, int>{}) Map<String, int> locationSpools,

    /// Spoolman location → Hoomi location id.
    @Default(<String, String>{}) Map<String, String> locationMap,
    @Default(false) bool locationsLoaded,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  }) = _SpoolmanImportState;
}
