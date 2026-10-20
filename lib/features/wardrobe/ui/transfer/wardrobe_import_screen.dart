// `/wardrobe/import` (Wave 6) — staged import journey: source -> input ->
// preview (per-field accept/reject) -> apply/discard. Only paste/barcode/url
// sources the installed host actually supports are offered (see import.md);
// spreadsheet has no capability flag (the route is always mounted) so it
// always shows, but it skips preview entirely — the backend commits a
// spreadsheet batch immediately, so that flow goes from a column mapping
// step (validated client-side: a Name column, 1–5000 rows) to a result
// summary with per-row errors. On paste/barcode/url apply, the backend
// writes every accepted field to the new draft (WR57), then the item edit
// form opens so the user can review it.

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_import_controller.dart';
import '../../data/wardrobe_spreadsheet_mapping.dart';
import 'wardrobe_field_labels.dart';
import 'wardrobe_import_sites_sheet.dart';

/// Whether [value] is an absolute http(s) URL the URL stage can fetch.
bool isValidWardrobeImportUrl(String value) {
  final uri = Uri.tryParse(value.trim());
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}

/// EAN-8 / UPC-A / EAN-13 / GTIN-14: 8 to 14 digits.
bool isValidWardrobeImportBarcode(String value) =>
    RegExp(r'^\d{8,14}$').hasMatch(value.trim());

class WardrobeImportScreen extends ConsumerStatefulWidget {
  const WardrobeImportScreen({super.key});

  @override
  ConsumerState<WardrobeImportScreen> createState() =>
      _WardrobeImportScreenState();
}

class _WardrobeImportScreenState extends ConsumerState<WardrobeImportScreen> {
  final _pasteCtrl = TextEditingController();
  final _urlCtrl = TextEditingController();
  final _barcodeCtrl = TextEditingController();

  /// Inline validation shows only after the first Stage attempt.
  bool _showInputErrors = false;
  bool _pickingFile = false;

  static const int _maxSpreadsheetBytes = 10 * 1024 * 1024; // 10 MiB

