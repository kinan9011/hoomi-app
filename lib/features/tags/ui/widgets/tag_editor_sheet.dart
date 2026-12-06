import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/tags_providers.dart';
import '../../data/tags_repository.dart';
import '../../models/tag_models.dart';
import 'tag_color_dot.dart';
import 'tag_delete_dialog.dart';

/// The Look & feel accent hues (`HHUES`, `hoomi-screens2.jsx:231`) as tag
/// colours (`#RRGGBB`), in swatch order.
final _swatchHexes = [
  for (final hue in const [340.0, 25.0, 60.0, 150.0, 185.0, 250.0, 290.0])
    hoomiColorToHex(HoomiColors.oklchToColor(0.64, 0.17, hue)),
];

/// New tags start on the blue swatch (the old default was blue as well).
final _defaultSwatch = _swatchHexes[5];

/// [_swatchHexes] paired with their Look & feel names.
List<(String, String)> _hueSwatches(AppLocalizations l10n) {
  final names = [
    l10n.appearanceHuePink,
    l10n.appearanceHueCoral,
    l10n.appearanceHueAmber,
    l10n.appearanceHueGreen,
    l10n.appearanceHueTeal,
    l10n.appearanceHueBlue,
    l10n.appearanceHueViolet,
  ];
  return [for (final (i, hex) in _swatchHexes.indexed) (hex, names[i])];
}

/// Create / edit form for a tag, shown in a glass sheet.
///
/// Use [TagEditorSheet.show]; it resolves to the saved tag, or null when
/// the sheet was dismissed. The sheet refreshes the tags list itself.
class TagEditorSheet extends ConsumerStatefulWidget {
  const TagEditorSheet({super.key, this.initialTag});

  final InventoryTag? initialTag;

  bool get isEditing => initialTag != null;

  static Future<InventoryTag?> show(BuildContext context, {InventoryTag? tag}) {
    final l10n = AppLocalizations.of(context)!;
    return showGlassSheet<InventoryTag>(
      context,
      title: tag != null ? l10n.tagsMenuEdit : l10n.tagsNewTag,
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
    // A new tag starts with a colour ([_defaultSwatch]) so it is
    // recognisable in lists; an existing tag keeps its colour (possibly
    // none). A legacy non-hex value is dropped: the server now rejects it
    // (422, TG5), so saving any edit would fail.
    _color = tag == null
        ? _defaultSwatch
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
    final g = context.glass;
    const gap = SizedBox(height: 14);

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
          gap,
          TextFormField(
            controller: _descriptionController,
            enabled: !_submitting,
            minLines: 1,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: [
              LengthLimitingTextInputFormatter(_descriptionMax),
            ],
            decoration: InputDecoration(labelText: l10n.tagsFieldDescription),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.tagsFieldColor,
            style: hText(context, 14.5, weight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (final (hex, name) in _hueSwatches(l10n))
                _Swatch(
                  hex: hex,
                  name: name,
                  selected: hex.toUpperCase() == _color.toUpperCase(),
                  onTap: _submitting
                      ? null
                      : () => setState(() => _color = hex),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: Text(
                  l10n.tagsColorCustom,
                  style: hText(context, 14, color: g.inkSoft),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: HoomiColorPickerField(
                  value: _color.isEmpty ? '#000000' : _color,
                  onChanged: (hex) => setState(() => _color = hex),
                ),
              ),
            ],
          ),
          if (_error != null) ...[
            gap,
            Semantics(
              liveRegion: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.error_rounded, size: 18, color: g.danger.fg),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _error!,
                      style: hText(
                        context,
                        13.5,
                        weight: FontWeight.w700,
                        color: g.danger.fg,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: HButton.glass(
                  full: true,
                  label: l10n.commonCancel,
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _submitting
                    ? const Center(
                        child: SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : HButton(
                        full: true,
                        label: widget.isEditing
                            ? l10n.commonSave
                            : l10n.tagsCreateAction,
                        onPressed: _submit,
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A 40 px hue swatch in a 48 px tap area, checked when selected.
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.hex,
    required this.name,
    required this.selected,
    this.onTap,
  });

  final String hex;
  final String name;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final color = parseTagColor(hex)!;
    return Semantics(
      button: true,
      selected: selected,
      label: l10n.tagsColorOption(name),
      excludeSemantics: true,
      onTap: onTap,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: selected
                    ? Border.all(color: context.glass.ink, width: 3)
                    : null,
              ),
              child: selected
                  ? Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: HoomiColors.readableOn(color),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
