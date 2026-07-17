import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/recipe_models.dart';

class RecipeIngredientEditDialog extends StatefulWidget {
  const RecipeIngredientEditDialog({super.key, this.initial});

  final RecipeIngredientOut? initial;

  @override
  State<RecipeIngredientEditDialog> createState() =>
      _RecipeIngredientEditDialogState();
}

class _RecipeIngredientEditDialogState
    extends State<RecipeIngredientEditDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _unitCtrl;
  late bool _optional;

  @override
  void initState() {
    super.initState();
    final init = widget.initial;
    _nameCtrl = TextEditingController(text: init?.name ?? '');
    _qtyCtrl = TextEditingController(
      text: init != null && init.quantity > 0 ? init.quantity.toString() : '',
    );
    _unitCtrl = TextEditingController(text: init?.unit ?? '');
    _optional = init?.optional ?? false;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) return;
    final qty = num.tryParse(_qtyCtrl.text.trim());
    final unit = _unitCtrl.text.trim();
    if (widget.initial == null) {
      Navigator.pop(
        context,
        RecipeIngredientCreate(
          name: name,
          quantity: qty ?? 1,
          unit: unit,
          optional: _optional,
        ),
      );
    } else {
      Navigator.pop(
        context,
        RecipeIngredientUpdate(
          name: name,
          quantity: qty ?? widget.initial!.quantity,
          unit: unit,
          optional: _optional,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initial != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Ingredient' : 'Add Ingredient'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Name *'),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _qtyCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Quantity'),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextField(
                  controller: _unitCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Unit (g, ml, cup…)',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          CheckboxListTile(
            value: _optional,
            onChanged: (v) => setState(() => _optional = v ?? false),
            title: const Text('Optional'),
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: Text(isEdit ? 'Save' : 'Add')),
      ],
    );
  }
}

/// Shows the ingredient add/edit dialog. Returns the create/update payload
/// the caller should send to the recipe detail controller, or null on cancel.
Future<Object?> showRecipeIngredientEditDialog(
  BuildContext context, {
  RecipeIngredientOut? initial,
}) {
  return showDialog<Object?>(
    context: context,
    builder: (_) => RecipeIngredientEditDialog(initial: initial),
  );
}