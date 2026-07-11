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
Future<bool> showRecipeStepEditDialog({
  required BuildContext context,
  required String recipeId,
  RecipeStepOut? initial,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => RecipeStepEditDialog(recipeId: recipeId, initial: initial),
  );
  return result == true;
}

class RecipeStepEditDialog extends ConsumerStatefulWidget {
  const RecipeStepEditDialog({
    super.key,
    required this.recipeId,
    this.initial,
  });

  final String recipeId;
  final RecipeStepOut? initial;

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

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final body = _bodyCtrl.text.trim();
    final duration = int.tryParse(_durationCtrl.text.trim());
    final subs = _subStepCtrls
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (body.isEmpty && subs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Provide instructions or sub-steps')),
      );
      return;
    }

    final subStepPayload = subs.isEmpty
        ? null
        : [
            for (var i = 0; i < subs.length; i++)
              SubStepData(text: subs[i], durationMinutes: 0, position: i),
          ];

    final controller =
        ref.read(recipeDetailControllerProvider(widget.recipeId).notifier);

    if (widget.initial == null) {
      await controller.createStep(RecipeStepCreate(
        title: title.isEmpty ? null : title,
        body: body.isEmpty ? null : body,
        durationMinutes: duration,
        subSteps: subStepPayload,
      ));
    } else {
      await controller.updateStep(
        widget.initial!.id,
        RecipeStepUpdate(
          title: title.isEmpty ? null : title,
          body: body.isEmpty ? null : body,
          durationMinutes: duration,
          subSteps: subStepPayload,
        ),
      );
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isEdit = widget.initial != null;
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
                decoration: const InputDecoration(
                  labelText: 'Duration (min)',
                ),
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
                        icon: Icon(Icons.remove_circle_outline,
                            color: colors.danger),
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
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
