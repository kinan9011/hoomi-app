import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_printers_controller.dart';
import '../../data/printing_spool_detail_controller.dart';
import '../../models/printing_models.dart';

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

  /// True when status is 'completed' and weightUsed > remaining — backend
  /// rolls back in this case (divergence #15).
  bool get _violatesFitCheck {
    if (_status != 'completed') return false;
    final remaining = _spoolRemainingG;
    if (remaining == null) return false;
    final text = _weightCtrl.text.trim();
    if (text.isEmpty) return false;
    final w = double.tryParse(text);
    if (w == null) return false;
    return w > remaining;
  }

  bool get _canSubmit =>
      !_submitting &&
      !_violatesFitCheck &&
      _nameCtrl.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final job = widget.existingJob;
    _nameCtrl = TextEditingController(text: job?.name ?? '');
    _weightCtrl = TextEditingController(
      text: job != null && job.weightUsed > 0
          ? job.weightUsed.toStringAsFixed(0)
          : '',
    );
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
        ? (double.tryParse(weightText) ?? 0.0)
        : 0.0;
    final durationMins = durationText.isNotEmpty
        ? (int.tryParse(durationText) ?? 0)
        : 0;

    if (_isEditing && _crossesCompletedBoundary) {
      final l10n = AppLocalizations.of(context)!;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.printingJobFormStatusChangeTitle),
          content: Text(l10n.printingJobFormStatusChangeBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    setState(() => _submitting = true);

    final notifier = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId).notifier,
    );

    if (_isEditing) {
      await notifier.updateJob(
        widget.existingJob!.id,
        PrintJobUpdate(
          name: name,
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

    final state =
        ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    setState(() => _submitting = false);

    if (state.mutationStatus == PrintingMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Failed to update job. Try again.'
                : 'Failed to create job. Try again.',
          ),
        ),
      );
    } else {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Job updated.' : 'Job created.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final remaining = _spoolRemainingG;
    final printers =
        ref.watch(printingPrintersControllerProvider).printers;
    final printerItems = <DropdownMenuItem<String?>>[
      const DropdownMenuItem<String?>(
        value: null,
        child: Text('None'),
      ),
      ...printers.map(
        (p) => DropdownMenuItem<String?>(
          value: p.id,
          child: Text(p.name),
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
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusFull),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  _isEditing ? 'Edit Job' : 'New Job',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameCtrl,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Job name'),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Job name is required';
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
                  decoration: const InputDecoration(
                    labelText: 'Weight used (g, optional)',
                  ),
                  validator: (v) {
                    if (v != null && v.trim().isNotEmpty) {
                      final parsed = double.tryParse(v.trim());
                      if (parsed == null || parsed < 0) {
                        return 'Enter a valid positive number';
                      }
                    }
                    return null;
                  },
                ),
                if (_status == 'completed' &&
                    _weightCtrl.text.trim().isNotEmpty &&
                    remaining != null) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    'Spool remaining: ${remaining.toStringAsFixed(0)} g',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ],
                if (_violatesFitCheck) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    'Weight used exceeds spool remaining (${remaining?.toStringAsFixed(0)} g)',
                    style: textTheme.bodySmall?.copyWith(color: colors.danger),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _durationCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration (min, optional)',
                  ),
                  validator: (v) {
                    if (v != null && v.trim().isNotEmpty) {
                      final parsed = int.tryParse(v.trim());
                      if (parsed == null || parsed < 0) {
                        return 'Enter a valid positive number';
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: _statusOptions.map((s) {
                    return DropdownMenuItem<String>(
                      value: s,
                      child: Text(s),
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
                  decoration: const InputDecoration(
                    labelText: 'Printer (optional)',
                  ),
                  items: printerItems,
                  onChanged: (v) => setState(() => _printerId = v),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Dismiss'),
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
                            : Text(_isEditing ? 'Save job' : 'Create job'),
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
}