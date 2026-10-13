import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import 'supplies_formatters.dart';
import '../../../../core/widgets/one_ui.dart';

/// Returns the restock quantity chosen by the user, or null if cancelled.
///
/// The public class name is retained for compatibility, while the interaction
/// follows the One UI bottom-action-dialog placement rule.
class SupplyRestockDialog extends StatefulWidget {
  const SupplyRestockDialog({super.key, required this.itemName});

  final String itemName;

  static Future<num?> show(BuildContext context, {required String itemName}) {
    return showModalBottomSheet<num>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => SupplyRestockDialog(itemName: itemName),
    );
  }

  @override
  State<SupplyRestockDialog> createState() => _SupplyRestockDialogState();
}

class _SupplyRestockDialogState extends State<SupplyRestockDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.text.isEmpty) {
      _controller.text = formatSupplyQuantity(context, 1);
      _controller.selection = TextSelection.collapsed(
        offset: _controller.text.length,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;
    final quantity = parseSupplyQuantity(context, _controller.text);
    if (quantity != null) {
      Navigator.of(context).pop(quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return AnimatedPadding(
      duration: HoomiOneUi.motionDuration(
        context,
        const Duration(milliseconds: 180),
      ),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiOneUi.minimumSideMargin,
          8,
          HoomiOneUi.minimumSideMargin,
          HoomiOneUi.sectionSpacing,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.pantrySuppliesRestockDialogTitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontFamily: 'Roboto',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.itemName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: HoomiOneUi.body(context)?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiOneUi.sectionSpacing),
              TextFormField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.done,
                // Supplies quantities are whole numbers on the backend.
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchQtyLabel,
                ),
                validator: (value) {
                  final quantity = parseSupplyQuantity(context, value ?? '');
                  if (quantity == null || quantity <= 0 || !quantity.isFinite) {
                    return l10n.pantryBatchQtyMustBePositive;
                  }
                  if (quantity != quantity.truncate()) {
                    return l10n.foodQuantityWholeNumber;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.commonCancel),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: _submit,
                    child: Text(l10n.suppliesRestockAction),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