  @override
  void initState() {
    super.initState();
    // Rebuilds the Stage button's enabled state as the user types.
    for (final controller in [_pasteCtrl, _urlCtrl, _barcodeCtrl]) {
      controller.addListener(_onInputChanged);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(wardrobeImportControllerProvider.notifier).loadCapabilities();
    });
  }

  void _onInputChanged() => setState(() {});

  @override
  void dispose() {
    for (final controller in [_pasteCtrl, _urlCtrl, _barcodeCtrl]) {
      controller.removeListener(_onInputChanged);
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeImportControllerProvider);

    ref.listen(wardrobeImportControllerProvider, (previous, next) {
      if (next.stage == WardrobeImportStage.done &&
          previous?.stage != WardrobeImportStage.done) {
        final itemId = next.createdItemId;
        if (next.failedImageCount > 0) {
          showHToast(
            context,
            l10n.wardrobeImportPhotosFailed(next.failedImageCount),
            icon: Icons.error_outline_rounded,
          );
        }
        if (itemId != null) {
          context.pushReplacement(Routes.wardrobeItemEdit_(id: itemId));
        }
      }
    });

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(
            title: l10n.wardrobeImportTitle,
            module: HoomiModule.wardrobe,
          ),
          ..._buildBody(context, l10n, state),
        ],
      ),
    );
  }

  static const Widget _loading = SizedBox(height: 320, child: LoadingView());

  List<Widget> _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    if (state.capabilities == null && state.error != null) {
      return [
        HoomiInlineErrorBanner(
          message: _errorMessage(state.error, l10n),
          retryLabel: l10n.retry,
          onRetry: () => ref
              .read(wardrobeImportControllerProvider.notifier)
              .loadCapabilities(),
        ),
      ];
    }

    switch (state.stage) {
      case WardrobeImportStage.pickSource:
        return _buildSourcePicker(l10n, state);
      case WardrobeImportStage.input:
        return _buildInput(l10n, state);
      case WardrobeImportStage.staging:
      case WardrobeImportStage.done:
      case WardrobeImportStage.spreadsheetUploading:
        return [_loading];
      case WardrobeImportStage.preview:
      case WardrobeImportStage.applying:
        return _buildPreview(l10n, state);
      case WardrobeImportStage.spreadsheetMapping:
        return _buildSpreadsheetMapping(l10n, state);
      case WardrobeImportStage.spreadsheetResult:
        return _buildSpreadsheetResult(l10n, state);
    }
  }

  List<Widget> _buildSourcePicker(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    final caps = state.capabilities;
    if (caps == null || _pickingFile) return [_loading];
    final g = context.glass;
    final chevron = Icon(Icons.chevron_right_rounded, color: g.inkMuted);

    Widget source({
      required IconData icon,
      required String title,
      required String description,
      required VoidCallback onTap,
    }) {
      return HRow(
        leading: ModIcon(hue: HoomiModule.wardrobe.hue, icon: icon, size: 40),
        title: Text(title),
        subtitle: Text(description),
        trailing: chevron,
        onTap: onTap,
      );
    }

    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
        child: Text(
          l10n.wardrobeImportSourcePickerHint,
          style: hText(context, 15, color: g.inkSoft),
        ),
      ),
      GlassList(
        children: [
          if (caps.paste)
            source(
              icon: Icons.content_paste_outlined,
              title: l10n.wardrobeImportSourcePaste,
              description: l10n.wardrobeImportSourcePasteDesc,
              onTap: () => _selectSource(WardrobeImportSource.paste),
            ),
          if (caps.barcode)
            source(
              icon: Icons.qr_code_scanner_outlined,
              title: l10n.wardrobeImportSourceBarcode,
              description: l10n.wardrobeImportSourceBarcodeDesc,
              onTap: () => _selectSource(WardrobeImportSource.barcode),
            ),
          if (caps.url)
            source(
              icon: Icons.link_outlined,
              title: l10n.wardrobeImportSourceUrl,
              description: l10n.wardrobeImportSourceUrlDesc,
              onTap: () => _selectSource(WardrobeImportSource.url),
            ),
          // No capability flag — the route is always mounted (import.md).
          source(
            icon: Icons.table_chart_outlined,
            title: l10n.wardrobeImportSourceSpreadsheet,
            description: l10n.wardrobeImportSourceSpreadsheetDesc,
            onTap: _pickSpreadsheet,
          ),
        ],
      ),
    ];
  }

  void _selectSource(WardrobeImportSource source) {
    setState(() => _showInputErrors = false);
    ref.read(wardrobeImportControllerProvider.notifier).selectSource(source);
  }

  String? _inputError(AppLocalizations l10n, WardrobeImportSource? source) {
    switch (source) {
      case WardrobeImportSource.url:
        final value = _urlCtrl.text.trim();
        return value.isEmpty || isValidWardrobeImportUrl(value)
            ? null
            : l10n.wardrobeImportUrlInvalid;
      case WardrobeImportSource.barcode:
        final value = _barcodeCtrl.text.trim();
        return value.isEmpty || isValidWardrobeImportBarcode(value)
            ? null
            : l10n.wardrobeImportBarcodeInvalid;
      case WardrobeImportSource.paste:
      case WardrobeImportSource.spreadsheet:
      case null:
        return null;
    }
  }

  void _stage(WardrobeImportState state) {
    final l10n = AppLocalizations.of(context)!;
    if (_inputError(l10n, state.source) != null) {
      setState(() => _showInputErrors = true);
      return;
    }
    FocusScope.of(context).unfocus();
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    switch (state.source) {
      case WardrobeImportSource.paste:
        notifier.stagePaste(_pasteCtrl.text.trim());
      case WardrobeImportSource.url:
        notifier.stageUrl(_urlCtrl.text.trim());
      case WardrobeImportSource.barcode:
        notifier.stageBarcode(_barcodeCtrl.text.trim());
      case WardrobeImportSource.spreadsheet:
      case null:
        break;
    }
  }

  List<Widget> _buildInput(AppLocalizations l10n, WardrobeImportState state) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final error = _showInputErrors ? _inputError(l10n, state.source) : null;
    Widget field;

    switch (state.source) {
      case WardrobeImportSource.paste:
        field = TextField(
          controller: _pasteCtrl,
          minLines: 4,
          maxLines: 10,
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportPasteLabel,
            hintText: l10n.wardrobeImportPasteHint,
            alignLabelWithHint: true,
          ),
        );
      case WardrobeImportSource.url:
        field = TextField(
          controller: _urlCtrl,
          keyboardType: TextInputType.url,
          autocorrect: false,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => _stage(state),
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportUrlLabel,
            hintText: l10n.wardrobeImportUrlHint,
            errorText: error,
          ),
        );
      case WardrobeImportSource.barcode:
        field = TextField(
          controller: _barcodeCtrl,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 14,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => _stage(state),
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportBarcodeLabel,
            errorText: error,
            suffixIcon: IconButton(
              tooltip: l10n.wardrobeImportScanBarcode,
              icon: const Icon(Icons.qr_code_scanner_outlined),
              onPressed: _scanBarcode,
            ),
          ),
        );
      case WardrobeImportSource.spreadsheet:
      case null:
        // Spreadsheet never reaches this stage — picking a file jumps
        // straight to spreadsheetMapping (see _pickSpreadsheet).
        field = const SizedBox.shrink();
    }

    return [
      _changeSourceButton(l10n, notifier.backToSourcePicker),
      const SizedBox(height: 12),
      if (state.error != null) _Notice(_errorMessage(state.error, l10n)),
      GlassCard(child: field),
      const SizedBox(height: 16),
      HButton(
        full: true,
        label: l10n.wardrobeImportStageAction,
        onPressed: _inputHasValue(state.source) ? () => _stage(state) : null,
      ),
      if (state.source == WardrobeImportSource.url &&
          (state.capabilities?.siteRules ?? false)) ...[
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          icon: Icons.storefront_outlined,
          label: l10n.wardrobeImportSitesAction,
          onPressed: () => showWardrobeImportSitesSheet(context),
        ),
      ],
    ];
  }

  Widget _changeSourceButton(AppLocalizations l10n, VoidCallback onPressed) =>
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: HButton.ghost(
          icon: Icons.arrow_back_rounded,
          label: l10n.wardrobeImportChangeSource,
          onPressed: onPressed,
        ),
      );

  /// "Add rules for this shop" — offered when a URL import came back
  /// empty or sparse and the host supports custom shop rules.
  Widget? _addSiteRulesButton(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    if (state.source != WardrobeImportSource.url ||
        !(state.capabilities?.siteRules ?? false)) {
      return null;
    }
    final domain = wardrobeImportSiteDomain(
      state.preview?.urlDiagnostics?.finalUrl ?? _urlCtrl.text,
    );
    if (domain == null) return null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: HButton.glass(
        full: true,
        icon: Icons.tune_rounded,
        label: l10n.wardrobeImportSiteAddForUrl(domain),
        onPressed: () =>
            showWardrobeImportSitesSheet(context, addDomain: domain),
      ),
    );
  }

  bool _inputHasValue(WardrobeImportSource? source) {
    switch (source) {
      case WardrobeImportSource.paste:
        return _pasteCtrl.text.trim().isNotEmpty;
      case WardrobeImportSource.url:
        return _urlCtrl.text.trim().isNotEmpty;
      case WardrobeImportSource.barcode:
        return _barcodeCtrl.text.trim().isNotEmpty;
      case WardrobeImportSource.spreadsheet:
      case null:
        return false;
    }
  }

  Future<void> _pickSpreadsheet() async {
    final l10n = AppLocalizations.of(context)!;
    void fail(String message) =>
        showHToast(context, message, icon: Icons.error_outline_rounded);
    setState(() => _pickingFile = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['csv', 'tsv', 'txt'],
        withData: kIsWeb,
      );
      if (result == null || result.files.isEmpty || !mounted) return;
      final picked = result.files.single;

      if (picked.size > _maxSpreadsheetBytes) {
        fail(l10n.wardrobeImportSpreadsheetTooLarge);
        return;
      }

      final path = picked.path;
      final bytes =
          picked.bytes ??
          (path == null ? null : await File(path).readAsBytes());
      if (!mounted) return;
      final ok =
          bytes != null &&
          ref
              .read(wardrobeImportControllerProvider.notifier)
              .pickSpreadsheet(bytes: bytes, filename: picked.name);
      if (!ok) fail(l10n.wardrobeImportSpreadsheetReadError);
    } on Object {
      if (mounted) fail(l10n.wardrobeImportSpreadsheetReadError);
    } finally {
      if (mounted) setState(() => _pickingFile = false);
    }
  }

  List<Widget> _buildSpreadsheetMapping(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final preview = state.spreadsheetPreview;
    if (preview == null) return const [];
    final g = context.glass;
    final rows = state.spreadsheetDataRows;
    final tooMany = rows > wardrobeSpreadsheetMaxRows;

    return [
      _changeSourceButton(l10n, notifier.resetSpreadsheet),
      const SizedBox(height: 12),
      GlassList(
        children: [
          HRow(
            leading: ModIcon(
              hue: HoomiModule.wardrobe.hue,
              icon: Icons.description_outlined,
              size: 40,
            ),
            title: Text(
              state.spreadsheetFilename ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(l10n.wardrobeImportSpreadsheetRows(rows)),
          ),
          HRow(
            title: Text(l10n.wardrobeImportSpreadsheetHasHeader),
            onTap: () =>
                notifier.setSpreadsheetHasHeader(!state.spreadsheetHasHeader),
            trailing: HToggle(
              value: state.spreadsheetHasHeader,
              semanticLabel: l10n.wardrobeImportSpreadsheetHasHeader,
              onChanged: notifier.setSpreadsheetHasHeader,
            ),
          ),
        ],
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 12),
        child: Text(
          l10n.wardrobeImportSpreadsheetMappingHint,
          style: hText(context, 13.5, color: g.inkSoft),
        ),
      ),
      if (state.error != null) _Notice(_errorMessage(state.error, l10n)),
      if (tooMany)
        _Notice(l10n.wardrobeImportSpreadsheetTooManyRows)
      else if (rows == 0)
        _Notice(l10n.wardrobeImportSpreadsheetReadError)
      else if (!state.spreadsheetHasNameColumn)
        _Notice(l10n.wardrobeImportSpreadsheetNameRequired),
      for (var i = 0; i < preview.columnCount; i++)
        _SpreadsheetColumnTile(
          index: i,
          title: state.spreadsheetHasHeader
              ? _headerTitle(l10n, preview.firstRow[i], i)
              : l10n.wardrobeImportSpreadsheetColumnLetter(
                  spreadsheetColumnLetter(i),
                ),
          sample: _sampleFor(state, i),
          value: state.spreadsheetMapping[i] ?? '',
          onChanged: (value) => notifier.setSpreadsheetColumnMapping(i, value),
        ),
      const SizedBox(height: 4),
      HButton(
        full: true,
        icon: Icons.upload_file_outlined,
        label: l10n.wardrobeImportSpreadsheetImportAction,
        onPressed: state.spreadsheetReady ? notifier.uploadSpreadsheet : null,
      ),
    ];
  }

  String _headerTitle(AppLocalizations l10n, String raw, int index) {
    final label = spreadsheetHeaderLabel(raw);
    return label.isEmpty
        ? l10n.wardrobeImportSpreadsheetColumnLetter(
            spreadsheetColumnLetter(index),
          )
        : label;
  }

  String? _sampleFor(WardrobeImportState state, int index) {
    final preview = state.spreadsheetPreview!;
    final row = state.spreadsheetHasHeader
        ? preview.secondRow
        : preview.firstRow;
    if (index >= row.length) return null;
    final value = spreadsheetHeaderLabel(row[index]);
    return value.isEmpty ? null : value;
  }

  List<Widget> _buildSpreadsheetResult(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final result = state.spreadsheetResult;
    if (result == null) return const [];
    final g = context.glass;
    final chevron = Icon(Icons.chevron_right_rounded, color: g.inkMuted);

    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
        child: Text(
          l10n.wardrobeImportSpreadsheetResultCount(result.items.length),
          style: hText(context, 20, weight: FontWeight.w800),
        ),
      ),
      if (result.skippedRows.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
          child: Text(
            l10n.wardrobeImportSpreadsheetSkippedRows(
              result.skippedRows.length,
            ),
            style: hText(context, 15, color: g.inkSoft),
          ),
        ),
      if (result.errors.isNotEmpty) ...[
        _Notice(
          l10n.wardrobeImportSpreadsheetResultErrors(result.errors.length),
        ),
        GlassList(
          children: [
            for (final rowError in result.errors)
              HRow(
                leading: Icon(Icons.error_outline_rounded, color: g.danger.fg),
                title: Text(
                  l10n.wardrobeImportSpreadsheetRowError(
                    rowError.row,
                    _columnName(l10n, rowError.column),
                  ),
                ),
                // Free-text reason from the server (not localizable).
                subtitle: Text(rowError.reason),
              ),
          ],
        ),
        const SizedBox(height: 12),
      ],
      if (result.items.isNotEmpty)
        GlassList(
          children: [
            for (final item in result.items)
              HRow(
                leading: Icon(
                  Icons.check_circle_outline_rounded,
                  color: g.ok.fg,
                ),
                title: Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: chevron,
                onTap: () =>
                    context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
              ),
          ],
        ),
      const SizedBox(height: 16),
      HButton(
        full: true,
        label: l10n.wardrobeImportSpreadsheetDoneAction,
        onPressed: () =>
            context.canPop() ? context.pop() : context.go(Routes.wardrobeRoot_),
      ),
      const SizedBox(height: 8),
      HButton.glass(
        full: true,
        label: l10n.wardrobeImportImportMore,
        onPressed: notifier.resetSpreadsheet,
      ),
    ];
  }

  /// The server reports a field key (or header) — show its label.
  String _columnName(AppLocalizations l10n, String column) =>
      wardrobeImportFieldKeys.contains(column)
      ? wardrobeFieldKeyLabel(l10n, column)
      : column;

  Future<void> _scanBarcode() async {
    final code = await showGlassSheet<String>(
      context,
      title: AppLocalizations.of(context)!.wardrobeImportScanBarcode,
      builder: (_) => const _BarcodeScanSheet(),
    );
    if (code != null && mounted) {
      setState(() => _barcodeCtrl.text = code.replaceAll(RegExp(r'\D'), ''));
    }
  }

  List<Widget> _buildPreview(AppLocalizations l10n, WardrobeImportState state) {
    final preview = state.preview;
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final applying = state.stage == WardrobeImportStage.applying;
    final g = context.glass;

    if (preview == null) return const [];
    final addSiteRules = _addSiteRulesButton(l10n, state);

    if (!preview.hasSource) {
      return [
        ErrorView(
          message: preview.unavailable
              ? l10n.wardrobeImportSourceUnavailable
              : _urlOutcomeMessage(l10n, preview.urlDiagnostics?.outcome),
        ),
        ?addSiteRules,
        HButton.glass(
          full: true,
          label: l10n.wardrobeImportTryAgain,
          onPressed: notifier.discard,
        ),
      ];
    }

    final nothingSelected =
        preview.fields.isNotEmpty && state.acceptedCount == 0;

    return [
      if (state.error != null) _Notice(_errorMessage(state.error, l10n)),
      if (preview.urlDiagnostics?.sparse ?? false) ...[
        _Notice(l10n.wardrobeImportUrlSparseWarning, tone: HTone.warn),
        ?addSiteRules,
      ],
      if (preview.images.isNotEmpty)
        _ImagePicker(
          images: preview.images,
          selected: state.selectedImages,
          onToggle: applying ? null : notifier.toggleImage,
        ),
      if (preview.fields.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
          child: Text(
            nothingSelected
                ? l10n.wardrobeImportSelectAtLeastOne
                : l10n.wardrobeImportPreviewHint,
            style: hText(
              context,
              13.5,
              color: nothingSelected ? g.danger.fg : g.inkSoft,
            ),
          ),
        ),
      if (preview.fields.isEmpty)
        EmptyStateView(
          icon: Icons.inbox_outlined,
          title: l10n.wardrobeImportNothingStaged,
        )
      else
        GlassList(
          children: [
            for (final field in preview.fields)
              _FieldRow(
                label: wardrobeFieldKeyLabel(l10n, field.fieldKey),
                value: field.value,
                accepted: state.accepted[field.fieldKey] ?? true,
                onToggle: applying
                    ? null
                    : () => notifier.toggleField(field.fieldKey),
              ),
          ],
        ),
      const SizedBox(height: 16),
      HButton(
        full: true,
        label: l10n.wardrobeImportApplyAction,
        loading: applying,
        onPressed: applying || nothingSelected ? null : notifier.apply,
      ),
      const SizedBox(height: 8),
      HButton.glass(
        full: true,
        label: l10n.wardrobeImportDiscardAction,
        onPressed: applying ? null : notifier.discard,
      ),
    ];
  }

  String _urlOutcomeMessage(AppLocalizations l10n, String? outcome) {
    switch (outcome) {
      case 'blocked':
        return l10n.wardrobeImportUrlOutcomeBlocked;
      case 'unreachable':
        return l10n.wardrobeImportUrlOutcomeUnreachable;
      case 'not_html':
        return l10n.wardrobeImportUrlOutcomeNotHtml;
      case 'too_large':
        return l10n.wardrobeImportUrlOutcomeTooLarge;
      case 'rejected_target':
        return l10n.wardrobeImportUrlOutcomeRejectedTarget;
      default:
        return l10n.wardrobeImportNothingStaged;
    }
  }

  String _errorMessage(Object? error, AppLocalizations l10n) {
    if (error is NetworkException) return l10n.wardrobeImportNetworkError;
    if (error == 'wardrobeImportApplyFailed') {
      return l10n.wardrobeImportApplyError;
    }
    final importState = ref.read(wardrobeImportControllerProvider);
    final stage = importState.stage;
    // Barcode staging rejects an EAN that isn't 8–14 digits with 422 (WR57).
    if (error is ValidationException &&
        importState.source == WardrobeImportSource.barcode &&
        error.message.contains('ean must')) {
      return l10n.wardrobeImportBarcodeInvalid;
    }
    return switch (stage) {
      WardrobeImportStage.preview => l10n.wardrobeImportApplyError,
      WardrobeImportStage.spreadsheetMapping =>
        l10n.wardrobeImportSpreadsheetReadError,
      _ => l10n.wardrobeImportStageError,
    };
  }
}

