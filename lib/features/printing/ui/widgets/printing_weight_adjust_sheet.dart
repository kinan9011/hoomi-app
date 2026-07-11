import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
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
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _previewWeight = widget.currentWeight;
    _weightCtrl = TextEditingController(
      text: widget.currentWeight.toStringAsFixed(0),
    );
    _notesCtrl = TextEditingController();
    _weightCtrl.addListener(_onWeightChanged);
    _recomputeValid();
  }

  void _onWeightChanged() {
    final parsed = double.tryParse(_weightCtrl.text.trim());
    if (parsed != null && parsed >= 0) {
      setState(() => _previewWeight = parsed);
    }
    _recomputeValid();
  }

  void _recomputeValid() {
    final spoolState =
        ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    final s = spoolState.spool;
    final maxRemaining = s != null
        ? (s.weightTotal - s.weightUsed).clamp(0.0, double.infinity)
        : widget.currentWeight;
    final parsed = double.tryParse(_weightCtrl.text.trim());
    final ok = parsed != null && parsed >= 0 && parsed <= maxRemaining;
    if (ok != _isValid) setState(() => _isValid = ok);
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
    final spoolState =
        ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    final s = spoolState.spool;
    final maxRemaining = s != null
        ? (s.weightTotal - s.weightUsed).clamp(0.0, double.infinity)
        : widget.currentWeight;
    if (newRemaining > maxRemaining) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.printingWeightAdjustOverCapSnackbar(maxRemaining.toStringAsFixed(0)),
          ),
        ),
      );
      return;
    }

    setState(() => _submitting = true);

    // The user enters the *new remaining* weight. The backend stores
    // `weightUsed` (consumed) — compute it as weightTotal - newRemaining.
    // Previously this sheet sent `currentRemaining - newRemaining`, which
    // produced the wrong absolute value when the spool already had any
    // consumed amount (phase 95 audit divergence #15).
    final weightTotal = s?.weightTotal ?? widget.currentWeight;
    final weightUsed = (weightTotal - newRemaining).clamp(0.0, double.infinity);

    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .adjustWeight(WeightAdjustment(weightUsed: weightUsed));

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
    final l10n = AppLocalizations.of(context)!;
    final spoolState =
        ref.watch(printingSpoolDetailControllerProvider(widget.spoolId));
    final s = spoolState.spool;
    final initialWeightG = s?.weightTotal ?? widget.currentWeight;
    final maxRemaining = s != null
        ? (s.weightTotal - s.weightUsed).clamp(0.0, double.infinity)
        : widget.currentWeight;
    final weightTotalHint = s?.weightTotal ?? widget.currentWeight;
    final weightUsedHint = s?.weightUsed ?? 0.0;
    final maxStr = maxRemaining.toStringAsFixed(0);
    final totalStr = weightTotalHint.toStringAsFixed(0);
    final usedStr = weightUsedHint.toStringAsFixed(0);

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
                      return l10n.printingWeightAdjustValidationRequired;
                    }
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed < 0) {
                      return l10n.printingWeightAdjustValidationPositive;
                    }
                    if (parsed > maxRemaining) {
                      return l10n.printingWeightAdjustValidationCap(
                        maxStr,
                        usedStr,
                        totalStr,
                      );
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.printingWeightAdjustCapacityHint(maxStr, totalStr, usedStr),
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
                        onPressed: (_submitting || !_isValid)
                            ? null
                            : _doSubmit,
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
