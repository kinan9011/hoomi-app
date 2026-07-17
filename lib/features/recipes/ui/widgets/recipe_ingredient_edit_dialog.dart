import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/recipe_models.dart';

class RecipeIngredientEditDialog extends StatefulWidget {
  const RecipeIngredientEditDialog({
    super.key,
    this.initial,
    this.onCreate,
  });

  final RecipeIngredientOut? initial;

  /// Called when the user taps "Save & add another" or "Save" (in add mode).
  /// Must perform the network mutation and return `true` on success so the
  /// dialog can reset (add-more) or close (single save). Ignored in edit mode.
  final Future<bool> Function(RecipeIngredientCreate payload)? onCreate;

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
  bool _submitting = false;
  final FocusNode _nameFocus = FocusNode();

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
    _nameFocus.dispose();
    super.dispose();
  }

  bool _validate() => _nameCtrl.text.trim().isNotEmpty;

  RecipeIngredientCreate _buildCreate() {
    final name = _nameCtrl.text.trim();
    final qty = num.tryParse(_qtyCtrl.text.trim());
    final unit = _unitCtrl.text.trim();
    return RecipeIngredientCreate(
      name: name,
      quantity: qty ?? 1,
      unit: unit,
      optional: _optional,
    );
  }

  RecipeIngredientUpdate _buildUpdate() {
    final name = _nameCtrl.text.trim();
    final qty = num.tryParse(_qtyCtrl.text.trim());
    final unit = _unitCtrl.text.trim();
    return RecipeIngredientUpdate(
      name: name,
      quantity: qty ?? widget.initial!.quantity,
      unit: unit,
      optional: _optional,
    );
  }

  void _resetForNext() {
    _nameCtrl.clear();
    _qtyCtrl.clear();
    _unitCtrl.clear();
    setState(() => _optional = false);
    _nameFocus.requestFocus();
  }

  Future<void> _save() async {
    if (!_validate() || _submitting) return;
    if (widget.initial != null) {
      Navigator.pop(context, _buildUpdate());
      return;
    }
    final onCreate = widget.onCreate;
    if (onCreate == null) {
      Navigator.pop(context, _buildCreate());
      return;
    }
    setState(() => _submitting = true);
    final ok = await onCreate(_buildCreate());
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) Navigator.pop(context, true);
  }

  Future<void> _saveAndAddMore() async {
    final onCreate = widget.onCreate;
    if (onCreate == null) return;
    if (!_validate() || _submitting) return;
    setState(() => _submitting = true);
    final ok = await onCreate(_buildCreate());
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) _resetForNext();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initial != null;
    final canAddMore = !isEdit && widget.onCreate != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Ingredient' : 'Add Ingredient'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            focusNode: _nameFocus,
            autofocus: true,
            onSubmitted: (_) => _save(),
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
          onPressed: _submitting ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        if (canAddMore)
          TextButton(
            onPressed: _submitting ? null : _saveAndAddMore,
            child: const Text('Save & add another'),
          ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: Text(isEdit ? 'Save' : (_submitting ? 'Adding…' : 'Add')),
        ),
      ],
    );
  }
}

/// Shows the ingredient add/edit dialog.
///
/// - **Add mode with [onCreate]:** the dialog performs the mutation itself;
///   returns `true` if the user finished a single save, `false` on cancel.
///   "Save & add another" stays open and resets for the next entry.
/// - **Add mode without [onCreate]:** returns the payload (or null) — legacy
///   behavior so callers without controller access still work.
/// - **Edit mode:** returns the [RecipeIngredientUpdate] (or null).
Future<Object?> showRecipeIngredientEditDialog(
  BuildContext context, {
  RecipeIngredientOut? initial,
  Future<bool> Function(RecipeIngredientCreate payload)? onCreate,
}) {
  return showDialog<Object?>(
    context: context,
    builder: (_) =>
        RecipeIngredientEditDialog(initial: initial, onCreate: onCreate),
  );
}
