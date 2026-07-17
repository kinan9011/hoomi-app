import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_spool_detail_controller.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// Modal bottom sheet for adjusting the current weight of a spool.
///
/// Absolute-setpoint UX: the user enters the *new* `weightRemaining` (0..
/// `weightTotal`). The sheet derives `weightUsed = weightTotal - newRemaining`
/// for the backend's PATCH (which expects an absolute value, not a delta —
/// divergence #3).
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
  late final TextEditingController _deltaCtrl;
  late final TextEditingController _notesCtrl;
  double _previewWeight = 0;
  double _sliderValue = 0;
  bool _submitting = false;
  bool _showAdvanced = false;
  bool _primaryValid = false;

  @override
  void initState() {
    super.initState();
    final spoolState = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    final spool = spoolState.spool;
    final initial = spool != null
        ? spool.weightRemaining
        : widget.currentWeight;
    _previewWeight = initial;
    _sliderValue = initial.clamp(0.0, spool?.weightTotal ?? initial);
    _weightCtrl = TextEditingController(text: initial.toStringAsFixed(0));
    _deltaCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
    _primaryValid = true; // initial value is valid
    _weightCtrl.addListener(_onWeightChanged);
  }

  void _onWeightChanged() {
    final spoolState = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    final s = spoolState.spool;
    final weightTotal = s?.weightTotal ?? widget.currentWeight;
    final parsed = double.tryParse(_weightCtrl.text.trim());
    final valid = parsed != null && parsed >= 0 && parsed <= weightTotal;
    if (valid) {
      setState(() {
        _previewWeight = parsed;
        _sliderValue = parsed;
        _primaryValid = true;
      });
    } else {
      setState(() => _primaryValid = false);
    }
  }

  @override
  void dispose() {
    _weightCtrl
      ..removeListener(_onWeightChanged)
      ..dispose();
    _deltaCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final spoolState = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    final s = spoolState.spool;
    final weightTotal = s?.weightTotal ?? widget.currentWeight;
    final currentRemaining = s?.weightRemaining ?? widget.currentWeight;

    // Base newRemaining from the primary input.
    var newRemaining = double.parse(_weightCtrl.text.trim());

    // Optional advanced delta overrides: delta = newRemaining - currentRemaining
    // (typed value is the change in remaining; negative = consumed more).
    if (_showAdvanced) {
      final deltaText = _deltaCtrl.text.trim();
      if (deltaText.isNotEmpty) {
        final delta = double.tryParse(deltaText);
        if (delta != null) {
          newRemaining = currentRemaining + delta;
        }
      }
    }

    newRemaining = newRemaining.clamp(0.0, weightTotal);
    final weightUsed = (weightTotal - newRemaining).clamp(0.0, weightTotal);

    setState(() => _submitting = true);

    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .adjustWeight(WeightAdjustment(weightUsed: weightUsed));

    if (!mounted) {
      setState(() => _submitting = false);
      return;
    }

    final state = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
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
    final spoolState = ref.watch(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    final s = spoolState.spool;
    final weightTotal = s?.weightTotal ?? widget.currentWeight;
    final weightUsed = s?.weightUsed ?? 0.0;
    final maxValue = weightTotal;
    final totalStr = weightTotal.toStringAsFixed(0);
    final usedStr = weightUsed.toStringAsFixed(0);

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
                  'Adjust Weight',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  'Spool total: $totalStr g  (used: $usedStr g)',
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.md),
                PrintingWeightGauge(
                  remaining: _previewWeight.clamp(0.0, weightTotal),
                  initial: weightTotal,
                ),
                const SizedBox(height: HoomiSpacing.md),
                Slider(
                  value: _sliderValue.clamp(0.0, maxValue),
                  min: 0.0,
                  max: maxValue > 0 ? maxValue : 1.0,
                  divisions: maxValue > 0 ? maxValue.toInt() : null,
                  label: '${_sliderValue.toStringAsFixed(0)} g',
                  onChanged: (v) {
                    setState(() {
                      _sliderValue = v;
                      _previewWeight = v;
                      _weightCtrl.text = v.toStringAsFixed(0);
                      _weightCtrl.selection = TextSelection.collapsed(
                        offset: _weightCtrl.text.length,
                      );
                    });
                  },
                ),
                const SizedBox(height: HoomiSpacing.xs),
                TextFormField(
                  controller: _weightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,1}'),
                    ),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'New weight remaining (g)',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return l10n.printingWeightAdjustValidationRequired;
                    }
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed < 0) {
                      return l10n.printingWeightAdjustValidationPositive;
                    }
                    if (parsed > weightTotal) {
                      return l10n.printingWeightAdjustValidationCap(
                        totalStr,
                        usedStr,
                        totalStr,
                      );
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _showAdvanced = !_showAdvanced),
                  icon: Icon(
                    _showAdvanced ? Icons.expand_less : Icons.expand_more,
                  ),
                  label: const Text('Advanced'),
                ),
                if (_showAdvanced) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  TextFormField(
                    controller: _deltaCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Delta from current (g)',
                      helperText:
                          'Negative = consumed more since last weigh-in',
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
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
                        onPressed: (_submitting || !_primaryValid)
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
