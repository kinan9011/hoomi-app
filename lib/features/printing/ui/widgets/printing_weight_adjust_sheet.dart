import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_spool_detail_controller.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// Modal bottom sheet for adjusting the current weight of a spool.
/// Shows a live [PrintingWeightGauge] preview as the user types.
class PrintingWeightAdjustSheet extends ConsumerStatefulWidget {
  const PrintingWeightAdjustSheet({
    super.key,
    required this.spoolId,
    required this.currentWeight,
  });

  final String spoolId;
  final double currentWeight;

  @override
  ConsumerState<PrintingWeightAdjustSheet> createState() =>
      _PrintingWeightAdjustSheetState();
}

class _PrintingWeightAdjustSheetState
    extends ConsumerState<PrintingWeightAdjustSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _weightCtrl;
  late final TextEditingController _notesCtrl;
  double _previewWeight = 0;
  bool _submitting = false;
  double _maxRemaining = 0;
  double _weightTotalHint = 0;
  double _weightUsedHint = 0;

  @override
  void initState() {
    super.initState();
    _previewWeight = widget.currentWeight;
    _weightCtrl = TextEditingController(
      text: widget.currentWeight.toStringAsFixed(0),
    );
    _notesCtrl = TextEditingController();
    _weightCtrl.addListener(_onWeightChanged);
    // Compute cap once at open; if the user reloads the sheet the cap refreshes.
    final initialSpoolState =
        ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    final s = initialSpoolState.spool;
    _maxRemaining = s != null
        ? (s.weightTotal - s.weightUsed).clamp(0.0, double.infinity)
        : widget.currentWeight;
    _weightTotalHint = s?.weightTotal ?? widget.currentWeight;
    _weightUsedHint = s?.weightUsed ?? 0.0;
  }

  void _onWeightChanged() {
    final parsed = double.tryParse(_weightCtrl.text.trim());
    if (parsed != null && parsed >= 0) {
      setState(() => _previewWeight = parsed);
    }
  }

  @override
  void dispose() {
    _weightCtrl
      ..removeListener(_onWeightChanged)
      ..dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    final newRemaining = double.parse(_weightCtrl.text.trim());

    // Cap check: refuse over-cap input even if the validator was bypassed.
    // divergence #3/#15: backend rolls back if weightUsed > weightTotal.
    if (newRemaining > _maxRemaining) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Maximum remaining weight is ${_maxRemaining.toStringAsFixed(0)} g',
          ),
        ),
      );
      return;
    }

    setState(() => _submitting = true);

    // CR-01: The user enters the *new remaining* weight. WeightAdjustment.weightUsed
    // expects the *consumed* amount. Compute consumed = old remaining - new remaining.
    final spoolState =
        ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    final currentRemaining =
        spoolState.spool?.weightRemaining ?? widget.currentWeight;
    final consumed =
        (currentRemaining - newRemaining).clamp(0.0, double.infinity);

    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .adjustWeight(WeightAdjustment(weightUsed: consumed));

    if (!mounted) {
      _submitting = false; // WR-04: reset before early return
      return;
    }

    final state = ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    setState(() => _submitting = false);

    if (state.mutationStatus == PrintingMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to adjust weight. Try again.')),
      );
    } else {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Weight updated successfully.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final spoolState =
        ref.watch(printingSpoolDetailControllerProvider(widget.spoolId));
    final initialWeightG = spoolState.spool?.weightTotal ?? widget.currentWeight;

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
                  'Adjust Weight',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                PrintingWeightGauge(
                  remaining: _previewWeight,
                  initial: initialWeightG,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _weightCtrl,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'New weight (g)',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter a weight';
                    }
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed < 0) {
                      return 'Enter a positive number';
                    }
                    if (parsed > _maxRemaining) {
                      return 'Max ${_maxRemaining.toStringAsFixed(0)} g '
                          '(used ${_weightUsedHint.toStringAsFixed(0)} of '
                          '${_weightTotalHint.toStringAsFixed(0)})';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  'Remaining capacity: ${_maxRemaining.toStringAsFixed(0)} g '
                  '(of ${_weightTotalHint.toStringAsFixed(0)} g total, '
                  '${_weightUsedHint.toStringAsFixed(0)} g used)',
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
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
                        onPressed: _submitting ? null : _doSubmit,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Save weight'),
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
