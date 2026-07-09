import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/tag_models.dart';
import '../../../locations/data/taxonomy_controller.dart';

class TagInlineEditor extends ConsumerStatefulWidget {
  const TagInlineEditor({
    super.key,
    this.initialTag,
    this.onDone,
  });

  final InventoryTag? initialTag;
  final VoidCallback? onDone;

  bool get isEditing => initialTag != null;

  @override
  ConsumerState<TagInlineEditor> createState() => _TagInlineEditorState();
}

class _TagInlineEditorState extends ConsumerState<TagInlineEditor> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _hexController;
  String? _selectedColor;
  String? _hexError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialTag?.name ?? '');
    _descriptionController = TextEditingController(
      text: widget.initialTag?.description ?? '',
    );
    _hexController = TextEditingController(text: widget.initialTag?.color ?? '');
    _selectedColor = curatedTagColors.contains(widget.initialTag?.color)
        ? widget.initialTag?.color
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _hexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final isSubmitting = state.mutationStatus == TaxonomyMutationStatus.submitting;
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.isEditing ? 'Edit Tag' : 'New Tag'),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Tag Name'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              children: [
                for (final color in curatedTagColors)
                  Semantics(
                    label: l10n.semanticsSelectTag,
                    button: true,
                    child: InkWell(
                      onTap: () => setState(() {
                        _selectedColor = color;
                        _hexController.text = color;
                      }),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Color(int.parse(color.substring(1), radix: 16) + 0xFF000000),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedColor == color
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _hexController,
              decoration: InputDecoration(
                labelText: 'Custom Hex Color',
                errorText: _hexError,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                TextButton(
                  onPressed: isSubmitting ? null : () {
                    Navigator.of(context).pop();
                    widget.onDone?.call();
                  },
                  child: const Text('Cancel'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: isSubmitting ? null : () async {
                    final navigator = Navigator.of(context);
                    final color = _hexController.text.trim();
                    if (color.isNotEmpty && !isValidTagHexColor(color)) {
                      setState(() => _hexError = 'Invalid hex');
                      return;
                    }
                    setState(() => _hexError = null);
                    if (widget.isEditing) {
                      await controller.updateTag(
                        widget.initialTag!.id,
                        TagUpdateInput(
                          name: _nameController.text.trim(),
                          description: _descriptionController.text.trim(),
                          color: color,
                        ),
                      );
                    } else {
                      await controller.createTag(
                        TagCreateInput(
                          name: _nameController.text.trim(),
                          description: _descriptionController.text.trim(),
                          color: color,
                        ),
                      );
                    }
                    if (mounted &&
                        ref.read(taxonomyControllerProvider).mutationStatus ==
                            TaxonomyMutationStatus.success) {
                      navigator.pop();
                      widget.onDone?.call();
                    }
                  },
                  child: Text(widget.isEditing ? 'Update Tag' : 'Create Tag'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
