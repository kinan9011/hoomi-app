import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// Returns a MIME type string based on file extension, or null if unknown.
String? _inferMimeType(String name) {
  final ext = name.toLowerCase().split('.').last;
  switch (ext) {
    case 'pdf':
      return 'application/pdf';
    case 'jpg':
    case 'jpeg':
      return 'image/jpeg';
    case 'png':
      return 'image/png';
    default:
      return null;
  }
}

/// Opens a bottom sheet for selecting the file source for the given [category].
/// Calls [onDraftReady] with an [ItemMediaUploadDraft] when the user picks a file.
void showAttachmentSourceSheet(
  BuildContext context, {
  required String category,
  required void Function(ItemMediaUploadDraft draft) onDraftReady,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 560),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) => _AttachmentSourceSheetContent(
      category: category,
      onDraftReady: (draft) {
        Navigator.of(sheetContext).pop();
        onDraftReady(draft);
      },
    ),
  );
}

class _AttachmentSourceSheetContent extends StatelessWidget {
  const _AttachmentSourceSheetContent({
    required this.category,
    required this.onDraftReady,
  });

  final String category;
  final void Function(ItemMediaUploadDraft draft) onDraftReady;

  Future<void> _pickFromCamera(BuildContext context) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.camera);
    if (file == null) return;
    onDraftReady(
      ItemMediaUploadDraft(
        name: file.name,
        filePath: file.path,
        type: category,
        mimeType: 'image/jpeg',
      ),
    );
  }

  Future<void> _pickFromGallery(BuildContext context) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    onDraftReady(
      ItemMediaUploadDraft(
        name: file.name,
        filePath: file.path,
        type: category,
        mimeType: _inferMimeType(file.name) ?? 'image/jpeg',
      ),
    );
  }

  Future<void> _pickFile(BuildContext context) async {
    FileType fileType;
    List<String>? allowedExtensions;

    if (category == 'photo') {
      fileType = FileType.image;
    } else if (category == 'receipt') {
      fileType = FileType.custom;
      allowedExtensions = ['jpg', 'jpeg', 'png', 'pdf'];
    } else {
      // warranty, manual, attachment
      fileType = FileType.any;
    }

    final result = await FilePicker.platform.pickFiles(
      type: fileType,
      // Only pass allowedExtensions when using FileType.custom —
      // passing extensions with FileType.any throws ArgumentError (T-14-07).
      allowedExtensions: fileType == FileType.custom ? allowedExtensions : null,
    );

    if (result == null || result.files.isEmpty) return;

    final platformFile = result.files.first;
    final name = platformFile.name;

    final draft = kIsWeb
        ? ItemMediaUploadDraft(
            name: name,
            filePath: '',
            type: category,
            bytes: platformFile.bytes != null
                ? List<int>.from(platformFile.bytes!)
                : null,
            mimeType: _inferMimeType(name),
          )
        : ItemMediaUploadDraft(
            name: name,
            filePath: platformFile.path ?? '',
            type: category,
            mimeType: _inferMimeType(name),
          );

    onDraftReady(draft);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Determine category display name for sheet title
    final categoryName = _categoryDisplayName(l10n, category);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        0,
        HoomiSpacing.sm,
        0,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 32,
              height: 4,
              margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
            child: Text(
              l10n.attachmentSourceSheetTitle(categoryName),
              style: theme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          // Camera option
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: Text(l10n.attachmentSourceCamera),
            onTap: () => _pickFromCamera(context),
          ),
          // Gallery option
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.attachmentSourceGallery),
            onTap: () => _pickFromGallery(context),
          ),
          // File option — NOT shown for 'photo' category
          if (category != 'photo')
            ListTile(
              leading: const Icon(Icons.insert_drive_file_outlined),
              title: Text(l10n.attachmentSourceFile),
              onTap: () => _pickFile(context),
            ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ),
    );
  }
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
