import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../logging/logs.dart';
import 'viewer_image.dart';

/// Result of an edit (crop/rotate) action — the new file plus a hero tag so
/// the caller can refresh its thumbnail.
class ImageEditResult {
  const ImageEditResult({required this.file, required this.heroTag});
  final File file;
  final Object? heroTag;
}

/// Save the image to the device gallery. Surfaces success/failure via a
/// snackbar; never throws.
Future<void> saveImageToGallery(
  BuildContext context, {
  required ViewerImage image,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final file = await resolveLocalFile(image);
    await Gal.putImage(file.path, album: 'Hoomi');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.imageViewerDownloaded)),
    );
  } on GalException catch (e) {
    printError(e, null, '[ImageViewer] gal failed');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.imageViewerDownloadFailed)),
    );
  } catch (e, st) {
    printError(e, st, '[ImageViewer] saveImageToGallery');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.imageViewerDownloadFailed)),
    );
  }
}

/// Open the native cropper and return the cropped file, or null if cancelled.
Future<ImageEditResult?> editImageCropRotate(
  BuildContext context, {
  required ViewerImage image,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final source = await resolveLocalFile(image);
    // Copy to a temp file so the cache file isn't held open on Android while
    // the native cropper reads it.
    final tmp = await _copyToTemp(source);

    final cropped = await ImageCropper().cropImage(
      sourcePath: tmp.path,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: 95,
      uiSettings: kIsWeb
          ? []
          : [
              AndroidUiSettings(
                toolbarTitle: l10n.imageViewerEditTooltip,
                lockAspectRatio: false,
                initAspectRatio: CropAspectRatioPreset.original,
              ),
              IOSUiSettings(title: l10n.imageViewerEditTooltip),
            ],
    );
    if (cropped == null) return null;
    return ImageEditResult(file: File(cropped.path), heroTag: image.heroTag);
  } catch (e, st) {
    printError(e, st, '[ImageViewer] editImageCropRotate');
    if (!context.mounted) return null;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.imageViewerEditFailed)),
    );
    return null;
  }
}

Future<File> _copyToTemp(File source) async {
  final dir = await getTemporaryDirectory();
  final ext = p.extension(source.path).isEmpty ? '.jpg' : p.extension(source.path);
  final dest = File(p.join(
    dir.path,
    'edit_${DateTime.now().millisecondsSinceEpoch}$ext',
  ));
  return source.copy(dest.path);
}