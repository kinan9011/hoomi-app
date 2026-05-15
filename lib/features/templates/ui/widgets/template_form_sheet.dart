import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/templates_controller.dart';
import '../../../items/models/item_models.dart';

enum _FormMode { create, edit }

class TemplateFormSheet extends ConsumerStatefulWidget {
  // ignore: library_private_types_in_public_api
  const TemplateFormSheet({
    super.key,
    // ignore: library_private_types_in_public_api
    required this.mode,
    this.template,
  });

  // ignore: library_private_types_in_public_api
  final _FormMode mode;
  final ItemTemplateSummary? template;

  /// Shows the sheet and returns [true] if a template was saved.
  static Future<bool?> show(
    BuildContext context, {
    ItemTemplateSummary? template,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => TemplateFormSheet(
        mode: template == null ? _FormMode.create : _FormMode.edit,
        template: template,
      ),
    );
  }

  @override
  ConsumerState<TemplateFormSheet> createState() => _TemplateFormSheetState();
}

class _TemplateFormSheetState extends ConsumerState<TemplateFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  bool _autovalidate = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.template?.name ?? '');
    _descController =
        TextEditingController(text: widget.template?.description ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    setState(() => _autovalidate = true);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    final name = _nameController.text.trim();
    final descRaw = _descController.text.trim();
    final description = descRaw.isEmpty ? null : descRaw;

    bool success;
    if (widget.mode == _FormMode.create) {
      success = await ref
          .read(templatesControllerProvider.notifier)
          .createTemplate(TemplateCreateBody(name: name, description: description));
    } else {
      success = await ref
          .read(templatesControllerProvider.notifier)
          .updateTemplate(
            widget.template!.id,
            TemplateUpdateBody(name: name, description: description),
          );
    }

    if (!mounted) return;

    setState(() => _submitting = false);

    if (success) {
      // ignore: use_build_context_synchronously
      Navigator.of(context).pop(true);
    }
    // On failure: mutationError is set on the controller state; the
    // TemplatesScreen's ref.listenManual listener shows the snackbar
    // automatically. Sheet remains open so the user can retry.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final title = widget.mode == _FormMode.create
        ? l10n.templatesCreateTitle
        : l10n.templatesEditTitle;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidate
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.templatesFieldName,
              ),
              autofocus: widget.mode == _FormMode.create,
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  (v == null || v.trim().isEmpty)
                      ? l10n.templatesFieldNameRequired
                      : null,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _descController,
              decoration: InputDecoration(
                labelText: l10n.templatesFieldDescription,
              ),
              maxLines: 3,
              keyboardType: TextInputType.multiline,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton.icon(
              onPressed: _submitting ? null : _onSave,
              icon: _submitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(l10n.templatesSaveAction),
            ),
          ],
        ),
      ),
    );
  }
}
