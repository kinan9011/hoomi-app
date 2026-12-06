import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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

/// Which attachments an [ItemFormAttachmentSection] shows.
enum ItemAttachmentScope {
  /// Every category in a card with an "Attachments" header.
  all,

  /// Only the reorderable photo list (the form's photo area).
  photos,

  /// Every category but photos, without card or title (inside a section
  /// that already has one).
  files,
}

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
    this.failedDraftIds = const <String>{},
    this.onRetryUpload,
    this.scope = ItemAttachmentScope.all,
  });

  final ItemAttachmentScope scope;

  final String itemId;

  /// Queued (not yet uploaded) drafts grouped by category string.
  final Map<String, List<ItemMediaUploadDraft>> queuedMediaByCategory;

  /// Already-saved attachments from the server.
  final List<ItemAttachment> savedAttachments;

  /// Set of draftIds currently being uploaded (shows progress bar).
  final Set<String> uploadingDraftIds;

  final void Function(String category, ItemMediaUploadDraft draft) onAddQueued;
  final void Function(String category, String draftId) onRemoveQueued;
  final void Function(String category, String draftId, String title)
  onRenameQueued;
  final void Function(int oldIndex, int newIndex) onReorderQueuedPhotos;
  final void Function(String attachmentId, String title) onRenameSaved;
  final void Function(String attachmentId) onDeleteSaved;

  /// Drafts whose last upload failed; their rows offer [onRetryUpload].
  final Set<String> failedDraftIds;
  final VoidCallback? onRetryUpload;

  @override
  State<ItemFormAttachmentSection> createState() =>
      _ItemFormAttachmentSectionState();
}

class _ItemFormAttachmentSectionState extends State<ItemFormAttachmentSection> {
  /// Returns true if current platform uses pointer (desktop/web) for drag.
  bool get _isDesktop =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.linux ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows;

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
          // Size/type checks happen in the source sheet (works on web too).
          onDraftReady: (draft) => widget.onAddQueued(category, draft),
        );
      },
    );
  }

  bool _hasAnyAttachments() {
    final hasQueued = widget.queuedMediaByCategory.values.any(
      (list) => list.isNotEmpty,
    );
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

  Widget _queuedRow(String category, ItemMediaUploadDraft draft, {Key? key}) {
    final id = draft.draftId;
    final failed = id != null && widget.failedDraftIds.contains(id);
    return AttachmentQueuedRow(
      key: key,
      draft: draft,
      categoryLabel: _categoryDisplayName(
        AppLocalizations.of(context)!,
        category,
      ),
      isUploading: id != null && widget.uploadingDraftIds.contains(id),
      isUploadFailed: failed,
      onRetry: failed ? widget.onRetryUpload : null,
      onDelete: () => widget.onRemoveQueued(category, id ?? ''),
      onRename: (title) => widget.onRenameQueued(category, id ?? '', title),
    );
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
                      label: l10n.itemFormReorderAttachmentLabel(draft.name),
                      button: true,
                      child: ReorderableDragStartListener(
                        index: entry.key,
                        child: const SizedBox(
                          width: 48,
                          height: 48,
                          child: Icon(Icons.drag_handle),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: _queuedRow('photo', draft)),
                ],
              )
            : ReorderableDelayedDragStartListener(
                key: key,
                index: entry.key,
                child: _queuedRow('photo', draft),
              );
      }),
    ];

    return ExpansionTile(
      leading: const Icon(Icons.photo_camera_outlined),
      title: Text(_categoryDisplayName(l10n, 'photo')),
      initiallyExpanded: true,
      children: [
        if (photoDrafts.length > 1 ||
            (photoDrafts.isNotEmpty && savedPhotos.isEmpty))
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: HoomiSpacing.sm,
              bottom: HoomiSpacing.xs,
            ),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                AppLocalizations.of(context)!.itemFormCoverPhotoHint,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        if (reorderableChildren.isNotEmpty)
          ReorderableListView(
            buildDefaultDragHandles: false,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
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
            onRename: (title) => widget.onRenameSaved(attachment.id, title),
            onDelete: () => widget.onDeleteSaved(attachment.id),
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
          return _queuedRow(
            category,
            draft,
            key: ValueKey(draft.draftId ?? 'draft_${category}_${entry.key}'),
          );
        }),
        ...saved.map(
          (attachment) => AttachmentSavedRow(
            key: ValueKey('saved_${attachment.id}'),
            attachment: attachment,
            itemId: widget.itemId,
            onRename: (title) => widget.onRenameSaved(attachment.id, title),
            onDelete: () => widget.onDeleteSaved(attachment.id),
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

    // Group saved attachments by category; unknown types land in the
    // generic bucket instead of silently disappearing.
    final savedByCategory = <String, List<ItemAttachment>>{};
    for (final attachment in widget.savedAttachments) {
      final category = _kCategoryOrder.contains(attachment.type)
          ? attachment.type
          : 'attachment';
      savedByCategory.putIfAbsent(category, () => []).add(attachment);
    }

    if (widget.scope == ItemAttachmentScope.photos) {
      return _buildPhotoCategory(
        context,
        l10n,
        widget.queuedMediaByCategory['photo'] ?? const [],
        savedByCategory['photo'] ?? const [],
      );
    }

    final files = widget.scope == ItemAttachmentScope.files;
    final addButton = TextButton.icon(
      onPressed: () => _showCategoryThenSourceSheet(context),
      icon: const Icon(Icons.add_photo_alternate_outlined),
      label: Text(l10n.itemFormAddAttachment),
    );
    final categories = [
      for (final category in _kCategoryOrder)
        if (!files || category != 'photo') category,
    ];
    final empty = files
        ? categories.every(
            (c) =>
                (widget.queuedMediaByCategory[c] ?? const []).isEmpty &&
                (savedByCategory[c] ?? const []).isEmpty,
          )
        : !hasAny;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (files)
          Align(alignment: AlignmentDirectional.centerEnd, child: addButton)
        else
          // Header: wraps the button under the title when space is tight
          // rather than squeezing the title into one letter per line.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            children: [
              Text(l10n.attachmentsSection, style: theme.textTheme.titleMedium),
              addButton,
            ],
          ),
        if (empty)
          Padding(
            padding: const EdgeInsets.only(top: HoomiSpacing.xs),
            child: Text(
              l10n.itemFormAttachmentsNone,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else ...[
          // Per-category sections in canonical order
          for (final category in categories) ...[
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
    );
    return files ? body : HoomiCard(child: body);
  }
}