class _SpreadsheetColumnTile extends StatelessWidget {
  const _SpreadsheetColumnTile({
    required this.index,
    required this.title,
    required this.sample,
    required this.value,
    required this.onChanged,
  });

  final int index;
  final String title;
  final String? sample;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    // The dropdown sits under the column name (not beside it) so neither is
    // squeezed on phones or at large text sizes.
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: hText(context, 15, weight: FontWeight.w800)),
            if (sample != null)
              Text(
                l10n.wardrobeImportSpreadsheetColumnSample(sample!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 13, color: g.inkMuted),
              ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              key: ValueKey('spreadsheet-column-$index'),
              initialValue: value,
              isExpanded: true,
              decoration: const InputDecoration(isDense: true),
              items: [
                DropdownMenuItem(
                  value: '',
                  child: Text(l10n.wardrobeImportSpreadsheetSkipColumn),
                ),
                for (final key in wardrobeImportFieldKeys)
                  DropdownMenuItem(
                    value: key,
                    child: Text(
                      wardrobeFieldKeyLabel(l10n, key),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (v) => onChanged(v ?? ''),
            ),
          ],
        ),
      ),
    );
  }
}

/// One preview field: label + found value with an accept/reject toggle.
class _FieldRow extends StatelessWidget {
  const _FieldRow({
    required this.label,
    required this.value,
    required this.accepted,
    required this.onToggle,
  });

