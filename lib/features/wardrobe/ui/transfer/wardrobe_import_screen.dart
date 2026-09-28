// `/wardrobe/import` (Wave 6) — staged import journey: source -> input ->
// preview (per-field accept/reject) -> apply/discard. Only sources the
// installed host actually supports are offered (see import.md); spreadsheet
// has its own chip in a later commit. On apply, the backend only persists
// `ean`/`sku` to the created/matched item — every other accepted field is
// carried forward as a `prefill` into the item edit form so the user can
// review and save what the backend itself drops (see CONTRACT.md's Wave 6
// blockers).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_import_controller.dart';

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

  @override
  void initState() {
    super.initState();
    // Rebuilds the Stage/Continue button's enabled state as the user types
    // — none of these three fields are wrapped in a Form.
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
        if (itemId != null) {
          context.pushReplacement(
            Routes.wardrobeItemEdit_(id: itemId),
            extra: next.prefill,
          );
        }
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeImportTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: _buildBody(context, l10n, state),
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
        return const Center(child: CircularProgressIndicator());
      case WardrobeImportStage.preview:
      case WardrobeImportStage.applying:
        return _buildPreview(l10n, state);
      case WardrobeImportStage.done:
        return const Center(child: CircularProgressIndicator());
    }
  }

  Widget _buildSourcePicker(AppLocalizations l10n, WardrobeImportState state) {
    final caps = state.capabilities;
    if (caps == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final chips = <Widget>[
      if (caps.paste)
        ActionChip(
          avatar: const Icon(Icons.content_paste_outlined),
          label: Text(l10n.wardrobeImportSourcePaste),
          onPressed: () => _selectSource(WardrobeImportSource.paste),
        ),
      if (caps.barcode)
        ActionChip(
          avatar: const Icon(Icons.qr_code_scanner_outlined),
          label: Text(l10n.wardrobeImportSourceBarcode),
          onPressed: () => _selectSource(WardrobeImportSource.barcode),
        ),
      if (caps.url)
        ActionChip(
          avatar: const Icon(Icons.link_outlined),
          label: Text(l10n.wardrobeImportSourceUrl),
          onPressed: () => _selectSource(WardrobeImportSource.url),
        ),
    ];

    if (chips.isEmpty) {
      return Center(child: Text(l10n.wardrobeImportNoSourcesAvailable));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.wardrobeImportSourcePickerHint,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: HoomiSpacing.md),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: chips,
        ),
      ],
    );
  }

  void _selectSource(WardrobeImportSource source) {
    ref.read(wardrobeImportControllerProvider.notifier).selectSource(source);
  }

  Widget _buildInput(AppLocalizations l10n, WardrobeImportState state) {
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    Widget field;
    VoidCallback onStage;

    switch (state.source) {
      case WardrobeImportSource.paste:
        field = TextField(
          controller: _pasteCtrl,
          minLines: 4,
          maxLines: 10,
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportPasteLabel,
            hintText: l10n.wardrobeImportPasteHint,
          ),
        );
        onStage = () => notifier.stagePaste(_pasteCtrl.text.trim());
      case WardrobeImportSource.url:
        field = TextField(
          controller: _urlCtrl,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportUrlLabel,
            hintText: l10n.wardrobeImportUrlHint,
          ),
        );
        onStage = () => notifier.stageUrl(_urlCtrl.text.trim());
      case WardrobeImportSource.barcode:
        field = TextField(
          controller: _barcodeCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: l10n.wardrobeImportBarcodeLabel,
            suffixIcon: IconButton(
              tooltip: l10n.wardrobeImportScanBarcode,
              icon: const Icon(Icons.qr_code_scanner_outlined),
              onPressed: _scanBarcode,
            ),
          ),
        );
        onStage = () => notifier.stageBarcode(_barcodeCtrl.text.trim());
      case null:
        field = const SizedBox.shrink();
        onStage = () {};
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextButton.icon(
          onPressed: notifier.backToSourcePicker,
          icon: const Icon(Icons.arrow_back),
          label: Text(l10n.wardrobeImportChangeSource),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (state.error != null) ...[
          _Notice(_errorMessage(state.error, l10n)),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        field,
        const SizedBox(height: HoomiSpacing.md),
        FilledButton(
          onPressed: _inputHasValue(state.source) ? onStage : null,
          child: Text(l10n.wardrobeImportStageAction),
        ),
      ],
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
      case null:
        return false;
    }
  }

  Future<void> _scanBarcode() async {
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _BarcodeScanSheet(),
    );
    if (code != null && mounted) {
      setState(() => _barcodeCtrl.text = code);
    }
  }

  Widget _buildPreview(AppLocalizations l10n, WardrobeImportState state) {
    final preview = state.preview;
    final notifier = ref.read(wardrobeImportControllerProvider.notifier);
    final applying = state.stage == WardrobeImportStage.applying;

    if (preview == null) return const SizedBox.shrink();

    if (!preview.hasSource) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Center(
              child: Text(
                preview.unavailable
                    ? preview.unavailableReason
                    : _urlOutcomeMessage(l10n, preview.urlDiagnostics?.outcome),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          OutlinedButton(
            onPressed: notifier.discard,
            child: Text(l10n.wardrobeImportTryAgain),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.error != null) ...[
          _Notice(_errorMessage(state.error, l10n)),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        if (preview.urlDiagnostics?.sparse ?? false) ...[
          _Notice(l10n.wardrobeImportUrlSparseWarning),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        Expanded(
          child: preview.fields.isEmpty
              ? Center(child: Text(l10n.wardrobeImportNothingStaged))
              : ListView.builder(
                  itemCount: preview.fields.length,
                  itemBuilder: (context, index) {
                    final field = preview.fields[index];
                    final accepted = state.accepted[field.fieldKey] ?? true;
                    return CheckboxListTile(
                      value: accepted,
                      onChanged: applying
                          ? null
                          : (_) => notifier.toggleField(field.fieldKey),
                      title: Text(field.fieldKey),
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
          onSubmit: applying ? null : notifier.apply,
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
    if (error == 'wardrobeImportApplyFailed') {
      return l10n.wardrobeImportApplyError;
    }
    return l10n.wardrobeImportStageError;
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
