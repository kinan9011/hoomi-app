import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_printers_controller.dart';
import '../../data/printing_spool_detail_controller.dart';
import '../../models/printing_models.dart';
import 'printing_number_input.dart';

const _statusOptions = ['completed', 'failed', 'cancelled'];

/// Modal bottom sheet for creating or editing a print job.
/// Pass [existingJob] to enter edit mode.
class PrintingJobFormSheet extends ConsumerStatefulWidget {
  const PrintingJobFormSheet({
    super.key,
    required this.spoolId,
    this.existingJob,
  });

  final String spoolId;
  final PrintJobOut? existingJob;

  @override
  ConsumerState<PrintingJobFormSheet> createState() =>
      _PrintingJobFormSheetState();
}

class _PrintingJobFormSheetState extends ConsumerState<PrintingJobFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _weightCtrl;
  late final String _initialWeightText;
  late final TextEditingController _durationCtrl;
  late final TextEditingController _notesCtrl;
  late String _status;
  String? _printerId;
  bool _submitting = false;

  bool get _isEditing => widget.existingJob != null;

  bool get _crossesCompletedBoundary {
    final existing = widget.existingJob;
    if (existing == null) return false;
    final wasCompleted = existing.status == 'completed';
    final isCompleted = _status == 'completed';
    return wasCompleted != isCompleted;
  }

  /// Remaining grams on the parent spool (used for fit-check when status is
  /// completed). Null if spool isn't loaded yet — fit-check is skipped.
  /// Uses [ref.watch] to keep the spool detail provider alive while the sheet
  /// is mounted (it's autoDispose.family — ref.read would let it drop
  /// between rebuilds and the controller would be disposed mid-build).
  double? get _spoolRemainingG {
    final s = ref
        .watch(printingSpoolDetailControllerProvider(widget.spoolId))
        .spool;
    if (s == null) return null;
    return (s.weightTotal - s.weightUsed).clamp(0.0, double.infinity);
  }

  /// True when saving would newly deduct more than the spool has left —
  /// backend rolls back in this case (divergence #15). Editing a job that
  /// was already completed only deducts the weight difference (PRT2).
  bool get _violatesFitCheck {
    if (_status != 'completed') return false;
    final remaining = _spoolRemainingG;
    if (remaining == null) return false;
    final w = parsePrintingDecimal(_weightCtrl.text);
    if (w == null) return false;
    final existing = widget.existingJob;
    final alreadyDeducted = existing?.status == 'completed'
        ? existing!.weightUsed
        : 0.0;
    return w - alreadyDeducted > remaining + 0.001;
  }

  bool get _canSubmit =>
      !_submitting && !_violatesFitCheck && _nameCtrl.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final job = widget.existingJob;
    _nameCtrl = TextEditingController(text: job?.name ?? '');
    _initialWeightText = job != null && job.weightUsed > 0
        ? job.weightUsed.toStringAsFixed(0)
        : '';
    _weightCtrl = TextEditingController(text: _initialWeightText);
    _durationCtrl = TextEditingController(
      text: job != null && job.durationMins > 0
          ? job.durationMins.toString()
          : '',
    );
    _notesCtrl = TextEditingController(text: job?.notes ?? '');
    _status = job?.status ?? 'completed';
    _printerId = job?.printerId;
    _nameCtrl.addListener(_onNameChanged);
    _weightCtrl.addListener(_onWeightChanged);
  }

  void _onNameChanged() => setState(() {});
  void _onWeightChanged() => setState(() {});

  @override
  void dispose() {
    _nameCtrl
      ..removeListener(_onNameChanged)
      ..dispose();
    _weightCtrl
      ..removeListener(_onWeightChanged)
      ..dispose();
    _durationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_violatesFitCheck) return;

    final name = _nameCtrl.text.trim();
    final weightText = _weightCtrl.text.trim();
    final durationText = _durationCtrl.text.trim();
    final notes = _notesCtrl.text.trim();

    final weightUsed = weightText.isNotEmpty
        ? (parsePrintingDecimal(weightText) ?? 0.0)
        : 0.0;
    final durationMins = durationText.isNotEmpty
        ? (int.tryParse(durationText) ?? 0)
        : 0;

    final l10n = AppLocalizations.of(context)!;
    if (_isEditing && _crossesCompletedBoundary) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.printingJobFormStatusChangeTitle),
          content: Text(l10n.printingJobFormStatusChangeBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.printingJobFormContinue),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _submitting = true);

    final notifier = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId).notifier,
    );

    if (_isEditing) {
      final existing = widget.existingJob!;
      await notifier.updateJob(
        existing.id,
        PrintJobUpdate(
          name: name,
          // Only send corrections, so an untouched job isn't re-deducted
          // (the field shows the weight rounded, so compare the text).
          weightUsed: weightText != _initialWeightText ? weightUsed : null,
          printerId: _printerId != existing.printerId ? _printerId : null,
          durationMins: durationMins,
          status: _status,
          notes: notes.isEmpty ? null : notes,
        ),
      );
    } else {
      await notifier.addJob(
        PrintJobCreate(
          name: name,
          weightUsed: weightUsed,
          durationMins: durationMins,
          status: _status,
          printedAt: DateTime.now(),
          notes: notes,
          source: 'manual',
          printerId: _printerId,
        ),
      );
    }

    if (!mounted) return;

    final state = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    setState(() => _submitting = false);

    final messenger = ScaffoldMessenger.of(context);
    if (state.mutationStatus == PrintingMutationStatus.failure) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.printingJobFormError)),
      );
    } else {
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? l10n.printingJobFormSuccessEdit
                : l10n.printingJobFormSuccessCreate,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final remaining = _spoolRemainingG;
    final printers = ref.watch(printingPrintersControllerProvider).printers;
    final existingPrinterId = widget.existingJob?.printerId;
    final printerItems = <DropdownMenuItem<String?>>[
      // The backend can't unset a job's printer, so "none" is only offered
      // while the job has none.
      if (existingPrinterId == null)
        DropdownMenuItem<String?>(
          value: null,
          child: Text(l10n.printingJobFormPrinterNone),
        ),
      ...printers.map(
        (p) => DropdownMenuItem<String?>(value: p.id, child: Text(p.name)),
      ),
      // Deleted or not-yet-loaded printer: keep the current value selectable.
      if (existingPrinterId != null &&
          !printers.any((p) => p.id == existingPrinterId))
        DropdownMenuItem<String?>(
          value: existingPrinterId,
          child: Text(
            widget.existingJob!.printerName.isNotEmpty
                ? widget.existingJob!.printerName
                : existingPrinterId,
          ),
        ),
    ];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 32,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  _isEditing
                      ? l10n.printingJobFormTitleEdit
                      : l10n.printingJobFormTitleCreate,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameCtrl,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.printingJobFormNameLabel,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return l10n.printingJobFormNameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _weightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [printingDecimalFormatter],
                  decoration: InputDecoration(
                    labelText: l10n.printingJobFormWeightLabel,
                  ),
                  validator: (v) {
                    if (v != null && v.trim().isNotEmpty) {
                      final parsed = parsePrintingDecimal(v);
                      if (parsed == null || parsed < 0) {
                        return l10n.printingJobFormInvalidNumber;
                      }
                    }
                    return null;
                  },
                ),
                if (_violatesFitCheck) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.printingJobFormExceedsRemaining(
                      remaining!.toStringAsFixed(0),
                    ),
                    style: textTheme.bodySmall?.copyWith(color: colors.danger),
                  ),
                ] else if (_status == 'completed' &&
                    _weightCtrl.text.trim().isNotEmpty &&
                    remaining != null) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.printingJobFormSpoolRemaining(
                      remaining.toStringAsFixed(0),
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _durationCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.printingJobFormDurationLabel,
                  ),
                  validator: (v) {
                    if (v != null && v.trim().isNotEmpty) {
                      final parsed = int.tryParse(v.trim());
                      if (parsed == null || parsed < 0) {
                        return l10n.printingJobFormInvalidNumber;
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _status,
                  decoration: InputDecoration(
                    labelText: l10n.printingJobStatus,
                  ),
                  items: _statusOptions.map((s) {
                    return DropdownMenuItem<String>(
                      value: s,
                      child: Text(_statusLabel(l10n, s)),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _status = v);
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String?>(
                  key: const ValueKey('printerPicker'),
                  initialValue: _printerId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.printingJobFormPrinterLabel,
                  ),
                  items: printerItems,
                  onChanged: (v) => setState(() => _printerId = v),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: l10n.printingJobFormNotesLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Flexible(
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: Text(
                          l10n.printingJobFormDismiss,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: _canSubmit ? _doSubmit : null,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _isEditing
                                    ? l10n.printingJobFormCtaEdit
                                    : l10n.printingJobFormCtaCreate,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _statusLabel(AppLocalizations l10n, String status) => switch (status) {
    'completed' => l10n.printingJobStatusCompleted,
    'failed' => l10n.printingJobStatusFailed,
    'cancelled' => l10n.printingJobStatusCancelled,
    _ => status,
  };
}
