import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_label_presets_controller.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';

/// Modal form dialog for creating or editing a [LabelPreset]. Wired through
/// `PrintingRepository.createLabelPreset` / `updateLabelPreset`. All 15 fields
/// are rendered with client-side validation: name required, paperSize=custom
/// requires widthMm+heightMm, margins ≥ 0, template ≤ 50 chars.
class PrintingLabelPresetFormDialog extends ConsumerStatefulWidget {
  const PrintingLabelPresetFormDialog({super.key, this.existing});

  final LabelPreset? existing;

  @override
  ConsumerState<PrintingLabelPresetFormDialog> createState() =>
      _PrintingLabelPresetFormDialogState();
}

class _PrintingLabelPresetFormDialogState
    extends ConsumerState<PrintingLabelPresetFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _widthMm;
  late final TextEditingController _heightMm;
  late final TextEditingController _columns;
  late final TextEditingController _rows;
  late final TextEditingController _marginTop;
  late final TextEditingController _marginRight;
  late final TextEditingController _marginBottom;
  late final TextEditingController _marginLeft;
  late final TextEditingController _perItemCopies;
  late final TextEditingController _template;

  PaperSize _paperSize = PaperSize.a4;
  QRDisplayMode _qrMode = QRDisplayMode.both;
  bool _submitting = false;
  String? _errorMessage;

  bool get _isEditing => widget.existing != null;
  bool get _isCustom => _paperSize == PaperSize.custom;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _widthMm = TextEditingController(
      text: e?.widthMm?.toStringAsFixed(1) ?? '',
    );
    _heightMm = TextEditingController(
      text: e?.heightMm?.toStringAsFixed(1) ?? '',
    );
    _columns = TextEditingController(text: '${e?.columns ?? 1}');
    _rows = TextEditingController(text: '${e?.rows ?? 8}');
    _marginTop = TextEditingController(
      text: (e?.marginTopMm ?? 5.0).toStringAsFixed(1),
    );
    _marginRight = TextEditingController(
      text: (e?.marginRightMm ?? 5.0).toStringAsFixed(1),
    );
    _marginBottom = TextEditingController(
      text: (e?.marginBottomMm ?? 5.0).toStringAsFixed(1),
    );
    _marginLeft = TextEditingController(
      text: (e?.marginLeftMm ?? 5.0).toStringAsFixed(1),
    );
    _perItemCopies = TextEditingController(text: '${e?.perItemCopies ?? 1}');
    _template = TextEditingController(text: e?.template ?? 'default');
    if (e != null) {
      _paperSize = e.paperSize;
      _qrMode = e.qrDisplayMode;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _widthMm.dispose();
    _heightMm.dispose();
    _columns.dispose();
    _rows.dispose();
    _marginTop.dispose();
    _marginRight.dispose();
    _marginBottom.dispose();
    _marginLeft.dispose();
    _perItemCopies.dispose();
    _template.dispose();
    super.dispose();
  }

  /// Accepts a decimal comma ("5,5") as well as a dot.
  static double? _parseDouble(String raw) =>
      double.tryParse(raw.trim().replaceAll(',', '.'));

  String? _validateName(String? v) {
    final l10n = AppLocalizations.of(context)!;
    if (v == null || v.trim().isEmpty) {
      return l10n.printingLabelPresetNameRequired;
    }
    return null;
  }

  String? _validateMargin(String? v) {
    final l10n = AppLocalizations.of(context)!;
    if (v == null || v.trim().isEmpty) {
      return l10n.printingLabelPresetMarginRequired;
    }
    final parsed = _parseDouble(v);
    if (parsed == null || parsed < 0) {
      return l10n.printingLabelPresetMarginRequired;
    }
    return null;
  }

  String? _validateIntGE1(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final parsed = int.tryParse(v.trim());
    if (parsed == null || parsed < 1) {
      return AppLocalizations.of(context)!.printingLabelPresetWholeNumberMin1;
    }
    return null;
  }

  String? _validateCustomDims(String? v) {
    if (!_isCustom) return null;
    if (v == null || v.trim().isEmpty) {
      return AppLocalizations.of(
        context,
      )!.printingLabelPresetCustomDimsRequired;
    }
    final parsed = _parseDouble(v);
    if (parsed == null || parsed <= 0) {
      return AppLocalizations.of(
        context,
      )!.printingLabelPresetCustomDimsRequired;
    }
    return null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _errorMessage = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _submitting = true);
    final w = _isCustom ? _parseDouble(_widthMm.text) : null;
    final h = _isCustom ? _parseDouble(_heightMm.text) : null;
    try {
      final repo = ref.read(printingRepositoryProvider);
      final controller = ref.read(
        printingLabelPresetsControllerProvider.notifier,
      );
      final preset = _isEditing
          ? await repo.updateLabelPreset(
              widget.existing!.id,
              LabelPresetUpdate(
                name: _name.text.trim(),
                paperSize: _paperSize,
                widthMm: w,
                heightMm: h,
                columns: int.tryParse(_columns.text.trim()) ?? 1,
                rows: int.tryParse(_rows.text.trim()) ?? 8,
                marginTopMm: _parseDouble(_marginTop.text) ?? 5.0,
                marginRightMm: _parseDouble(_marginRight.text) ?? 5.0,
                marginBottomMm: _parseDouble(_marginBottom.text) ?? 5.0,
                marginLeftMm: _parseDouble(_marginLeft.text) ?? 5.0,
                perItemCopies: int.tryParse(_perItemCopies.text.trim()) ?? 1,
                template: _template.text.trim().isEmpty
                    ? 'default'
                    : _template.text.trim(),
                qrDisplayMode: _qrMode,
              ),
            )
          : await repo.createLabelPreset(
              LabelPresetCreate(
                name: _name.text.trim(),
                paperSize: _paperSize,
                widthMm: w,
                heightMm: h,
                columns: int.tryParse(_columns.text.trim()) ?? 1,
                rows: int.tryParse(_rows.text.trim()) ?? 8,
                marginTopMm: _parseDouble(_marginTop.text) ?? 5.0,
                marginRightMm: _parseDouble(_marginRight.text) ?? 5.0,
                marginBottomMm: _parseDouble(_marginBottom.text) ?? 5.0,
                marginLeftMm: _parseDouble(_marginLeft.text) ?? 5.0,
                perItemCopies: int.tryParse(_perItemCopies.text.trim()) ?? 1,
                template: _template.text.trim().isEmpty
                    ? 'default'
                    : _template.text.trim(),
                qrDisplayMode: _qrMode,
              ),
            );
      if (_isEditing) {
        await controller.applyUpdated(preset);
      } else {
        await controller.applyCreated(preset);
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ValidationException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = l10n.printingLabelPresetSaveError);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(
        _isEditing
            ? l10n.printingLabelPresetEdit
            : l10n.printingLabelPresetsNew,
      ),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextFormField(
                  key: const ValueKey('presetName'),
                  controller: _name,
                  maxLength: 100,
                  decoration: InputDecoration(
                    labelText: l10n.printingLabelPresetNameLabel,
                    counterText: '',
                  ),
                  validator: _validateName,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.printingLabelPresetPaperSizeLabel,
                  style: theme.textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    for (final (value, label) in <(PaperSize, String)>[
                      (PaperSize.a4, l10n.printingLabelPresetPaperSizeA4),
                      (
                        PaperSize.letter,
                        l10n.printingLabelPresetPaperSizeLetter,
                      ),
                      (PaperSize.mm62, l10n.printingLabelPresetPaperSize62mm),
                      (
                        PaperSize.custom,
                        l10n.printingLabelPresetPaperSizeCustom,
                      ),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _paperSize == value,
                        onSelected: _submitting
                            ? null
                            : (_) => setState(() => _paperSize = value),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        key: const ValueKey('presetWidthMm'),
                        controller: _widthMm,
                        enabled: _isCustom,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetWidthMm,
                        ),
                        validator: _validateCustomDims,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        key: const ValueKey('presetHeightMm'),
                        controller: _heightMm,
                        enabled: _isCustom,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetHeightMm,
                        ),
                        validator: _validateCustomDims,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _columns,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetColumns,
                        ),
                        validator: _validateIntGE1,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _rows,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetRows,
                        ),
                        validator: _validateIntGE1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _perItemCopies,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.printingLabelPresetPerItemCopies,
                  ),
                  validator: _validateIntGE1,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _marginTop,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetMarginTop,
                        ),
                        validator: _validateMargin,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _marginRight,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetMarginRight,
                        ),
                        validator: _validateMargin,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _marginBottom,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetMarginBottom,
                        ),
                        validator: _validateMargin,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _marginLeft,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.printingLabelPresetMarginLeft,
                        ),
                        validator: _validateMargin,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _template,
                  maxLength: 50,
                  decoration: InputDecoration(
                    labelText: l10n.printingLabelPresetTemplate,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.printingLabelPresetQrModeLabel,
                  style: theme.textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    for (final (value, label) in <(QRDisplayMode, String)>[
                      (QRDisplayMode.url, l10n.printingLabelPresetQrModeUrl),
                      (
                        QRDisplayMode.webscheme,
                        l10n.printingLabelPresetQrModeWebscheme,
                      ),
                      (QRDisplayMode.both, l10n.printingLabelPresetQrModeBoth),
                      (QRDisplayMode.none, l10n.printingLabelPresetQrModeNone),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _qrMode == value,
                        onSelected: _submitting
                            ? null
                            : (_) => setState(() => _qrMode = value),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting
              ? null
              : () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.save),
        ),
      ],
    );
  }
}