  final String label;
  final String value;
  final bool accepted;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    return HRow(
      title: Text(label),
      subtitle: Text(value),
      onTap: onToggle,
      trailing: IgnorePointer(
        ignoring: onToggle == null,
        child: Opacity(
          opacity: onToggle == null ? 0.5 : 1,
          child: HToggle(
            value: accepted,
            semanticLabel: label,
            onChanged: (_) => onToggle?.call(),
          ),
        ),
      ),
    );
  }
}

/// Thumbnails of the page's product images; tap to include/exclude one.
class _ImagePicker extends StatelessWidget {
  const _ImagePicker({
    required this.images,
    required this.selected,
    required this.onToggle,
  });

  final List<String> images;
  final Set<String> selected;
  final ValueChanged<String>? onToggle;

  static const double _size = 88;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final radius = BorderRadius.circular(14);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SecTitle(title: l10n.wardrobeImportPhotosTitle),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              l10n.wardrobeImportPhotosHint,
              style: hText(context, 13.5, color: g.inkSoft),
            ),
          ),
          SizedBox(
            height: _size,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final url = images[index];
                final isSelected = selected.contains(url);
                return Semantics(
                  label: l10n.wardrobeImportPhotoLabel(index + 1),
                  checked: isSelected,
                  button: true,
                  child: Pressable(
                    onTap: onToggle == null ? null : () => onToggle!(url),
                    borderRadius: radius,
                    child: Container(
                      width: _size,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: g.field,
                        borderRadius: radius,
                        border: Border.all(
                          color: isSelected ? g.accent : g.hair,
                          width: isSelected ? 3 : 1,
                        ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Opacity(
                            opacity: isSelected ? 1 : 0.45,
                            child: Image.network(
                              url,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.image_not_supported_outlined,
                              ),
                            ),
                          ),
                          if (isSelected)
                            PositionedDirectional(
                              top: 4,
                              end: 4,
                              child: Icon(
                                Icons.check_circle_rounded,
                                color: g.accent,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// A plain, non-retryable notice — for a stage error the user can already
/// resolve by editing the input and pressing Stage/Apply again, distinct
/// from [HoomiInlineErrorBanner]'s mandatory retry action.
class _Notice extends StatelessWidget {
  const _Notice(this.message, {this.tone = HTone.danger});

  final String message;
  final HTone tone;

  @override
  Widget build(BuildContext context) => HBanner(
    tone: tone,
    icon: tone == HTone.danger
        ? Icons.error_outline_rounded
        : Icons.warning_amber_rounded,
    title: message,
    margin: const EdgeInsets.only(bottom: 12),
  );
}

/// A minimal, self-contained barcode scan sheet — pops the first detected
/// raw value. Deliberately not the items-module `ScannerScreen` (that
/// screen resolves scans against item/hoomi-match APIs and navigates on its
/// own; this one just needs a raw code for the import text field).
class _BarcodeScanSheet extends StatefulWidget {
  const _BarcodeScanSheet();

  @override
  State<_BarcodeScanSheet> createState() => _BarcodeScanSheetState();
}

class _BarcodeScanSheetState extends State<_BarcodeScanSheet> {
  late final MobileScannerController _controller;
  bool _handled = false;

  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled || capture.barcodes.isEmpty) return;
    final code = capture.barcodes.first.rawValue;
    if (code == null || code.isEmpty) return;
    _handled = true;
    Navigator.of(context).pop(code);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(context.glass.radius),
      child: SizedBox(
        height: 360,
        child: MobileScanner(controller: _controller, onDetect: _onDetect),
      ),
    );
  }
}
