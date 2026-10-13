import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/items_repository.dart';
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
    case 'webp':
      return 'image/webp';
    case 'gif':
      return 'image/gif';
    case 'heic':
      return 'image/heic';
    default:
      return null;
  }
}

/// The camera source only exists on phones/tablets.
bool get _hasCamera =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Opens a bottom sheet for selecting the file source for the given [category].
/// Calls [onDraftReady] with an [ItemMediaUploadDraft] when the user picks a file.
void showAttachmentSourceSheet(
  BuildContext context, {
  required String category,
  required void Function(ItemMediaUploadDraft draft) onDraftReady,
}) {
  // Starts fetching the server's upload limit while the user picks a file.
  ProviderScope.containerOf(
    context,
    listen: false,
  ).read(itemAttachmentMaxBytesProvider);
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

  /// Rejects files the backend would refuse, otherwise hands the draft on.
  /// Reports problems through the sheet's [ScaffoldMessenger].
  void _deliver(
    BuildContext context,
    ItemMediaUploadDraft draft,
    int sizeBytes,
  ) {
    if (!context.mounted) return;
    // A bigger file would only fail after a slow upload: reject it up front.
    final maxBytes =
        ProviderScope.containerOf(
          context,
          listen: false,
        ).read(itemAttachmentMaxBytesProvider).valueOrNull ??
        kItemAttachmentDefaultMaxBytes;
    if (sizeBytes > maxBytes) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.fileTooLargeAttachment)));
      Navigator.of(context).pop();
      return;
    }
    onDraftReady(draft);
  }

  void _reportPickFailure(BuildContext context, Object error) {
    debugPrint('[AttachmentSourceSheet] pick failed: $error');
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.commonActionFailed)));
  }

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    try {
      // Downscale/compress: full-resolution phone photos are 5-15 MB and
      // would hit the upload limit or crawl over mobile data.
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2560,
        maxHeight: 2560,
        imageQuality: 85,
      );
      if (file == null || !context.mounted) return;
      // On web the path is a blob URL that cannot be re-read at upload time.
      final bytes = kIsWeb ? await file.readAsBytes() : null;
      final size = bytes?.length ?? await file.length();
      if (!context.mounted) return;
      _deliver(
        context,
        ItemMediaUploadDraft(
          name: file.name,
          filePath: kIsWeb ? '' : file.path,
          type: category,
          bytes: bytes,
          mimeType: file.mimeType ?? _inferMimeType(file.name) ?? 'image/jpeg',
        ),
        size,
      );
    } catch (error) {
      if (context.mounted) _reportPickFailure(context, error);
    }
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

    try {
      final result = await FilePicker.platform.pickFiles(
        type: fileType,
        // Only pass allowedExtensions when using FileType.custom —
        // passing extensions with FileType.any throws ArgumentError (T-14-07).
        allowedExtensions: fileType == FileType.custom
            ? allowedExtensions
            : null,
        withData: kIsWeb,
      );

      if (result == null || result.files.isEmpty || !context.mounted) return;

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

      _deliver(context, draft, platformFile.size);
    } catch (error) {
      if (context.mounted) _reportPickFailure(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Determine category display name for sheet title
    final categoryName = _categoryDisplayName(l10n, category);

    return SingleChildScrollView(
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
          if (_hasCamera)
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.attachmentSourceCamera),
              onTap: () => _pickImage(context, ImageSource.camera),
            ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.attachmentSourceGallery),
            onTap: () => _pickImage(context, ImageSource.gallery),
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
