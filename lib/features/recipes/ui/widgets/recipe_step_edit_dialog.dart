import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';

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
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _titleFocus = FocusNode();

  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late final TextEditingController _durationController;
  late final List<TextEditingController> _subStepControllers;

  bool _uploading = false;
  bool _submitting = false;
  bool _instructionsMissing = false;
  bool _mutationFailed = false;

  bool get _isEdit => widget.initial != null;
  bool get _canAddMore => !_isEdit && widget.onCreate != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initial?.title ?? '');
    _bodyController = TextEditingController(text: widget.initial?.body ?? '');
    _durationController = TextEditingController(
      text: widget.initial != null && widget.initial!.durationMinutes > 0
          ? widget.initial!.durationMinutes.toString()
          : '',
    );
    _subStepControllers = [
      for (final subStep in widget.initial?.subSteps ?? const <SubStepData>[])
        TextEditingController(text: subStep.text),
    ];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _durationController.dispose();
    for (final controller in _subStepControllers) {
      controller.dispose();
    }
    _titleFocus.dispose();
    super.dispose();
  }

  void _addSubStep() {
    setState(() {
      _subStepControllers.add(TextEditingController());
      _instructionsMissing = false;
    });
  }

  void _removeSubStep(int index) {
    setState(() {
      _subStepControllers.removeAt(index).dispose();
      _instructionsMissing = !_hasInstructionContent();
    });
  }

  void _resetForNext() {
    _titleController.clear();
    _bodyController.clear();
    _durationController.clear();
    for (final controller in _subStepControllers) {
      controller.dispose();
    }
    _subStepControllers.clear();
    setState(() {
      _instructionsMissing = false;
      _mutationFailed = false;
    });
    _titleFocus.requestFocus();
  }

  bool _hasInstructionContent() {
    return _bodyController.text.trim().isNotEmpty ||
        _subStepControllers.any(
              (controller) => controller.text.trim().isNotEmpty,
        );
  }

  bool _validateInstructions() {
    final valid = _hasInstructionContent();
    if (_instructionsMissing != !valid) {
      setState(() => _instructionsMissing = !valid);
    }
    return valid;
  }

  bool _validate() {
    final fieldsValid = _formKey.currentState?.validate() ?? false;
    final instructionsValid = _validateInstructions();
    return fieldsValid && instructionsValid;
  }

  List<SubStepData>? _buildSubSteps() {
    final values = _subStepControllers
        .map((controller) => controller.text.trim())
        .where((value) => value.isNotEmpty)
        .toList(growable: false);
    if (values.isEmpty) return null;
    return [
      for (var index = 0; index < values.length; index++)
        SubStepData(
          text: values[index],
          durationMinutes: 0,
          position: index,
        ),
    ];
  }


  int? _parseDuration() {
    final raw = _durationController.text.trim();
    if (raw.isEmpty) return null;
    try {
      final parsed = NumberFormat.decimalPattern(
        Localizations.localeOf(context).toLanguageTag(),
      ).parse(raw);
      if (parsed != parsed.roundToDouble()) return null;
      return parsed.toInt();
    } on FormatException {
      return int.tryParse(raw);
    }
  }

  RecipeStepCreate _buildCreate() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    final duration = _durationController.text.trim();
    return RecipeStepCreate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: duration.isEmpty ? null : _parseDuration(),
      subSteps: _buildSubSteps(),
    );
  }

  RecipeStepUpdate _buildUpdate() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    final duration = _durationController.text.trim();
    return RecipeStepUpdate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: duration.isEmpty ? null : _parseDuration(),
      subSteps: _buildSubSteps(),
    );
  }

  Future<void> _uploadPhoto() async {
    final initial = widget.initial;
    if (initial == null || _uploading) return;

    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;

    setState(() => _uploading = true);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: file.name),
      });
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .uploadStepPhoto(initial.id, formData);
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeStepPhotoUploadSuccess)),
        );
    } catch (_) {
      if (!mounted) return;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.recipeStepPhotoUploadFailed)),
        );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _save() async {
    if (_submitting || !_validate()) return;
    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });

    try {
      final succeeded = await _performSave();
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = !succeeded;
      });
      if (succeeded) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = true;
      });
    }
  }

  Future<bool> _performSave() async {
    if (!_isEdit) {
      final payload = _buildCreate();
      final onCreate = widget.onCreate;
      if (onCreate != null) return onCreate(payload);
      await ref
          .read(recipeDetailControllerProvider(widget.recipeId).notifier)
          .createStep(payload);
      return true;
    }

    final payload = _buildUpdate();
    final onUpdate = widget.onUpdate;
    if (onUpdate != null) return onUpdate(payload);
    await ref
        .read(recipeDetailControllerProvider(widget.recipeId).notifier)
        .updateStep(widget.initial!.id, payload);
    return true;
  }

  Future<void> _saveAndAddMore() async {
    final onCreate = widget.onCreate;
    if (onCreate == null || _submitting || !_validate()) return;

    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });
    try {
      final succeeded = await onCreate(_buildCreate());
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = !succeeded;
      });
      if (succeeded) _resetForNext();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;

    return AlertDialog(
      title: Text(
        _isEdit ? l10n.recipeStepEditTitle : l10n.recipeStepAddTitle,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      contentPadding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.sm,
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 680, maxHeight: maxHeight),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _titleController,
                  focusNode: _titleFocus,
                  autofocus: !_isEdit,
                  enabled: !_submitting,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.recipeStepTitleLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _bodyController,
                  enabled: !_submitting,
                  minLines: 3,
                  maxLines: 8,
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(
                    labelText: l10n.recipeStepInstructionsLabel,
                    helperText: l10n.recipeStepInstructionsHelp,
                  ),
                  onChanged: (_) {
                    if (_instructionsMissing) _validateInstructions();
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _durationController,
                  enabled: !_submitting,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: l10n.recipeStepDurationLabel,
                  ),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) return null;
                    final duration = _parseDuration();
                    if (duration == null || duration < 0) {
                      return l10n.recipeStepDurationInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.recipeStepSubStepsTitle,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onPrimary),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _submitting ? null : _addSubStep,
                      icon: const Icon(Icons.add_rounded),
                      label: Text(l10n.recipeStepAddSubStep),
                    ),
                  ],
                ),
                for (var index = 0;
                index < _subStepControllers.length;
                index++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _subStepControllers[index],
                            enabled: !_submitting,
                            textInputAction: index ==
                                _subStepControllers.length - 1
                                ? TextInputAction.done
                                : TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: l10n.recipeStepSubStepNumber(
                                index + 1,
                              ),
                            ),
                            onChanged: (_) {
                              if (_instructionsMissing) _validateInstructions();
                            },
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.recipeStepRemoveSubStep(index + 1),
                          onPressed: _submitting
                              ? null
                              : () => _removeSubStep(index),
                          icon: Icon(
                            Icons.remove_circle_outline_rounded,
                            color: colors.danger,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (_instructionsMissing)
                  _StepMessage(
                    message: l10n.recipeStepEditProvideInstructions,
                    color: colors.danger,
                  ),
                if (_isEdit) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  if (widget.initial!.imagePath.isNotEmpty)
                    _StepMessage(
                      message: l10n.recipeStepPhotoAttached,
                      color: colors.info,
                      icon: Icons.image_outlined,
                    ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: _uploading || _submitting
                          ? null
                          : _uploadPhoto,
                      icon: _uploading
                          ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : const Icon(Icons.upload_outlined),
                      label: Text(l10n.recipeStepUploadPhoto),
                    ),
                  ),
                ],
                if (_mutationFailed) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  _StepMessage(
                    message: l10n.recipeStepSaveFailed,
                    color: colors.danger,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.pop(context, false),
          child: Text(l10n.recipeStepEditCancel),
        ),
        if (_canAddMore)
          TextButton(
            onPressed: _submitting ? null : _saveAndAddMore,
            child: Text(l10n.recipeStepEditSaveAndAddAnother),
          ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: _submitting
              ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : Text(_isEdit ? l10n.recipeStepSave : l10n.recipeStepAdd),
        ),
      ],
    );
  }
}

class _StepMessage extends StatelessWidget {
  const _StepMessage({
    required this.message,
    required this.color,
    this.icon = Icons.error_outline_rounded,
  });

  final String message;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}