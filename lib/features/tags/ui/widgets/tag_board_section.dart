import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../models/tag_models.dart';
import 'tag_chip.dart';
import 'tag_delete_dialog.dart';
import 'tag_inline_editor.dart';

class TagBoardSection extends ConsumerStatefulWidget {
  const TagBoardSection({super.key});

  @override
  ConsumerState<TagBoardSection> createState() => _TagBoardSectionState();
}

class _TagBoardSectionState extends ConsumerState<TagBoardSection> {
  InventoryTag? _editingTag;
  bool _isCreating = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);

    return HoomiCard(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Tags',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => setState(() {
                    _isCreating = true;
                    _editingTag = null;
                  }),
                  icon: const Icon(Icons.add),
                  label: const Text('Create Tag'),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (_isCreating || _editingTag != null) ...[
              TagInlineEditor(
                initialTag: _editingTag,
                onDone: () => setState(() {
                  _isCreating = false;
                  _editingTag = null;
                }),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            if (state.tagsStatus == TaxonomyLoadStatus.failure &&
                state.tags.isEmpty)
              ErrorView(
                message:
                    'Hoomi could not load tags. Check the connection and try again.',
                retryLabel: 'Reload Tags',
                onRetry: controller.refresh,
              )
            else if (state.tags.isEmpty)
              EmptyStateView(
                icon: Icons.sell_outlined,
                title: 'No tags yet',
                subtitle:
                    'Create tags to group inventory items across locations.',
                action: FilledButton.icon(
                  onPressed: () => setState(() => _isCreating = true),
                  icon: const Icon(Icons.add),
                  label: const Text('Create First Tag'),
                ),
              )
            else
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  for (final tag in state.tags)
                    TagChip(
                      tag: tag,
                      onTap: () => context.push(Routes.tagDetail_(id: tag.id)),
                      onEdit: () => setState(() {
                        _editingTag = tag;
                        _isCreating = false;
                      }),
                      onDelete: () => TagDeleteDialog.show(
                        context,
                        tagName: tag.name,
                        itemCount: tag.itemCount,
                        onConfirm: () => controller.deleteTag(tag.id),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
