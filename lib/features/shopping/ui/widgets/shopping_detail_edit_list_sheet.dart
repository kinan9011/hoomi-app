import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_list_store_color_fields.dart';
import 'shopping_ui_helpers.dart';

/// Rename a list and change its description / budget.
/// Pops `true` after a successful save.
class ShoppingDetailEditListSheet extends ConsumerStatefulWidget {
  const ShoppingDetailEditListSheet({super.key, required this.list});

  final ShoppingListOut list;

  @override
  ConsumerState<ShoppingDetailEditListSheet> createState() =>
      _ShoppingDetailEditListSheetState();
}

class _ShoppingDetailEditListSheetState
    extends ConsumerState<ShoppingDetailEditListSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _budgetController;
  bool _submitting = false;
  late String _storeId;
  late String _color;

  @override
  void initState() {
    super.initState();
    final list = widget.list;
    _nameController = TextEditingController(text: list.name);
    _descriptionController = TextEditingController(text: list.description);
    _budgetController = TextEditingController(
      text: list.budget > 0 ? (list.budget / 100).toStringAsFixed(2) : '',
    );
    _storeId = list.storeId ?? '';
    _color = list.color;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;
    final budgetRaw = _budgetController.text.trim();
    final budget = budgetRaw.isEmpty
        ? 0
        : parseShoppingMajorAmountToMinorUnits(
                budgetRaw,
                Localizations.localeOf(context),
              ) ??
              0;

    setState(() => _submitting = true);
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.list.id).notifier)
          .updateList(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            budget: budget,
            storeId: _storeId == (widget.list.storeId ?? '') ? null : _storeId,
            color: _color == widget.list.color ? null : _color,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingListUpdateFailure)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.shoppingEditListAction,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  TextFormField(
                    controller: _nameController,
                    autofocus: true,
                    enabled: !_submitting,
                    maxLength: 255,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.shoppingListNameLabel,
                      hintText: l10n.shoppingListNameHint,
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? l10n.shoppingListNameRequired
                        : null,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _descriptionController,
                    enabled: !_submitting,
                    minLines: 1,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: l10n.shoppingDescriptionOptionalLabel,
                      hintText: l10n.shoppingDescriptionHint,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  ShoppingListStoreColorFields(
                    storeId: _storeId,
                    color: _color,
                    enabled: !_submitting,
                    onStoreChanged: (v) => setState(() => _storeId = v),
                    onColorChanged: (v) => setState(() => _color = v),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _budgetController,
                    enabled: !_submitting,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: l10n.shoppingBudgetOptionalLabel,
                      helperText: l10n.shoppingMoneyInputHelper,
                    ),
                    validator: (value) {
                      final raw = value?.trim() ?? '';
                      if (raw.isEmpty) return null;
                      final parsed = parseShoppingMajorAmountToMinorUnits(
                        raw,
                        Localizations.localeOf(context),
                      );
                      if (parsed == null) return l10n.shoppingBudgetInvalid;
                      if (parsed < 0) return l10n.shoppingBudgetNonNegative;
                      return null;
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  OverflowBar(
                    alignment: MainAxisAlignment.end,
                    spacing: HoomiSpacing.sm,
                    overflowSpacing: HoomiSpacing.sm,
                    children: [
                      OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: Text(l10n.shoppingDismiss),
                      ),
                      FilledButton.icon(
                        onPressed: _submitting ? null : _submit,
                        icon: _submitting
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(l10n.shoppingSave),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
