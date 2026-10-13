import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/recipe_detail_controller.dart';
import '../../models/recipe_models.dart';
import 'recipe_form_kit.dart';

/// Opens the step form as a bottom sheet on phones or a dialog on wider
/// screens. Resolves to `true` when a step was saved.
Future<bool> showRecipeStepEditDialog({
  required BuildContext context,
  required String recipeId,
  RecipeStepOut? initial,
  Future<bool> Function(RecipeStepCreate payload)? onCreate,
  Future<bool> Function(RecipeStepUpdate payload)? onUpdate,
}) async {
  final result = await showRecipeFormModal<bool>(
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

/// One editable sub-step. Keeps the original duration so editing a step
/// does not wipe sub-step timings set elsewhere (e.g. on the web).
class _SubStepDraft {
  _SubStepDraft({String text = '', this.durationMinutes = 0})
    : controller = TextEditingController(text: text);

  final TextEditingController controller;
  final int durationMinutes;
}

class _RecipeStepEditDialogState extends ConsumerState<RecipeStepEditDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _titleFocus = FocusNode();

  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late final TextEditingController _durationController;
  late final List<_SubStepDraft> _subSteps;

  bool _uploading = false;
  bool _submitting = false;
  bool _instructionsMissing = false;
  bool _mutationFailed = false;
  bool _dirty = false;

  late String _initialSignature;

  bool get _isEdit => widget.initial != null;
  bool get _canAddMore => !_isEdit && widget.onCreate != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _titleController = TextEditingController(text: initial?.title ?? '');
    _bodyController = TextEditingController(text: initial?.body ?? '');
    _durationController = TextEditingController(
      text: initial != null && initial.durationMinutes > 0
          ? initial.durationMinutes.toString()
          : '',
    );
    final subSteps = [...?initial?.subSteps]
      ..sort((a, b) => a.position.compareTo(b.position));
    _subSteps = [
      for (final subStep in subSteps)
        _SubStepDraft(
          text: subStep.text,
          durationMinutes: subStep.durationMinutes,
        ),
    ];
    for (final controller in [
      _titleController,
      _bodyController,
      _durationController,
      for (final draft in _subSteps) draft.controller,
    ]) {
      controller.addListener(_onFieldChanged);
    }
    _initialSignature = _signature();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _durationController.dispose();
    for (final draft in _subSteps) {
      draft.controller.dispose();
    }
    _titleFocus.dispose();
    super.dispose();
  }

  String _signature() => [
    _titleController.text.trim(),
    _bodyController.text.trim(),
    _durationController.text.trim(),
    for (final draft in _subSteps) draft.controller.text.trim(),
  ].join('\u0000');

  void _onFieldChanged() {
    final dirty = _signature() != _initialSignature;
    if (dirty != _dirty && mounted) setState(() => _dirty = dirty);
  }

  void _addSubStep() {
    final draft = _SubStepDraft();
    draft.controller.addListener(_onFieldChanged);
    setState(() {
      _subSteps.add(draft);
      _instructionsMissing = false;
    });
    _onFieldChanged();
  }

  void _removeSubStep(int index) {
    setState(() {
      _subSteps.removeAt(index).controller.dispose();
      if (_instructionsMissing) {
        _instructionsMissing = !_hasInstructionContent();
      }
    });
    _onFieldChanged();
  }

  void _resetForNext() {
    _titleController.clear();
    _bodyController.clear();
    _durationController.clear();
    for (final draft in _subSteps) {
      draft.controller.dispose();
    }
    _subSteps.clear();
    setState(() {
      _instructionsMissing = false;
      _mutationFailed = false;
      _initialSignature = _signature();
      _dirty = false;
    });
    _titleFocus.requestFocus();
  }

  bool _hasInstructionContent() {
    return _bodyController.text.trim().isNotEmpty ||
        _subSteps.any((draft) => draft.controller.text.trim().isNotEmpty);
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
    final drafts = _subSteps
        .where((draft) => draft.controller.text.trim().isNotEmpty)
        .toList(growable: false);
    if (drafts.isEmpty) return null;
    return [
      for (var index = 0; index < drafts.length; index++)
        SubStepData(
          text: drafts[index].controller.text.trim(),
          durationMinutes: drafts[index].durationMinutes,
          position: index,
        ),
    ];
  }

  int? _parseDuration() => parseRecipeInteger(
    _durationController.text,
    Localizations.localeOf(context),
  );

  RecipeStepCreate _buildCreate() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    return RecipeStepCreate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: _parseDuration(),
      subSteps: _buildSubSteps(),
    );
  }

  RecipeStepUpdate _buildUpdate() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    return RecipeStepUpdate(
      title: title.isEmpty ? null : title,
      body: body.isEmpty ? null : body,
      durationMinutes: _parseDuration(),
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
      final notifier = ref.read(
        recipeDetailControllerProvider(widget.recipeId).notifier,
      );
      await notifier.uploadStepPhoto(initial.id, formData);
      if (!mounted) return;
      final ok =
          ref
              .read(recipeDetailControllerProvider(widget.recipeId))
              .stepStatus !=
          RecipeMutationStatus.failure;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              ok
                  ? l10n.recipeStepPhotoUploadSuccess
                  : l10n.recipeStepPhotoUploadFailed,
            ),
          ),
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

  Future<void> _save({bool addAnother = false}) async {
    if (_submitting || !_validate()) return;
    if (addAnother && widget.onCreate == null) return;
    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });

    var succeeded = false;
    try {
      succeeded = await _performSave();
    } catch (_) {
      succeeded = false;
    }
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _mutationFailed = !succeeded;
    });
    if (!succeeded) return;
    if (addAnother) {
      _resetForNext();
    } else {
      Navigator.pop(context, true);
    }
  }

  Future<bool> _performSave() async {
    final notifier = ref.read(
      recipeDetailControllerProvider(widget.recipeId).notifier,
    );
    bool succeededPerController() =>
        ref.read(recipeDetailControllerProvider(widget.recipeId)).stepStatus !=
        RecipeMutationStatus.failure;

    if (!_isEdit) {
      final payload = _buildCreate();
      final onCreate = widget.onCreate;
      if (onCreate != null) return onCreate(payload);
      await notifier.createStep(payload);
      return succeededPerController();
    }

    final payload = _buildUpdate();
    final onUpdate = widget.onUpdate;
    if (onUpdate != null) return onUpdate(payload);
    await notifier.updateStep(widget.initial!.id, payload);
    return succeededPerController();
  }

  Future<void> _onPopInvoked(bool didPop, Object? result) async {
    if (didPop || _submitting) return;
    final navigator = Navigator.of(context);
    if (await confirmRecipeDiscard(context) && mounted) navigator.pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: HoomiSpacing.xs),
        TextFormField(
          controller: _titleController,
          focusNode: _titleFocus,
          autofocus: !_isEdit,
          enabled: !_submitting,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            LengthLimitingTextInputFormatter(recipeNameMaxLength),
          ],
          decoration: InputDecoration(labelText: l10n.recipeStepTitleLabel),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          controller: _bodyController,
          enabled: !_submitting,
          minLines: 3,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            labelText: l10n.recipeStepInstructionsLabel,
            helperText: l10n.recipeStepInstructionsHelp,
            helperMaxLines: 2,
            alignLabelWithHint: true,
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
          inputFormatters: recipeIntegerFormatters(maxDigits: 4),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: l10n.recipeStepDurationLabel,
            prefixIcon: const Icon(Icons.timer_outlined),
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
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: _submitting ? null : _addSubStep,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.recipeStepAddSubStep),
            ),
          ],
        ),
        for (var index = 0; index < _subSteps.length; index++)
          Padding(
            key: ObjectKey(_subSteps[index]),
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _subSteps[index].controller,
                    enabled: !_submitting,
                    autofocus:
                        index == _subSteps.length - 1 &&
                        _subSteps[index].controller.text.isEmpty,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: index == _subSteps.length - 1
                        ? TextInputAction.done
                        : TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.recipeStepSubStepNumber(index + 1),
                    ),
                    onChanged: (_) {
                      if (_instructionsMissing) _validateInstructions();
                    },
                  ),
                ),
                IconButton(
                  tooltip: l10n.recipeStepRemoveSubStep(index + 1),
                  onPressed: _submitting ? null : () => _removeSubStep(index),
                  icon: Icon(
                    Icons.remove_circle_outline_rounded,
                    color: colors.danger,
                  ),
                ),
              ],
            ),
          ),
        if (_instructionsMissing)
          RecipeFormMessage(
            icon: Icons.error_outline_rounded,
            message: l10n.recipeStepEditProvideInstructions,
            color: colors.danger,
          ),
        if (_isEdit) ...[
          const SizedBox(height: HoomiSpacing.md),
          if (widget.initial!.imagePath.isNotEmpty) ...[
            RecipeFormMessage(
              icon: Icons.image_outlined,
              message: l10n.recipeStepPhotoAttached,
              color: colors.info,
            ),
            const SizedBox(height: HoomiSpacing.xs),
          ],
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: _uploading || _submitting ? null : _uploadPhoto,
              icon: _uploading
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_photo_alternate_outlined),
              label: Text(l10n.recipeStepUploadPhoto),
            ),
          ),
        ],
        if (_mutationFailed) ...[
          const SizedBox(height: HoomiSpacing.md),
          RecipeFormMessage(
            icon: Icons.error_outline_rounded,
            message: l10n.recipeStepSaveFailed,
            color: colors.danger,
          ),
        ],
        const SizedBox(height: HoomiSpacing.sm),
      ],
    );

    return PopScope(
      canPop: !_submitting && !_dirty,
      onPopInvokedWithResult: _onPopInvoked,
      child: Form(
        key: _formKey,
        child: RecipeFormModalFrame(
          title: _isEdit ? l10n.recipeStepEditTitle : l10n.recipeStepAddTitle,
          maxWidth: 680,
          content: content,
          actions: [
            TextButton(
              onPressed: _submitting ? null : () => Navigator.maybePop(context),
              child: Text(l10n.recipeStepEditCancel),
            ),
            if (_canAddMore)
              TextButton(
                onPressed: _submitting ? null : () => _save(addAnother: true),
                child: Text(l10n.recipeStepEditSaveAndAddAnother),
              ),
            FilledButton(
              onPressed: _submitting ? null : _save,
              child: _submitting
                  ? SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        semanticsLabel: l10n.recipeCreateSaving,
                      ),
                    )
                  : Text(_isEdit ? l10n.recipeStepSave : l10n.recipeStepAdd),
            ),
          ],
        ),
      ),
    );
  }
}
