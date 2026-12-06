import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../../core/api/dio_provider.dart';
import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/image_viewer/image_actions.dart';
import '../../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../models/item_models.dart';
import 'item_photo_gallery.dart';

/// A row widget for a saved (already-uploaded) attachment.
/// Supports confirmed delete (button or swipe) and inline rename. Deleting
/// hits the server immediately, so there is no undo — the dialog guards it.
class AttachmentSavedRow extends ConsumerStatefulWidget {
  const AttachmentSavedRow({
    super.key,
    required this.attachment,
    required this.itemId,
    required this.onRename,
    required this.onDelete,
  });

  final ItemAttachment attachment;
  final String itemId;
  final void Function(String newTitle) onRename;
  final VoidCallback onDelete;

  @override
  ConsumerState<AttachmentSavedRow> createState() => _AttachmentSavedRowState();
}

class _AttachmentSavedRowState extends ConsumerState<AttachmentSavedRow> {
  bool _isRenaming = false;
  late TextEditingController _nameController;
  late FocusNode _focusNode;
  late FocusNode _keyboardListenerFocusNode;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.attachment.title);
    _focusNode = FocusNode();
    _keyboardListenerFocusNode = FocusNode();
  }

  @override
  void didUpdateWidget(AttachmentSavedRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.attachment.title != widget.attachment.title && !_isRenaming) {
      _nameController.text = widget.attachment.title;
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
      _nameController.text = widget.attachment.title;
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
    _nameController.text = widget.attachment.title;
    setState(() => _isRenaming = false);
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.itemFormDeleteAttachmentTitle),
        content: Text(
          l10n.itemFormDeleteAttachmentBody(widget.attachment.title),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) widget.onDelete();
    // The row leaves the list through state once the server delete lands;
    // never let Dismissible remove it on its own (a failed delete would
    // leave a dismissed widget in the tree).
    return false;
  }

  Future<bool> _pushEdit(
    BuildContext context, {
    required WidgetRef ref,
    required String itemId,
    required ItemAttachment attachment,
    required ImageEditResult result,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final filename = attachment.title.isNotEmpty
        ? attachment.title
        : p.basename(result.croppedFile.path);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final croppedBytes = await result.croppedFile.readAsBytes();
    final ok = await controller.replaceAttachmentBytes(
      attachment.id,
      type: attachment.type,
      title: attachment.title,
      bytes: croppedBytes,
      filename: filename,
      primary: attachment.primary,
    );
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.imageViewerEditSynced : l10n.imageViewerEditSyncFailed,
        ),
      ),
    );
    return ok;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final baseUrl = ref.watch(currentBaseUrlProvider);

    return Dismissible(
      key: ValueKey('saved_${widget.attachment.id}'),
      direction: isRtl
          ? DismissDirection.startToEnd
          : DismissDirection.endToStart,
      background: Container(
        alignment: isRtl ? Alignment.centerLeft : Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        color: theme.colorScheme.error,
        child: Icon(Icons.delete_outline, color: theme.colorScheme.onError),
      ),
      confirmDismiss: (_) => _confirmDelete(context),
      child: Semantics(
        label: widget.attachment.title,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 72),
          child: Row(
            children: [
              const SizedBox(width: HoomiSpacing.sm),
              // Thumbnail / file icon
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: widget.attachment.isPhoto
                      ? Builder(
                          builder: (context) {
                            final viewerImage = ViewerImage.url(
                              attachmentImageUrl(
                                baseUrl,
                                widget.itemId,
                                widget.attachment.id,
                              ),
                              heroTag:
                                  'item-${widget.itemId}-attach-${widget.attachment.id}',
                              accessToken: ref.watch(activeAuthTokenProvider),
                              wasPrimary: widget.attachment.primary,
                              isPrimary: widget.attachment.primary,
                            );
                            final attachment = widget.attachment;
                            final itemId = widget.itemId;
                            return HoomiNetworkImage(
                              url: viewerImage.url!,
                              width: 48,
                              height: 48,
                              thumbWidth: 96,
                              heroTag: viewerImage.heroTag,
                              onTap: () => ImageViewer.openOne(
                                context,
                                image: viewerImage,
                                onEdit: (result) => _pushEdit(
                                  context,
                                  ref: ref,
                                  itemId: itemId,
                                  attachment: attachment,
                                  result: result,
                                ),
                                onSetPrimary: () => ref
                                    .read(
                                      itemDetailControllerProvider(
                                        itemId,
                                      ).notifier,
                                    )
                                    .setPrimaryPhoto(attachment.id),
                              ),
                              errorWidget: Icon(
                                Icons.insert_drive_file_outlined,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            );
                          },
                        )
                      : Icon(
                          Icons.insert_drive_file_outlined,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              // Name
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
                            widget.attachment.title,
                          ),
                          child: Text(
                            widget.attachment.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ),
                    const SizedBox(height: 2),
                    Text(
                      widget.attachment.mimeType ?? widget.attachment.type,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Delete button
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _confirmDelete(context),
                tooltip: l10n.attachmentDeleteTooltip,
              ),
              const SizedBox(width: HoomiSpacing.xs),
            ],
          ),
        ),
      ),
    );
  }
}
