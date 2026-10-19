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
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n.wardrobeImportPhotosFailed(next.failedImageCount),
              ),
            ),
          );
        }
        if (itemId != null) {
          context.pushReplacement(Routes.wardrobeItemEdit_(id: itemId));
        }
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeImportTitle)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Centered, at most 720 px wide on tablets/desktop.
            final side = constraints.maxWidth > 752
                ? (constraints.maxWidth - 720) / 2
                : HoomiSpacing.md;
            return Padding(
              padding: EdgeInsets.fromLTRB(
                side,
                HoomiSpacing.md,
                side,
                HoomiSpacing.md,
              ),
              child: _buildBody(context, l10n, state),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    if (state.capabilities == null && state.error != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HoomiInlineErrorBanner(
            message: _errorMessage(state.error, l10n),
            retryLabel: l10n.retry,
            onRetry: () => ref
                .read(wardrobeImportControllerProvider.notifier)
                .loadCapabilities(),
          ),
        ],
      );
    }

    switch (state.stage) {
      case WardrobeImportStage.pickSource:
        return _buildSourcePicker(l10n, state);
      case WardrobeImportStage.input:
        return _buildInput(l10n, state);
      case WardrobeImportStage.staging:
      case WardrobeImportStage.done:
      case WardrobeImportStage.spreadsheetUploading:
        return const LoadingView();
      case WardrobeImportStage.preview:
      case WardrobeImportStage.applying:
        return _buildPreview(l10n, state);
      case WardrobeImportStage.spreadsheetMapping:
        return _buildSpreadsheetMapping(l10n, state);
      case WardrobeImportStage.spreadsheetResult:
        return _buildSpreadsheetResult(l10n, state);
    }
  }

  Widget _buildSourcePicker(AppLocalizations l10n, WardrobeImportState state) {
    final caps = state.capabilities;
    if (caps == null || _pickingFile) {
      return const LoadingView();
    }

    Widget source({
      required IconData icon,
      required String title,
      required String description,
      required VoidCallback onTap,
    }) {
      return Card(
        margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          subtitle: Text(description),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );
    }

    final sources = <Widget>[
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
    ];

    return ListView(
      children: [
        Text(
          l10n.wardrobeImportSourcePickerHint,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: HoomiSpacing.md),
        ...sources,
      ],
    );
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

  Widget _buildInput(AppLocalizations l10n, WardrobeImportState state) {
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

    return ListView(
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            onPressed: notifier.backToSourcePicker,
            icon: const BackButtonIcon(),
            label: Text(l10n.wardrobeImportChangeSource),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (state.error != null) ...[
          _Notice(_errorMessage(state.error, l10n)),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        field,
        const SizedBox(height: HoomiSpacing.md),
        FilledButton(
          onPressed: _inputHasValue(state.source) ? () => _stage(state) : null,
          child: Text(l10n.wardrobeImportStageAction),
        ),
        if (state.source == WardrobeImportSource.url &&
            (state.capabilities?.siteRules ?? false)) ...[
          const SizedBox(height: HoomiSpacing.sm),
          TextButton.icon(
            onPressed: () => showWardrobeImportSitesSheet(context),
            icon: const Icon(Icons.storefront_outlined),
            label: Text(l10n.wardrobeImportSitesAction),
          ),
        ],
      ],
    );
  }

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
    return TextButton.icon(
      onPressed: () => showWardrobeImportSitesSheet(context, addDomain: domain),
      icon: const Icon(Icons.tune),
      label: Text(l10n.wardrobeImportSiteAddForUrl(domain)),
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
    final messenger = ScaffoldMessenger.of(context);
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
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.wardrobeImportSpreadsheetTooLarge)),
        );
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
      if (!ok) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.wardrobeImportSpreadsheetReadError)),
        );
      }
    } on Object {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.wardrobeImportSpreadsheetReadError)),
      );
    } finally {
      if (mounted) setState(() => _pickingFile = false);
    }
  }

  Widget _buildSpreadsheetMapping(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final preview = state.spreadsheetPreview;
    if (preview == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final rows = state.spreadsheetDataRows;
    final tooMany = rows > wardrobeSpreadsheetMaxRows;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: notifier.resetSpreadsheet,
                  icon: const BackButtonIcon(),
                  label: Text(l10n.wardrobeImportChangeSource),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.description_outlined),
                title: Text(
                  state.spreadsheetFilename ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(l10n.wardrobeImportSpreadsheetRows(rows)),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: state.spreadsheetHasHeader,
                onChanged: notifier.setSpreadsheetHasHeader,
                title: Text(l10n.wardrobeImportSpreadsheetHasHeader),
              ),
              Text(
                l10n.wardrobeImportSpreadsheetMappingHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              if (state.error != null) ...[
                _Notice(_errorMessage(state.error, l10n)),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              if (tooMany) ...[
                _Notice(l10n.wardrobeImportSpreadsheetTooManyRows),
                const SizedBox(height: HoomiSpacing.sm),
              ] else if (rows == 0) ...[
                _Notice(l10n.wardrobeImportSpreadsheetReadError),
                const SizedBox(height: HoomiSpacing.sm),
              ] else if (!state.spreadsheetHasNameColumn) ...[
                _Notice(l10n.wardrobeImportSpreadsheetNameRequired),
                const SizedBox(height: HoomiSpacing.sm),
              ],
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
                  onChanged: (value) =>
                      notifier.setSpreadsheetColumnMapping(i, value),
                ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        FilledButton.icon(
          onPressed: state.spreadsheetReady ? notifier.uploadSpreadsheet : null,
          icon: const Icon(Icons.upload_file_outlined),
          label: Text(l10n.wardrobeImportSpreadsheetImportAction),
        ),
      ],
    );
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

  Widget _buildSpreadsheetResult(
    AppLocalizations l10n,
    WardrobeImportState state,
  ) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final result = state.spreadsheetResult;
    if (result == null) return const SizedBox.shrink();
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            children: [
              Text(
                l10n.wardrobeImportSpreadsheetResultCount(result.items.length),
                style: theme.textTheme.titleMedium,
              ),
              if (result.skippedRows.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.wardrobeImportSpreadsheetSkippedRows(
                    result.skippedRows.length,
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
              if (result.errors.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                _Notice(
                  l10n.wardrobeImportSpreadsheetResultErrors(
                    result.errors.length,
                  ),
                ),
                for (final rowError in result.errors)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.error_outline,
                      color: theme.colorScheme.error,
                    ),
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
              const SizedBox(height: HoomiSpacing.sm),
              for (final item in result.items)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
                ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        OverflowBar(
          alignment: MainAxisAlignment.end,
          spacing: HoomiSpacing.sm,
          overflowSpacing: HoomiSpacing.sm,
          overflowAlignment: OverflowBarAlignment.end,
          children: [
            OutlinedButton(
              onPressed: notifier.resetSpreadsheet,
              child: Text(l10n.wardrobeImportImportMore),
            ),
            FilledButton(
              onPressed: () => context.canPop()
                  ? context.pop()
                  : context.go(Routes.wardrobeRoot_),
              child: Text(l10n.wardrobeImportSpreadsheetDoneAction),
            ),
          ],
        ),
      ],
    );
  }

  /// The server reports a field key (or header) — show its label.
  String _columnName(AppLocalizations l10n, String column) =>
      wardrobeImportFieldKeys.contains(column)
      ? wardrobeFieldKeyLabel(l10n, column)
      : column;

  Future<void> _scanBarcode() async {
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _BarcodeScanSheet(),
    );
    if (code != null && mounted) {
      setState(() => _barcodeCtrl.text = code.replaceAll(RegExp(r'\D'), ''));
    }
  }

  Widget _buildPreview(AppLocalizations l10n, WardrobeImportState state) {
    final preview = state.preview;
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final applying = state.stage == WardrobeImportStage.applying;
    final theme = Theme.of(context);

    if (preview == null) return const SizedBox.shrink();
    final addSiteRules = _addSiteRulesButton(l10n, state);

    if (!preview.hasSource) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ErrorView(
              message: preview.unavailable
                  ? l10n.wardrobeImportSourceUnavailable
                  : _urlOutcomeMessage(l10n, preview.urlDiagnostics?.outcome),
            ),
          ),
          ?addSiteRules,
          OutlinedButton(
            onPressed: notifier.discard,
            child: Text(l10n.wardrobeImportTryAgain),
          ),
        ],
      );
    }

    final nothingSelected =
        preview.fields.isNotEmpty && state.acceptedCount == 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.error != null) ...[
          _Notice(_errorMessage(state.error, l10n)),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        if (preview.urlDiagnostics?.sparse ?? false) ...[
          _Notice(l10n.wardrobeImportUrlSparseWarning),
          ?addSiteRules,
          const SizedBox(height: HoomiSpacing.sm),
        ],
        if (preview.images.isNotEmpty)
          _ImagePicker(
            images: preview.images,
            selected: state.selectedImages,
            onToggle: applying ? null : notifier.toggleImage,
          ),
        if (preview.fields.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: Text(
              nothingSelected
                  ? l10n.wardrobeImportSelectAtLeastOne
                  : l10n.wardrobeImportPreviewHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: nothingSelected
                    ? theme.colorScheme.error
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        Expanded(
          child: preview.fields.isEmpty
              ? EmptyStateView(
                  icon: Icons.inbox_outlined,
                  title: l10n.wardrobeImportNothingStaged,
                )
              : ListView.builder(
                  itemCount: preview.fields.length,
                  itemBuilder: (context, index) {
                    final field = preview.fields[index];
                    final accepted = state.accepted[field.fieldKey] ?? true;
                    return CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: accepted,
                      onChanged: applying
                          ? null
                          : (_) => notifier.toggleField(field.fieldKey),
                      title: Text(wardrobeFieldKeyLabel(l10n, field.fieldKey)),
                      subtitle: Text(field.value),
                    );
                  },
                ),
        ),
        HoomiOneUiSubmitBar(
          isSubmitting: applying,
          submitLabel: l10n.wardrobeImportApplyAction,
          cancelLabel: l10n.wardrobeImportDiscardAction,
          onCancel: applying ? null : notifier.discard,
          onSubmit: applying || nothingSelected ? null : notifier.apply,
        ),
      ],
    );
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
    final theme = Theme.of(context);
    // The dropdown sits under the column name (not beside it) so neither is
    // squeezed on phones or at large text sizes.
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleSmall),
          if (sample != null)
            Text(
              l10n.wardrobeImportSpreadsheetColumnSample(sample!),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          const SizedBox(height: HoomiSpacing.xs),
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.wardrobeImportPhotosTitle,
            style: theme.textTheme.titleSmall,
          ),
          Text(
            l10n.wardrobeImportPhotosHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          SizedBox(
            height: _size,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: HoomiSpacing.xs),
              itemBuilder: (context, index) {
                final url = images[index];
                final isSelected = selected.contains(url);
                return Semantics(
                  label: l10n.wardrobeImportPhotoLabel(index + 1),
                  checked: isSelected,
                  button: true,
                  child: InkWell(
                    onTap: onToggle == null ? null : () => onToggle!(url),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    child: Container(
                      width: _size,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                        border: Border.all(
                          color: isSelected ? scheme.primary : scheme.outline,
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
                                Icons.check_circle,
                                color: scheme.primary,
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
  const _Notice(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Text(
        message,
        style: TextStyle(color: colorScheme.onErrorContainer),
      ),
    );
  }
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
    return SizedBox(
      height: 360,
      child: MobileScanner(controller: _controller, onDetect: _onDetect),
    );
  }
}
