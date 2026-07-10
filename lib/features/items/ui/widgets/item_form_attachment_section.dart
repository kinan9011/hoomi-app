import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
import 'attachment_category_sheet.dart';
import 'attachment_queued_row.dart';
import 'attachment_saved_row.dart';
import 'attachment_source_sheet.dart';

/// Category icon mapping (same as attachment_category_sheet.dart).
const Map<String, IconData> _kCategoryIcons = {
  'photo': Icons.photo_camera_outlined,
  'warranty': Icons.shield_outlined,
  'manual': Icons.menu_book_outlined,
  'attachment': Icons.attach_file_outlined,
  'receipt': Icons.receipt_long_outlined,
};

/// Canonical category display order.
const List<String> _kCategoryOrder = [
  'photo',
  'warranty',
  'manual',
  'attachment',
  'receipt',
];

/// Full attachment management section for the item form.
/// Groups queued and saved attachments by category in ExpansionTiles.
/// Photo category uses ReorderableListView; other categories use Column.
class ItemFormAttachmentSection extends StatefulWidget {
  const ItemFormAttachmentSection({
    super.key,
    required this.itemId,
    required this.queuedMediaByCategory,
    required this.savedAttachments,
    required this.uploadingDraftIds,
    required this.onAddQueued,
    required this.onRemoveQueued,
    required this.onRenameQueued,
    required this.onReorderQueuedPhotos,
    required this.onRenameSaved,
    required this.onDeleteSaved,
    required this.onUndoDeleteSaved,
  });

  final String itemId;

  /// Queued (not yet uploaded) drafts grouped by category string.
  final Map<String, List<ItemMediaUploadDraft>> queuedMediaByCategory;

  /// Already-saved attachments from the server.
  final List<ItemAttachment> savedAttachments;

  /// Set of draftIds currently being uploaded (shows progress bar).
  final Set<String> uploadingDraftIds;

  final void Function(String category, ItemMediaUploadDraft draft) onAddQueued;
  final void Function(String category, String draftId) onRemoveQueued;
  final void Function(String category, String draftId, String title) onRenameQueued;
  final void Function(int oldIndex, int newIndex) onReorderQueuedPhotos;
  final void Function(String attachmentId, String title) onRenameSaved;
  final void Function(String attachmentId) onDeleteSaved;
  final void Function(ItemAttachment attachment) onUndoDeleteSaved;

  @override
  State<ItemFormAttachmentSection> createState() =>
      _ItemFormAttachmentSectionState();
}

