// Wardrobe staged-import controller (Wave 6).
//
// Drives the source -> input -> preview -> apply/discard journey for
// paste/barcode/url staging. See import.md: staging is the mutation (a
// pending row survives 90 days server-side unless applied or rejected), so
// this controller always rejects on discard/dispose-without-apply rather
// than leaving an orphaned staged source behind.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_spreadsheet_mapping.dart';
import '../data/wardrobe_transfer_repository.dart';
import '../models/wardrobe_transfer_models.dart';

enum WardrobeImportSource { paste, barcode, url, spreadsheet }

enum WardrobeImportStage {
  pickSource,
  input,
  staging,
  preview,
  applying,
  done,
  spreadsheetMapping,
  spreadsheetUploading,
  spreadsheetResult,
}

class WardrobeImportState {
  const WardrobeImportState({
    required this.capabilities,
    required this.stage,
    this.source,
    this.preview,
    required this.accepted,
    this.error,
    this.createdItemId,
    this.prefill = const {},
    this.spreadsheetBytes,
    this.spreadsheetFilename,
    this.spreadsheetColumns = const [],
    this.spreadsheetHasHeader = true,
    this.spreadsheetMapping = const {},
    this.spreadsheetResult,
  });

  const WardrobeImportState.initial()
    : capabilities = null,
      stage = WardrobeImportStage.pickSource,
      source = null,
      preview = null,
      accepted = const {},
      error = null,
      createdItemId = null,
      prefill = const {},
      spreadsheetBytes = null,
      spreadsheetFilename = null,
      spreadsheetColumns = const [],
      spreadsheetHasHeader = true,
      spreadsheetMapping = const {},
      spreadsheetResult = null;

  final WardrobeImportCapabilities? capabilities;
  final WardrobeImportStage stage;
  final WardrobeImportSource? source;
  final WardrobeImportPreview? preview;

  /// field_key -> whether the user still wants it applied. Defaults to
  /// true for every staged field.
  final Map<String, bool> accepted;
  final Object? error;
  final String? createdItemId;
  final Map<String, String> prefill;

  final List<int>? spreadsheetBytes;
  final String? spreadsheetFilename;
  final List<String> spreadsheetColumns;
  final bool spreadsheetHasHeader;

  /// column -> field_key ('' means "skip this column").
  final Map<String, String> spreadsheetMapping;
  final WardrobeSpreadsheetResult? spreadsheetResult;

  WardrobeImportState copyWith({
    WardrobeImportCapabilities? capabilities,
    WardrobeImportStage? stage,
    WardrobeImportSource? source,
    WardrobeImportPreview? preview,
    Map<String, bool>? accepted,
    Object? error,
    bool clearError = false,
    String? createdItemId,
    Map<String, String>? prefill,
    List<int>? spreadsheetBytes,
    String? spreadsheetFilename,
    List<String>? spreadsheetColumns,
    bool? spreadsheetHasHeader,
    Map<String, String>? spreadsheetMapping,
    WardrobeSpreadsheetResult? spreadsheetResult,
  }) {
    return WardrobeImportState(
      capabilities: capabilities ?? this.capabilities,
      stage: stage ?? this.stage,
      source: source ?? this.source,
      preview: preview ?? this.preview,
      accepted: accepted ?? this.accepted,
      error: clearError ? null : (error ?? this.error),
      createdItemId: createdItemId ?? this.createdItemId,
      prefill: prefill ?? this.prefill,
      spreadsheetBytes: spreadsheetBytes ?? this.spreadsheetBytes,
      spreadsheetFilename: spreadsheetFilename ?? this.spreadsheetFilename,
      spreadsheetColumns: spreadsheetColumns ?? this.spreadsheetColumns,
      spreadsheetHasHeader: spreadsheetHasHeader ?? this.spreadsheetHasHeader,
      spreadsheetMapping: spreadsheetMapping ?? this.spreadsheetMapping,
      spreadsheetResult: spreadsheetResult ?? this.spreadsheetResult,
    );
  }
}

final wardrobeImportControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeImportController,
      WardrobeImportState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeImportController(
        repository: ref.watch(wardrobeTransferRepositoryProvider),
        cancelToken: cancelToken,
      );
      ref.onDispose(controller.discardIfStaged);
      return controller;
    });

class WardrobeImportController extends StateNotifier<WardrobeImportState> {
  WardrobeImportController({
    required WardrobeTransferRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeImportState.initial());

  final WardrobeTransferRepository _repository;
  final CancelToken _cancelToken;

  Future<void> loadCapabilities() async {
    try {
      final caps = await _repository.capabilities(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(capabilities: caps, clearError: true);
    } on Object catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeImportController] capabilities');
      state = state.copyWith(error: error);
    }
  }

  void selectSource(WardrobeImportSource source) {
    state = state.copyWith(
      source: source,
      stage: WardrobeImportStage.input,
      clearError: true,
    );
  }

  void backToSourcePicker() {
    state = state.copyWith(
      stage: WardrobeImportStage.pickSource,
      clearError: true,
    );
  }

  Future<void> stagePaste(String text) =>
      _stage(() => _repository.stagePaste(text, cancelToken: _cancelToken));

  Future<void> stageBarcode(String ean) =>
      _stage(() => _repository.stageBarcode(ean, cancelToken: _cancelToken));

  Future<void> stageUrl(String url) =>
      _stage(() => _repository.stageUrl(url, cancelToken: _cancelToken));

