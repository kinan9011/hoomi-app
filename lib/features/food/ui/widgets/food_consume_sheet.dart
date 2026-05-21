import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/food_detail_controller.dart';
import '../../models/food_models.dart';

class FoodConsumeSheet extends ConsumerStatefulWidget {
  const FoodConsumeSheet({
    super.key,
    required this.itemId,
    required this.batchId,
    required this.availableQty,
    required this.unitName,
  });

  final String itemId;
  final String batchId;
  final num availableQty;
  final String unitName;

  @override
  ConsumerState<FoodConsumeSheet> createState() => _FoodConsumeSheetState();
}

class _FoodConsumeSheetState extends ConsumerState<FoodConsumeSheet> {
  late final TextEditingController _qtyCtrl;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    final qty = num.tryParse(_qtyCtrl.text);
    if (qty == null || qty <= 0 || qty > widget.availableQty) {
      setState(
        () => _validationError =
            l10n.foodConsumeValidationError(widget.availableQty),
      );
      return false;
    }
    setState(() => _validationError = null);
    return true;
  }

  Future<void> _submit() async {
    if (!_validate()) return;
    final controller =
        ref.read(foodDetailControllerProvider(widget.itemId).notifier);
    await controller.consumeItem(
      ConsumeRequest(quantity: num.parse(_qtyCtrl.text)),
    );
    if (!mounted) return;
    final state = ref.read(foodDetailControllerProvider(widget.itemId));
    final l10n = AppLocalizations.of(context)!;
    if (state.consumeStatus == FoodMutationStatus.success) {
      // PITFALL-02: always clear feedback before closing
      controller.clearConsumeFeedback();
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodConsumeSuccess)));
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodConsumeError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    final state = ref.watch(foodDetailControllerProvider(widget.itemId));
    final isSubmitting =
        state.consumeStatus == FoodMutationStatus.submitting;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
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
            Text(l10n.foodConsumeTitle, style: textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              '${l10n.foodBatchNumberLabel}: ${widget.batchId} | '
              '${widget.availableQty} ${widget.unitName} available',
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            TextField(
              controller: _qtyCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.foodConsumeQuantityLabel,
                errorText: _validationError,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.foodConsumeCancel),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.danger,
                    ),
                    onPressed: isSubmitting ? null : _submit,
                    child: isSubmitting
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.accentInk,
                            ),
                          )
                        : Text(l10n.foodConsumeCta),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
