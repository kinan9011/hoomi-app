import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/tags_providers.dart';
import '../../data/tags_repository.dart';
import '../../models/tag_models.dart';
import 'tag_color_dot.dart';
import 'tag_delete_dialog.dart';

/// Create / edit form for a tag, shown as a modal bottom sheet.
///
/// Use [TagEditorSheet.show]; it resolves to the saved tag, or null when
/// the sheet was dismissed. The sheet refreshes the tags list itself.
class TagEditorSheet extends ConsumerStatefulWidget {
  const TagEditorSheet({super.key, this.initialTag});

  final InventoryTag? initialTag;

  bool get isEditing => initialTag != null;

  static Future<InventoryTag?> show(BuildContext context, {InventoryTag? tag}) {
    return showModalBottomSheet<InventoryTag>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (_) => TagEditorSheet(initialTag: tag),
    );
  }

  @override
  ConsumerState<TagEditorSheet> createState() => _TagEditorSheetState();
}

class _TagEditorSheetState extends ConsumerState<TagEditorSheet> {
  // Backend limits (repo.TagCreate): name 1–255, description ≤ 1000.
  static const _nameMax = 255;
  static const _descriptionMax = 1000;

  /// go-playground `hexcolor`, which the backend validates `color` with.
  static final _serverHexColor = RegExp(
    r'^#([0-9a-fA-F]{3,4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$',
  );

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late String _color;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final tag = widget.initialTag;
    _nameController = TextEditingController(text: tag?.name ?? '');
    _descriptionController = TextEditingController(
      text: tag?.description ?? '',
    );
    // A new tag starts with a color so it is recognisable in lists; an
    // existing tag keeps its color (possibly none). A legacy non-hex value
    // is dropped: the server now rejects it (422, TG5), so saving any edit
    // would fail.
    _color = tag == null
        ? curatedTagColors.first
        : (_serverHexColor.hasMatch(tag.color.trim()) ? tag.color.trim() : '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _submitting = true;
      _error = null;
    });
    final repo = ref.read(tagsRepositoryProvider);
    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();
    try {
      final saved = widget.isEditing
          ? await repo.updateTag(
              widget.initialTag!.id,
              TagUpdateInput(
                name: name,
                description: description,
                color: _color,
              ),
            )
          : await repo.createTag(
              TagCreateInput(
                name: name,
                description: description,
                color: _color,
              ),
            );
      refreshTagViews(ref);
      if (mounted) Navigator.of(context).pop(saved);
    } catch (error) {
      if (!mounted) return;
      if (error is NotFoundException) refreshTagViews(ref);
      setState(() {
        _submitting = false;
        _error = tagMutationErrorMessage(error, l10n, deleting: false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.lg,
          0,
          HoomiSpacing.lg,
          HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  widget.isEditing ? l10n.tagsMenuEdit : l10n.tagsNewTag,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _nameController,
                autofocus: !widget.isEditing,
                enabled: !_submitting,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                inputFormatters: [LengthLimitingTextInputFormatter(_nameMax)],
                decoration: InputDecoration(labelText: l10n.tagsFieldName),
                validator: (value) => (value ?? '').trim().isEmpty
                    ? l10n.tagsFieldNameRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _descriptionController,
                enabled: !_submitting,
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(_descriptionMax),
                ],
                decoration: InputDecoration(
                  labelText: l10n.tagsFieldDescription,
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Text(l10n.tagsFieldColor, style: theme.textTheme.titleSmall),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (final hex in curatedTagColors)
                    _Swatch(
                      hex: hex,
                      selected: hex.toUpperCase() == _color.toUpperCase(),
                      onTap: _submitting
                          ? null
                          : () => setState(() => _color = hex),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      l10n.tagsColorCustom,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: HoomiColorPickerField(
                      value: _color.isEmpty ? '#000000' : _color,
                      onChanged: (hex) => setState(() => _color = hex),
                    ),
                  ),
                ],
              ),
              if (_error != null) ...[
                const SizedBox(height: HoomiSpacing.md),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    _error!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.danger,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: Text(l10n.commonCancel),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: FilledButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              widget.isEditing
                                  ? l10n.commonSave
                                  : l10n.tagsCreateAction,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.hex, required this.selected, this.onTap});

  final String hex;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final color = parseTagColor(hex)!;
    return Semantics(
      button: true,
      selected: selected,
      label: l10n.tagsColorOption(hex),
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                TagColorDot(color: hex, size: 36),
                if (selected)
                  Icon(
                    Icons.check,
                    size: 20,
                    color: HoomiColors.readableOn(color),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