  Future<void> _stage(Future<WardrobeImportPreview> Function() request) async {
    state = state.copyWith(
      stage: WardrobeImportStage.staging,
      clearError: true,
    );
    try {
      final preview = await request();
      if (!mounted) return;
      final accepted = {
        for (final field in preview.fields) field.fieldKey: true,
      };
      state = state.copyWith(
        preview: preview,
        accepted: accepted,
        stage: WardrobeImportStage.preview,
        clearError: true,
      );
    } on Object catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeImportController] stage');
      state = state.copyWith(stage: WardrobeImportStage.input, error: error);
    }
  }

  void toggleField(String fieldKey) {
    final next = Map<String, bool>.from(state.accepted);
    next[fieldKey] = !(next[fieldKey] ?? true);
    state = state.copyWith(accepted: next);
  }

  Future<bool> apply() async {
    final preview = state.preview;
    if (preview == null || !preview.hasSource) return false;

    state = state.copyWith(
      stage: WardrobeImportStage.applying,
      clearError: true,
    );
    try {
      final decisions = [
        for (final field in preview.fields)
          WardrobeImportDecision(
            fieldKey: field.fieldKey,
            status: (state.accepted[field.fieldKey] ?? true)
                ? 'accepted'
                : 'rejected',
          ),
      ];
      final itemId = await _repository.apply(
        preview.sourceId,
        decisions,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      if (itemId.isEmpty) {
        state = state.copyWith(
          stage: WardrobeImportStage.preview,
          error: 'wardrobeImportApplyFailed',
        );
        return false;
      }
      final prefill = {
        for (final field in preview.fields)
          if ((state.accepted[field.fieldKey] ?? true) &&
              field.value.trim().isNotEmpty)
            field.fieldKey: field.value,
      };
      state = state.copyWith(
        stage: WardrobeImportStage.done,
        createdItemId: itemId,
        prefill: prefill,
        clearError: true,
      );
      return true;
    } on Object catch (error, stackTrace) {
      if (!mounted) return false;
      printError(error, stackTrace, '[WardrobeImportController] apply');
      state = state.copyWith(stage: WardrobeImportStage.preview, error: error);
      return false;
    }
  }

  /// Hard-deletes the staged source (if any) and resets to source-picker.
  /// Keeps the already-loaded capabilities — no need to refetch them.
  Future<void> discard() async {
    await discardIfStaged();
    if (!mounted) return;
    state = WardrobeImportState.initial().copyWith(
      capabilities: state.capabilities,
    );
  }

  // ─── Spreadsheet ────────────────────────────────────────────────────────
  // No preview step here — the backend commits a spreadsheet batch
  // immediately (see import.md) — so this goes source -> mapping -> upload
  // -> result, never through the paste/barcode/url preview stage.

  void pickSpreadsheet({
    required List<int> bytes,
    required String filename,
    required List<String> columns,
    required bool hasHeader,
  }) {
    state = state.copyWith(
      stage: WardrobeImportStage.spreadsheetMapping,
      spreadsheetBytes: bytes,
      spreadsheetFilename: filename,
      spreadsheetColumns: columns,
      spreadsheetHasHeader: hasHeader,
      spreadsheetMapping: {
        for (final column in columns) column: autoMapImportColumn(column),
      },
      clearError: true,
    );
  }

  void setSpreadsheetColumnMapping(String column, String fieldKey) {
    final next = Map<String, String>.from(state.spreadsheetMapping);
    next[column] = fieldKey;
    state = state.copyWith(spreadsheetMapping: next);
  }

  void setSpreadsheetHasHeader(bool hasHeader) {
    state = state.copyWith(spreadsheetHasHeader: hasHeader);
  }

  Future<void> uploadSpreadsheet() async {
    final bytes = state.spreadsheetBytes;
    final filename = state.spreadsheetFilename;
    if (bytes == null || filename == null) return;

    state = state.copyWith(
      stage: WardrobeImportStage.spreadsheetUploading,
      clearError: true,
    );
    try {
      final mapping = {
        for (final entry in state.spreadsheetMapping.entries)
          if (entry.value.isNotEmpty) entry.key: entry.value,
      };
      final result = await _repository.importSpreadsheet(
        bytes,
        filename,
        mapping: mapping,
        hasHeader: state.spreadsheetHasHeader,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        stage: WardrobeImportStage.spreadsheetResult,
        spreadsheetResult: result,
        clearError: true,
      );
    } on Object catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeImportController] spreadsheet');
      state = state.copyWith(
        stage: WardrobeImportStage.spreadsheetMapping,
        error: error,
      );
    }
  }

  /// Back to the source picker after viewing a spreadsheet result — a
  /// spreadsheet batch is already committed server-side, so there is
  /// nothing to reject here (unlike paste/barcode/url discard).
  void resetSpreadsheet() {
    state = WardrobeImportState.initial().copyWith(
      capabilities: state.capabilities,
    );
  }

  /// Called on dispose too — a staged-but-never-applied source should not
  /// silently linger for its 90-day retention window.
  Future<void> discardIfStaged() async {
    final sourceId = state.preview?.sourceId;
    if (sourceId == null || !(state.preview?.hasSource ?? false)) return;
    if (state.stage == WardrobeImportStage.done) return;
    try {
      await _repository.reject(sourceId, cancelToken: _cancelToken);
    } on Object catch (error, stackTrace) {
      printError(error, stackTrace, '[WardrobeImportController] discard');
    }
  }
}
