// Wardrobe staged-import controller (Wave 6).
//
// Drives the source -> input -> preview -> apply/discard journey for
// paste/barcode/url staging. See import.md: staging is the mutation (a
// pending row survives 90 days server-side unless applied or rejected), so
// this controller always rejects on discard/dispose-without-apply rather
// than leaving an orphaned staged source behind.
//
// Spreadsheet import has no preview server-side (the upload commits), so
// the mapping step validates what it can first: a column mapped to `name`
// (required per row), 1–5000 data rows, and header-vs-letter mapping keys
// matching the backend's `columnHeader`.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_spreadsheet_mapping.dart';
import '../data/wardrobe_transfer_repository.dart';
import '../models/wardrobe_transfer_models.dart';
import 'wardrobe_items_controller.dart';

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
    this.selectedImages = const {},
    this.failedImageCount = 0,
    this.error,
    this.createdItemId,
    this.spreadsheetBytes,
    this.spreadsheetFilename,
    this.spreadsheetPreview,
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
      selectedImages = const {},
      failedImageCount = 0,
      error = null,
      createdItemId = null,
      spreadsheetBytes = null,
      spreadsheetFilename = null,
      spreadsheetPreview = null,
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

  /// Preview image URLs the user wants uploaded as item photos.
  final Set<String> selectedImages;

  /// Picked images that could not be copied to the new item.
  final int failedImageCount;
  final Object? error;
  final String? createdItemId;

  final List<int>? spreadsheetBytes;
  final String? spreadsheetFilename;
  final WardrobeSpreadsheetPreview? spreadsheetPreview;
  final bool spreadsheetHasHeader;

  /// column index -> field_key ('' means "skip this column").
  final Map<int, String> spreadsheetMapping;
  final WardrobeSpreadsheetResult? spreadsheetResult;

  /// Number of columns in the picked file.
  int get spreadsheetColumnCount => spreadsheetPreview?.columnCount ?? 0;

  /// Rows the backend would import with the current header choice.
  int get spreadsheetDataRows =>
      spreadsheetPreview?.dataRows(hasHeader: spreadsheetHasHeader) ?? 0;

  /// Every imported row needs a name — at least one column must map to it.
  bool get spreadsheetHasNameColumn =>
      spreadsheetMapping.values.contains('name');

  /// Whether the mapping step may upload.
  bool get spreadsheetReady =>
      spreadsheetHasNameColumn &&
      spreadsheetDataRows > 0 &&
      spreadsheetDataRows <= wardrobeSpreadsheetMaxRows;

  /// Fields the user still wants applied in the preview step.
  int get acceptedCount =>
      preview?.fields.where((f) => accepted[f.fieldKey] ?? true).length ?? 0;

  WardrobeImportState copyWith({
    WardrobeImportCapabilities? capabilities,
    WardrobeImportStage? stage,
    WardrobeImportSource? source,
    WardrobeImportPreview? preview,
    Map<String, bool>? accepted,
    Set<String>? selectedImages,
    int? failedImageCount,
    Object? error,
    bool clearError = false,
    String? createdItemId,
    List<int>? spreadsheetBytes,
    String? spreadsheetFilename,
    WardrobeSpreadsheetPreview? spreadsheetPreview,
    bool? spreadsheetHasHeader,
    Map<int, String>? spreadsheetMapping,
    WardrobeSpreadsheetResult? spreadsheetResult,
  }) {
    return WardrobeImportState(
      capabilities: capabilities ?? this.capabilities,
      stage: stage ?? this.stage,
      source: source ?? this.source,
      preview: preview ?? this.preview,
      accepted: accepted ?? this.accepted,
      selectedImages: selectedImages ?? this.selectedImages,
      failedImageCount: failedImageCount ?? this.failedImageCount,
      error: clearError ? null : (error ?? this.error),
      createdItemId: createdItemId ?? this.createdItemId,
      spreadsheetBytes: spreadsheetBytes ?? this.spreadsheetBytes,
      spreadsheetFilename: spreadsheetFilename ?? this.spreadsheetFilename,
      spreadsheetPreview: spreadsheetPreview ?? this.spreadsheetPreview,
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
      late final WardrobeImportController controller;
      // Registered before the cancel: the dispose-time reject must not run
      // on an already-cancelled token, or it never reaches the server.
      ref.onDispose(() => controller.discardIfStaged(useCancelToken: false));
      ref.onDispose(cancelToken.cancel);
      controller = WardrobeImportController(
        repository: ref.watch(wardrobeTransferRepositoryProvider),
        cancelToken: cancelToken,
        onItemsChanged: () {
          // New items exist now — refresh the wardrobe list if it is alive.
          if (ref.exists(wardrobeItemsControllerProvider)) {
            ref.read(wardrobeItemsControllerProvider.notifier).refresh();
          }
        },
      );
      return controller;
    });