class _ItemFormAttachmentSectionState
    extends State<ItemFormAttachmentSection> {
  /// Returns true if current platform uses pointer (desktop/web) for drag.
  bool get _isDesktop =>
      kIsWeb ||
      (!kIsWeb &&
          (Platform.isLinux || Platform.isMacOS || Platform.isWindows));

  void _showCategoryThenSourceSheet(BuildContext context) {
    showAttachmentCategorySheet(
      context,
      onCategorySelected: (category) {
        // showAttachmentCategorySheet pops itself before calling this callback.
        // Use the mounted context guard:
        if (!mounted) return;
        showAttachmentSourceSheet(
          // ignore: use_build_context_synchronously
          context,
          category: category,
          onDraftReady: (draft) {
            const int maxAttachmentBytes = 25 * 1024 * 1024; // 25 MB
            final fileSize = File(draft.filePath).lengthSync();
            if (fileSize > maxAttachmentBytes) {
              final l10n = AppLocalizations.of(context)!;
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(content: Text(l10n.fileTooLargeAttachment)),
                );
              return;
            }
            widget.onAddQueued(category, draft);
          },
        );
      },
    );
  }

  bool _hasAnyAttachments() {
    final hasQueued = widget.queuedMediaByCategory.values
        .any((list) => list.isNotEmpty);
    final hasSaved = widget.savedAttachments.isNotEmpty;
    return hasQueued || hasSaved;
  }

  String _categoryDisplayName(AppLocalizations l10n, String category) {
    switch (category) {
      case 'photo':
        return l10n.attachmentCategoryPhoto;
      case 'warranty':
        return l10n.attachmentCategoryWarranty;
      case 'manual':
        return l10n.attachmentCategoryManual;
      case 'attachment':
        return l10n.attachmentCategoryAttachment;
      case 'receipt':
        return l10n.attachmentCategoryReceipt;
      default:
        return category;
    }
  }

  Widget _buildPhotoCategory(
    BuildContext context,
    AppLocalizations l10n,
    List<ItemMediaUploadDraft> photoDrafts,
    List<ItemAttachment> savedPhotos,
  ) {
    if (photoDrafts.isEmpty && savedPhotos.isEmpty) {
      return const SizedBox.shrink();
    }

    // Only queued drafts go into the ReorderableListView so that the reorder
    // index arithmetic is consistent with photoDrafts.length. Saved photos are
    // rendered in a plain Column below the reorderable list to avoid incorrect
    // index positions being passed to onReorder (CR-05).
    final reorderableChildren = <Widget>[
      ...photoDrafts.asMap().entries.map((entry) {
        final draft = entry.value;
        final key = ValueKey(draft.draftId ?? 'draft_${entry.key}');
        return _isDesktop
            ? Row(
                key: key,
                children: [
                  Tooltip(
                    message: l10n.attachmentReorderTooltip,
                    child: Semantics(
                      label: 'Reorder ${draft.name}',
                      button: true,
                      child: ReorderableDragStartListener(
                        index: entry.key,
                        child: const Icon(Icons.drag_handle),
                      ),
                    ),
                  ),
                  Expanded(
                    child: AttachmentQueuedRow(
                      draft: draft,
                      isUploading: draft.draftId != null &&
                          widget.uploadingDraftIds.contains(draft.draftId),
                      onDelete: () => widget.onRemoveQueued(
                        'photo',
                        draft.draftId ?? '',
                      ),
                      onRename: (title) => widget.onRenameQueued(
                        'photo',
                        draft.draftId ?? '',
                        title,
                      ),
                    ),
                  ),
                ],
              )
            : ReorderableDelayedDragStartListener(
                key: key,
                index: entry.key,
                child: AttachmentQueuedRow(
                  draft: draft,
                  isUploading: draft.draftId != null &&
                      widget.uploadingDraftIds.contains(draft.draftId),
                  onDelete: () => widget.onRemoveQueued(
                    'photo',
                    draft.draftId ?? '',
                  ),
                  onRename: (title) => widget.onRenameQueued(
                    'photo',
                    draft.draftId ?? '',
                    title,
                  ),
                ),
              );
      }),
    ];

    return ExpansionTile(
      leading: const Icon(Icons.photo_camera_outlined),
      title: Text(_categoryDisplayName(l10n, 'photo')),
      initiallyExpanded: true,
      children: [
        if (reorderableChildren.isNotEmpty)
          ReorderableListView(
            buildDefaultDragHandles: false,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: widget.onReorderQueuedPhotos,
            children: reorderableChildren,
          ),
        // Saved photos rendered outside the ReorderableListView so they do not
        // participate in drag-reorder index calculations.
        ...savedPhotos.map(
          (attachment) => AttachmentSavedRow(
            key: ValueKey('saved_photo_${attachment.id}'),
            attachment: attachment,
            itemId: widget.itemId,
            onRename: (title) =>
                widget.onRenameSaved(attachment.id, title),
            onDelete: () => widget.onDeleteSaved(attachment.id),
            onUndo: () => widget.onUndoDeleteSaved(attachment),
          ),
        ),
      ],
    );
  }

  Widget _buildNonPhotoCategory(
    BuildContext context,
    AppLocalizations l10n,
    String category,
    List<ItemMediaUploadDraft> drafts,
    List<ItemAttachment> saved,
  ) {
    if (drafts.isEmpty && saved.isEmpty) {
      return const SizedBox.shrink();
    }

    return ExpansionTile(
      leading: Icon(_kCategoryIcons[category] ?? Icons.attach_file_outlined),
      title: Text(_categoryDisplayName(l10n, category)),
      initiallyExpanded: true,
      children: [
        ...drafts.asMap().entries.map((entry) {
          final draft = entry.value;
          return AttachmentQueuedRow(
            key: ValueKey(draft.draftId ?? 'draft_${category}_${entry.key}'),
            draft: draft,
            isUploading: draft.draftId != null &&
                widget.uploadingDraftIds.contains(draft.draftId),
            onDelete: () =>
                widget.onRemoveQueued(category, draft.draftId ?? ''),
            onRename: (title) =>
                widget.onRenameQueued(category, draft.draftId ?? '', title),
          );
        }),
        ...saved.map(
          (attachment) => AttachmentSavedRow(
            key: ValueKey('saved_${attachment.id}'),
            attachment: attachment,
            itemId: widget.itemId,
            onRename: (title) =>
                widget.onRenameSaved(attachment.id, title),
            onDelete: () => widget.onDeleteSaved(attachment.id),
            onUndo: () => widget.onUndoDeleteSaved(attachment),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final hasAny = _hasAnyAttachments();

    // Group saved attachments by category
    final savedByCategory = <String, List<ItemAttachment>>{};
    for (final attachment in widget.savedAttachments) {
      savedByCategory
          .putIfAbsent(attachment.type, () => [])
          .add(attachment);
    }

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.attachmentsSection,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Semantics(
                label: 'Add attachment',
                child: TextButton.icon(
                  onPressed: () => _showCategoryThenSourceSheet(context),
                  icon: const Icon(Icons.attach_file_outlined),
                  label: Text(l10n.itemFormAddAttachment),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          // Empty state
          if (!hasAny)
            EmptyStateView(
              icon: Icons.attach_file_outlined,
              title: l10n.attachmentsSection,
              subtitle: l10n.attachmentsEmptySection,
            )
          else ...[
            // Per-category sections in canonical order
            for (final category in _kCategoryOrder) ...[
              if (category == 'photo')
                _buildPhotoCategory(
                  context,
                  l10n,
                  widget.queuedMediaByCategory['photo'] ?? const [],
                  savedByCategory['photo'] ?? const [],
                )
              else
                _buildNonPhotoCategory(
                  context,
                  l10n,
                  category,
                  widget.queuedMediaByCategory[category] ?? const [],
                  savedByCategory[category] ?? const [],
                ),
            ],
          ],
        ],
      ),
    );
  }
}
