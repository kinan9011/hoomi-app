import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/recipe_models.dart';

class RecipeCreateForm extends ConsumerStatefulWidget {
  const RecipeCreateForm({
    super.key,
    required this.onSave,
  });

  final Future<void> Function(RecipeCreate create) onSave;

  @override
  RecipeCreateFormState createState() => RecipeCreateFormState();
}

class RecipeCreateFormState extends ConsumerState<RecipeCreateForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _prepTimeCtrl;
  late final TextEditingController _cookTimeCtrl;
  late final TextEditingController _servingsCtrl;
  late final TextEditingController _notesCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _prepTimeCtrl = TextEditingController();
    _cookTimeCtrl = TextEditingController();
    _servingsCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _prepTimeCtrl.dispose();
    _cookTimeCtrl.dispose();
    _servingsCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void prefill(RecipeOut detail) {
    _nameCtrl.text = detail.name;
    _descCtrl.text = detail.description;
    _prepTimeCtrl.text = detail.prepTime > 0 ? '${detail.prepTime}' : '';
    _cookTimeCtrl.text = detail.cookTime > 0 ? '${detail.cookTime}' : '';
    _servingsCtrl.text = detail.servings > 0 ? '${detail.servings}' : '';
    if (detail.notes != null) _notesCtrl.text = detail.notes!;
  }

  Future<void> submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final create = RecipeCreate(
      name: _nameCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty
          ? null
          : _descCtrl.text.trim(),
      servings: int.tryParse(_servingsCtrl.text),
      prepTime: int.tryParse(_prepTimeCtrl.text),
      cookTime: int.tryParse(_cookTimeCtrl.text),
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
    );

    await widget.onSave(create);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final fieldDecoration = InputDecoration(
      filled: true,
      fillColor: colors.surfaceAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        borderSide: BorderSide.none,
      ),
    );

    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: fieldDecoration.copyWith(labelText: 'Name'),
              validator: (v) =>
                  (v?.trim().isEmpty ?? true) ? 'Name is required' : null,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _descCtrl,
              decoration: fieldDecoration.copyWith(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _prepTimeCtrl,
              decoration:
                  fieldDecoration.copyWith(labelText: 'Prep time (minutes)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _cookTimeCtrl,
              decoration:
                  fieldDecoration.copyWith(labelText: 'Cook time (minutes)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _servingsCtrl,
              decoration: fieldDecoration.copyWith(labelText: 'Servings'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _notesCtrl,
              decoration: fieldDecoration.copyWith(labelText: 'Notes'),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