class WardrobeImportController extends StateNotifier<WardrobeImportState> {
  WardrobeImportController({
    required WardrobeTransferRepository repository,
    required CancelToken cancelToken,
    this.onItemsChanged,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeImportState.initial());

  final WardrobeTransferRepository _repository;
  final CancelToken _cancelToken;

  /// Called after an apply/spreadsheet import created items.
  final void Function()? onItemsChanged;

  Future<void> loadCapabilities() async {
    if (state.error != null) state = state.copyWith(clearError: true);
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
        selectedImages: preview.images.toSet(),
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

  void toggleImage(String url) {
    final next = Set<String>.from(state.selectedImages);
    if (!next.remove(url)) next.add(url);
    state = state.copyWith(selectedImages: next);
  }

  Future<bool> apply() async {
    final preview = state.preview;
    if (preview == null || !preview.hasSource) return false;
    if (state.stage == WardrobeImportStage.applying) return false;
    // Rejecting every field is a discard, not an apply — the backend would
    // still create an empty "Imported item" draft.
    if (preview.fields.isNotEmpty && state.acceptedCount == 0) return false;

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
      final failedImages = await _attachImages(itemId, preview.images);
      if (!mounted) return false;
      state = state.copyWith(
        stage: WardrobeImportStage.done,
        createdItemId: itemId,
        failedImageCount: failedImages,
        clearError: true,
      );
      onItemsChanged?.call();
      return true;
    } on Object catch (error, stackTrace) {
      if (!mounted) return false;
      printError(error, stackTrace, '[WardrobeImportController] apply');
      state = state.copyWith(stage: WardrobeImportStage.preview, error: error);
      return false;
    }
  }

  /// Copies the picked images (in page order, first = cover) onto the new
  /// item. Returns how many failed; a failed image never fails the apply,
  /// the item already exists.
  Future<int> _attachImages(String itemId, List<String> images) async {
    final picked = images.where(state.selectedImages.contains).toList();
    var failed = 0;
    for (var i = 0; i < picked.length; i++) {
      try {
        await _repository.attachImageFromUrl(
          itemId,
          picked[i],
          isCover: i == 0,
          sortOrder: i,
          cancelToken: _cancelToken,
        );
      } on Object catch (error, stackTrace) {
        if (error is DioException && error.type == DioExceptionType.cancel) {
          rethrow;
        }
        printError(error, stackTrace, '[WardrobeImportController] image');
        failed++;
      }
    }
    return failed;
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

  /// Parses the picked file and moves to the mapping step. Returns `false`
  /// (and stays put) when the file has no readable rows.
  bool pickSpreadsheet({required List<int> bytes, required String filename}) {
    final preview = readSpreadsheetPreview(bytes);
    if (preview == null) return false;
    state = state.copyWith(
      stage: WardrobeImportStage.spreadsheetMapping,
      spreadsheetBytes: bytes,
      spreadsheetFilename: filename,
      spreadsheetPreview: preview,
      spreadsheetHasHeader: true,
      spreadsheetMapping: _autoMapping(preview),
      clearError: true,
    );
    return true;
  }

  static Map<int, String> _autoMapping(WardrobeSpreadsheetPreview preview) => {
    for (var i = 0; i < preview.firstRow.length; i++)
      i: autoMapImportColumn(preview.firstRow[i]),
  };

  void setSpreadsheetColumnMapping(int column, String fieldKey) {
    final next = Map<int, String>.from(state.spreadsheetMapping);
    next[column] = fieldKey;
    state = state.copyWith(spreadsheetMapping: next);
  }

  /// Without a header row the first row is data, so header-based guesses
  /// no longer apply; switching back re-applies them where nothing was
  /// mapped yet.
  void setSpreadsheetHasHeader(bool hasHeader) {
    final preview = state.spreadsheetPreview;
    var mapping = state.spreadsheetMapping;
    if (preview != null &&
        !state.spreadsheetMapping.values.any((v) => v.isNotEmpty)) {
      mapping = hasHeader ? _autoMapping(preview) : const {};
    }
    state = state.copyWith(
      spreadsheetHasHeader: hasHeader,
      spreadsheetMapping: mapping,
    );
  }

  Future<void> uploadSpreadsheet() async {
    final bytes = state.spreadsheetBytes;
    final filename = state.spreadsheetFilename;
    final preview = state.spreadsheetPreview;
    if (bytes == null || filename == null || preview == null) return;
    if (!state.spreadsheetReady) return;
    if (state.stage == WardrobeImportStage.spreadsheetUploading) return;

    state = state.copyWith(
      stage: WardrobeImportStage.spreadsheetUploading,
      clearError: true,
    );
    try {
      final result = await _repository.importSpreadsheet(
        bytes,
        filename,
        mapping: buildSpreadsheetWireMapping(
          mapping: state.spreadsheetMapping,
          firstRow: preview.firstRow,
          hasHeader: state.spreadsheetHasHeader,
        ),
        hasHeader: state.spreadsheetHasHeader,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        stage: WardrobeImportStage.spreadsheetResult,
        spreadsheetResult: result,
        clearError: true,
      );
      if (result.items.isNotEmpty) onItemsChanged?.call();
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
  /// silently linger for its 90-day retention window. The dispose-time call
  /// passes [useCancelToken] `false`: the provider's token is cancelled
  /// during the same teardown.
  Future<void> discardIfStaged({bool useCancelToken = true}) async {
    final sourceId = state.preview?.sourceId;
    if (sourceId == null || !(state.preview?.hasSource ?? false)) return;
    if (state.stage == WardrobeImportStage.done) return;
    try {
      await _repository.reject(
        sourceId,
        cancelToken: useCancelToken ? _cancelToken : null,
      );
    } on Object catch (error, stackTrace) {
      printError(error, stackTrace, '[WardrobeImportController] discard');
    }
  }
}
