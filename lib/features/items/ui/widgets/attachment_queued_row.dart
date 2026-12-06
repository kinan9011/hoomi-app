import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// A row widget for a pending (not-yet-uploaded) attachment.
/// Shows filename/thumbnail, "Pending" chip or upload progress,
/// inline rename on filename tap, and a delete button.
class AttachmentQueuedRow extends StatefulWidget {
  const AttachmentQueuedRow({
    super.key,
    required this.draft,
    required this.isUploading,
    required this.onDelete,
    required this.onRename,
    this.isUploadFailed = false,
    this.onRetry,
    this.categoryLabel,
  });

  final ItemMediaUploadDraft draft;
  final bool isUploading;
  final bool isUploadFailed;
  final VoidCallback onDelete;
  final void Function(String newTitle) onRename;
  final VoidCallback? onRetry;

  /// Localized category name for the semantics label.
  final String? categoryLabel;

  @override
  State<AttachmentQueuedRow> createState() => _AttachmentQueuedRowState();
}

class _AttachmentQueuedRowState extends State<AttachmentQueuedRow> {
  bool _isRenaming = false;
  late TextEditingController _nameController;
  late FocusNode _focusNode;
  late FocusNode _keyboardListenerFocusNode;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.draft.name);
    _focusNode = FocusNode();
    _keyboardListenerFocusNode = FocusNode();
  }

  @override
  void didUpdateWidget(AttachmentQueuedRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.draft.name != widget.draft.name && !_isRenaming) {
      _nameController.text = widget.draft.name;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _focusNode.dispose();
    _keyboardListenerFocusNode.dispose();
    super.dispose();
  }

  void _startRename() {
    setState(() {
      _isRenaming = true;
      _nameController.text = widget.draft.name;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  void _commitRename() {
    final newTitle = _nameController.text.trim();
    if (newTitle.isNotEmpty) {
      widget.onRename(newTitle);
    }
    setState(() => _isRenaming = false);
  }

  void _cancelRename() {
    _nameController.text = widget.draft.name;
    setState(() => _isRenaming = false);
  }

  bool _isImageMime(String? mimeType) {
    if (mimeType == null) return false;
    return mimeType.startsWith('image/');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isImage = _isImageMime(widget.draft.mimeType);

    final status = widget.isUploading
        ? l10n.itemFormUploadingAttachmentLabel(widget.draft.name)
        : widget.isUploadFailed
        ? l10n.attachmentUploadFailedHint
        : l10n.attachmentPendingBadge;
    return Semantics(
      label: [
        widget.draft.name,
        if (widget.categoryLabel != null) widget.categoryLabel!,
        status,
      ].join(', '),
      // Min height (not fixed): name + status chip grow with text scale.
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: Row(
          children: [
            const SizedBox(width: HoomiSpacing.sm),
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: 48,
                height: 48,
                child: isImage && widget.draft.filePath.isNotEmpty
                    ? _ImageThumbnail(filePath: widget.draft.filePath)
                    : Icon(
                        Icons.insert_drive_file_outlined,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            // Name + status
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_isRenaming)
                    KeyboardListener(
                      focusNode: _keyboardListenerFocusNode,
                      onKeyEvent: (event) {
                        if (event is KeyDownEvent &&
                            event.logicalKey == LogicalKeyboardKey.escape) {
                          _cancelRename();
                        }
                      },
                      child: TextFormField(
                        controller: _nameController,
                        focusNode: _focusNode,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: l10n.attachmentRenameHint,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: HoomiSpacing.xs,
                            vertical: HoomiSpacing.xs,
                          ),
                        ),
                        style: theme.textTheme.bodySmall,
                        onFieldSubmitted: (_) => _commitRename(),
                        onEditingComplete: _commitRename,
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: _startRename,
                      child: Semantics(
                        button: true,
                        label: l10n.itemFormRenameAttachmentLabel(
                          widget.draft.name,
                        ),
                        child: Text(
                          widget.draft.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ),
                  const SizedBox(height: 2),
                  if (widget.isUploading)
                    const ExcludeSemantics(
                      child: LinearProgressIndicator(minHeight: 4),
                    )
                  else if (widget.isUploadFailed)
                    Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 16,
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        Flexible(
                          child: Text(
                            l10n.attachmentUploadFailedHint,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.error,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    )
                  else
                    ExcludeSemantics(
                      child: Chip(
                        label: Text(
                          l10n.attachmentPendingBadge,
                          style: theme.textTheme.labelSmall,
                        ),
                        padding: EdgeInsets.zero,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
            ),
            // Trailing action
            if (widget.isUploadFailed && widget.onRetry != null)
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: widget.onRetry,
                tooltip: l10n.attachmentUploadFailedHint,
              )
            else
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: widget.onDelete,
                tooltip: l10n.attachmentDeleteTooltip,
              ),
            const SizedBox(width: HoomiSpacing.xs),
          ],
        ),
      ),
    );
  }
}

/// Displays an image thumbnail from a file path.
class _ImageThumbnail extends StatelessWidget {
  const _ImageThumbnail({required this.filePath});

  final String filePath;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // On web, filePath is a blob URL or empty — fall back to a generic icon.
      return const Icon(Icons.insert_drive_file_outlined);
    }
    return Image.file(
      File(filePath),
      fit: BoxFit.cover,
      errorBuilder: (context2, e, s) =>
          const Icon(Icons.insert_drive_file_outlined),
    );
  }
}
