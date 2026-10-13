import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_manufacturers_controller.dart';
import '../../models/printing_models.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_number_input.dart';

/// AlertDialog for creating or editing a manufacturer.
class PrintingManufacturerFormDialog extends ConsumerStatefulWidget {
  const PrintingManufacturerFormDialog({super.key, this.existing});

  final ManufacturerOut? existing;

  @override
  ConsumerState<PrintingManufacturerFormDialog> createState() =>
      _PrintingManufacturerFormDialogState();
}

class _PrintingManufacturerFormDialogState
    extends ConsumerState<PrintingManufacturerFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _commentCtrl;
  late final TextEditingController _emptySpoolWeightCtrl;
  final TextEditingController _externalIdController = TextEditingController();
  String? _externalIdError;
  bool _submitting = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _commentCtrl = TextEditingController(text: e?.comment ?? '');
    _emptySpoolWeightCtrl = TextEditingController(
      text: e?.emptySpoolWeight?.toString() ?? '',
    );
    _externalIdController.text = e?.externalId ?? '';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _commentCtrl.dispose();
    _emptySpoolWeightCtrl.dispose();
    _externalIdController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;

    // externalId normalization (Decision 2 from CONTEXT.md)
    final rawExternalId = _externalIdController.text.trim();
    final externalId = rawExternalId.isEmpty ? null : rawExternalId;
    if (externalId != null && externalId.length > 255) {
      setState(() => _externalIdError = l10n.printingExternalIdTooLong);
      return;
    }

    setState(() => _submitting = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final name = _nameCtrl.text.trim();
    final comment = _commentCtrl.text;
    // Validator guarantees a number (dot or comma decimal) or empty.
    final emptySpoolWeight = parsePrintingDecimal(_emptySpoolWeightCtrl.text);

    try {
      final notifier = ref.read(
        printingManufacturersControllerProvider.notifier,
      );
      if (_isEditing) {
        // Only emit the clear flag when the user explicitly emptied a value
        // that previously had one (mirrors PrinterUpdate.clearApiKey).
        final hadWeight = widget.existing!.emptySpoolWeight != null;
        await notifier.updateManufacturer(
          widget.existing!.id,
          ManufacturerUpdate(
            name: name,
            comment: comment,
            emptySpoolWeight: emptySpoolWeight,
            clearEmptySpoolWeight: hadWeight && emptySpoolWeight == null,
            externalId: externalId,
          ),
        );
      } else {
        await notifier.createManufacturer(
          ManufacturerCreate(
            name: name,
            comment: comment,
            emptySpoolWeight: emptySpoolWeight,
            externalId: externalId,
          ),
        );
      }
      // The controller rethrows on failure, so reaching here means success.
      if (!mounted) return;
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? l10n.printingManufacturersDialogUpdateSuccess
                : l10n.printingManufacturersDialogCreateSuccess,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? l10n.printingManufacturersDialogUpdateError
                : l10n.printingManufacturersDialogCreateError,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(HoomiSpacing.radiusXl)),
      ),
      title: Text(
        _isEditing
            ? l10n.printingManufacturersDialogEditTitle
            : l10n.printingManufacturersDialogCreateTitle,
      ),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  key: const ValueKey('manufacturerName'),
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.printingManufacturersDialogNameLabel,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.printingManufacturersDialogNameRequired
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.printingManufacturersDialogCommentLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  key: const ValueKey('manufacturerEmptySpoolWeight'),
                  controller: _emptySpoolWeightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.printingManufacturersDialogWeightLabel,
                  ),
                  validator: (v) {
                    if ((v ?? '').trim().isEmpty) return null;
                    final n = parsePrintingDecimal(v!);
                    return n == null || n < 0
                        ? l10n.printingFilamentFormNumberInvalid
                        : null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  key: const ValueKey('manufacturerExternalId'),
                  controller: _externalIdController,
                  decoration: InputDecoration(
                    labelText: l10n.printingExternalId,
                    hintText: l10n.printingExternalIdHint,
                    errorText: _externalIdError,
                  ),
                  onChanged: (_) => setState(() => _externalIdError = null),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.printingManufacturersDialogDismiss),
        ),
        FilledButton(
          key: const ValueKey('manufacturerSubmitBtn'),
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  _isEditing
                      ? l10n.printingManufacturersDialogSave
                      : l10n.printingManufacturersDialogCreate,
                ),
        ),
      ],
    );
  }
}
