import 'package:flutter/material.dart';

import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Create/edit form for a pantry category (name + description), shown in a
/// bottom sheet on phones and a dialog on wide screens. Pops `true` once
/// saved.
class PantryCategoryForm extends StatefulWidget {
  const PantryCategoryForm({
    super.key,
    required this.title,
    required this.onSubmit,
    required this.isDialog,
    required this.nameRequiredMessage,
    required this.saveErrorMessage,
    this.nameValidator,
    this.initialName = '',
    this.initialDescription = '',
  });

  final String title;
  final String initialName;
  final String initialDescription;
  final bool isDialog;
  final String nameRequiredMessage;

  /// Shown when [onSubmit] throws.
  final String saveErrorMessage;

  /// Extra check on the trimmed, non-empty name (e.g. already taken).
  final String? Function(String name)? nameValidator;

  /// Returns null on success, otherwise an error shown inside the form.
  final Future<String?> Function(String name, String description) onSubmit;

  @override
  State<PantryCategoryForm> createState() => _PantryCategoryFormState();
}

class _PantryCategoryFormState extends State<PantryCategoryForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  bool _isSubmitting = false;
  String? _submitError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _descriptionController = TextEditingController(
      text: widget.initialDescription,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    String? error;
    try {
      error = await widget.onSubmit(
        _nameController.text.trim(),
        _descriptionController.text.trim(),
      );
    } catch (_) {
      error = widget.saveErrorMessage;
    }

    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(true);
      return;
    }
    // Inline: a snackbar would be hidden behind this sheet/dialog.
    setState(() {
      _isSubmitting = false;
      _submitError = error;
    });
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
        padding: const EdgeInsets.fromLTRB(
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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  if (widget.isDialog)
                    IconButton(
                      tooltip: l10n.cancel,
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close),
                    ),
                ],
              ),
              const SizedBox(height: HoomiOneUi.sectionSpacing),
              TextFormField(
                controller: _nameController,
                enabled: !_isSubmitting,
                autofocus: widget.initialName.isEmpty,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.name,
                  prefixIcon: const Icon(Icons.category_outlined),
                ),
                validator: (value) {
                  final name = value?.trim() ?? '';
                  if (name.isEmpty) return widget.nameRequiredMessage;
                  return widget.nameValidator?.call(name);
                },
                onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
              ),
              const SizedBox(height: HoomiOneUi.internalPadding),
              TextFormField(
                controller: _descriptionController,
                enabled: !_isSubmitting,
                minLines: 2,
                maxLines: 4,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  labelText: l10n.description,
                  alignLabelWithHint: true,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 52),
                    child: Icon(Icons.notes_outlined),
                  ),
                ),
              ),
              if (_submitError != null) ...[
                const SizedBox(height: HoomiOneUi.internalPadding),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    _submitError!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: HoomiOneUi.sectionSpacing),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackButtons =
                      constraints.maxWidth <
                      380 *
                          MediaQuery.textScalerOf(
                            context,
                          ).scale(1).clamp(1.0, 2.0);
                  final cancelButton = FilledButton.tonal(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    child: Text(l10n.cancel),
                  );
                  final saveButton = FilledButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: Text(l10n.save),
                  );

                  if (stackButtons) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        saveButton,
                        const SizedBox(height: 8),
                        cancelButton,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: cancelButton),
                      const SizedBox(width: HoomiOneUi.internalPadding),
                      Expanded(child: saveButton),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
