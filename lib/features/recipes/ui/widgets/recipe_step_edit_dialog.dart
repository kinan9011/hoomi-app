import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';

/// Shows the step edit/create dialog. Returns true on save, false on cancel.
///
/// In add mode, if [onCreate] is provided the dialog performs the mutation
/// itself (so "Save & add another" can reset without popping). In edit mode
/// the dialog also performs the mutation when [onUpdate] is provided.
Future<bool> showRecipeStepEditDialog({
  required BuildContext context,
  required String recipeId,
  RecipeStepOut? initial,
  Future<bool> Function(RecipeStepCreate payload)? onCreate,
  Future<bool> Function(RecipeStepUpdate payload)? onUpdate,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => RecipeStepEditDialog(
      recipeId: recipeId,
      initial: initial,
      onCreate: onCreate,
      onUpdate: onUpdate,
    ),
  );
  return result == true;
}

class RecipeStepEditDialog extends ConsumerStatefulWidget {
  const RecipeStepEditDialog({
    super.key,
    required this.recipeId,
    this.initial,
    this.onCreate,
    this.onUpdate,
  });

  final String recipeId;
  final RecipeStepOut? initial;
  final Future<bool> Function(RecipeStepCreate payload)? onCreate;
  final Future<bool> Function(RecipeStepUpdate payload)? onUpdate;

  @override
  ConsumerState<RecipeStepEditDialog> createState() =>
      _RecipeStepEditDialogState();
}

class _RecipeStepEditDialogState extends ConsumerState<RecipeStepEditDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _bodyCtrl;
  late final TextEditingController _durationCtrl;
  late final List<TextEditingController> _subStepCtrls;
  bool _uploading = false;
  bool _submitting = false;
  final FocusNode _titleFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initial?.title ?? '');
    _bodyCtrl = TextEditingController(text: widget.initial?.body ?? '');
    _durationCtrl = TextEditingController(
      text: widget.initial != null && widget.initial!.durationMinutes > 0
          ? widget.initial!.durationMinutes.toString()
          : '',
    );
    _subStepCtrls = [
      for (final s in widget.initial?.subSteps ?? const <SubStepData>[])
        TextEditingController(text: s.text),
    ];
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    _durationCtrl.dispose();
    for (final c in _subStepCtrls) {
      c.dispose();
    }
    _titleFocus.dispose();
    super.dispose();
  }

  void _addSubStep() {
    setState(() => _subStepCtrls.add(TextEditingController()));
  }

  void _removeSubStep(int index) {
    setState(() {
      _subStepCtrls.removeAt(index).dispose();
    });
  }

  void _resetForNext() {
    _titleCtrl.clear();
    _bodyCtrl.clear();
    _durationCtrl.clear();
    for (final c in _subStepCtrls) {
      c.dispose();
    }
    _subStepCtrls.clear();
    setState(() {});
    _titleFocus.requestFocus();
  }

  Future<void> _uploadPhoto() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    setState(() => _uploading = true);
    try {
      final bytes = await file.readAsBytes();
      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: file.name),
      });
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .uploadStepPhoto(widget.initial!.id, formData);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  RecipeStepCreate? _buildCreate() {
    final title = _titleCtrl.text.trim();
    final body = _bodyCtrl.text.trim();
    final duration = int.tryParse(_durationCtrl.text.trim());
    final subs = _subStepCtrls
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (body.isEmpty && subs.isEmpty) return null;
    final subStepPayload = subs.isEmpty
        ? null
        : [
            for (var i = 0; i < subs.length; i++)
              SubStepData(text: subs[i], durationMinutes: 0, position: i),
          ];
    return RecipeStepCreate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: duration,
      subSteps: subStepPayload,
    );
  }

  RecipeStepUpdate? _buildUpdate() {
    final title = _titleCtrl.text.trim();
    final body = _bodyCtrl.text.trim();
    final duration = int.tryParse(_durationCtrl.text.trim());
    final subs = _subStepCtrls
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (body.isEmpty && subs.isEmpty) return null;
    final subStepPayload = subs.isEmpty
        ? null
        : [
            for (var i = 0; i < subs.length; i++)
              SubStepData(text: subs[i], durationMinutes: 0, position: i),
          ];
    return RecipeStepUpdate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: duration,
      subSteps: subStepPayload,
    );
  }

  Future<void> _save() async {
    if (_submitting) return;
    if (widget.initial == null) {
      final create = _buildCreate();
      if (create == null) {
        _showValidationError();
        return;
      }
      final onCreate = widget.onCreate;
      if (onCreate == null) {
        // ponytail: legacy path — caller without controller wiring.
        final controller = ref.read(
          recipeDetailControllerProvider(widget.recipeId).notifier,
        );
        await controller.createStep(create);
        if (!mounted) return;
        Navigator.pop(context, true);
        return;
      }
      setState(() => _submitting = true);
      final ok = await onCreate(create);
      if (!mounted) return;
      setState(() => _submitting = false);
      if (ok) Navigator.pop(context, true);
    } else {
      final update = _buildUpdate();
      if (update == null) {
        _showValidationError();
        return;
      }
      final onUpdate = widget.onUpdate;
      if (onUpdate == null) {
        final controller = ref.read(
          recipeDetailControllerProvider(widget.recipeId).notifier,
        );
        await controller.updateStep(widget.initial!.id, update);
        if (!mounted) return;
        Navigator.pop(context, true);
        return;
      }
      setState(() => _submitting = true);
      final ok = await onUpdate(update);
      if (!mounted) return;
      setState(() => _submitting = false);
      if (ok) Navigator.pop(context, true);
    }
  }

  Future<void> _saveAndAddMore() async {
    final onCreate = widget.onCreate;
    if (onCreate == null || _submitting) return;
    final create = _buildCreate();
    if (create == null) {
      _showValidationError();
      return;
    }
    setState(() => _submitting = true);
    final ok = await onCreate(create);
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) _resetForNext();
  }

  void _showValidationError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Provide instructions or sub-steps')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isEdit = widget.initial != null;
    final canAddMore = !isEdit && widget.onCreate != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Step' : 'Add Step'),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleCtrl,
                focusNode: _titleFocus,
                autofocus: !isEdit,
                decoration: const InputDecoration(
                  labelText: 'Title (optional)',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: _bodyCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Instructions (optional if sub-steps)',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: _durationCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Duration (min)'),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Sub-steps',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              for (var i = 0; i < _subStepCtrls.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _subStepCtrls[i],
                          decoration: InputDecoration(
                            labelText: l10n.recipeStepSubStepHint,
                            isDense: true,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.remove_circle_outline,
                          color: colors.danger,
                        ),
                        onPressed: () => _removeSubStep(i),
                      ),
                    ],
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _addSubStep,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.recipeStepAddSubStep),
                ),
              ),
              if (isEdit && widget.initial!.imagePath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                  child: Row(
                    children: [
                      const Icon(Icons.image_outlined),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Text(
                          'Step photo attached',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              if (isEdit)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _uploading ? null : _uploadPhoto,
                    icon: _uploading
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.upload_outlined),
                    label: Text(l10n.recipeStepUploadPhoto),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.pop(context, false),
          child: Text(AppLocalizations.of(context)!.recipeStepEditCancel),
        ),
        if (canAddMore)
          TextButton(
            onPressed: _submitting ? null : _saveAndAddMore,
            child: Text(AppLocalizations.of(context)!.recipeStepEditSaveAndAddAnother),
          ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: Text(
            _submitting
                ? 'Saving…'
                : (isEdit ? 'Save' : 'Add'),
          ),
        ),
      ],
    );
  }
}
