import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crop_image/crop_image.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../logging/logs.dart';
import 'viewer_image.dart';

/// Result of an edit (crop/rotate) action. The viewer owns the cache lifecycle:
/// it captures the canonical path + pre-edit bytes up front, then calls
/// [apply] on success or [revert] on failure. [dispose] cleans the cropped
/// temp file when the viewer is done.
class ImageEditResult {
  ImageEditResult._({
    required this.croppedFile,
    required this.canonicalFile,
    required this.originalBytes,
    required this.heroTag,
    required this.wasPrimary,
  });

  factory ImageEditResult.fromParts({
    required File croppedFile,
    required File canonicalFile,
    required Uint8List originalBytes,
    required Object? heroTag,
    required bool wasPrimary,
  }) => ImageEditResult._(
    croppedFile: croppedFile,
    canonicalFile: canonicalFile,
    originalBytes: originalBytes,
    heroTag: heroTag,
    wasPrimary: wasPrimary,
  );

  final File croppedFile;
  final File canonicalFile;
  final Uint8List originalBytes;
  final Object? heroTag;

  /// True if the attachment being edited was the item's primary photo. The
  /// caller's upload path forwards this into the `primary` form field so the
  /// replacement attachment inherits primary status — without it, the upload
  /// defaults to non-primary and the item ends up with no primary photo.
  final bool wasPrimary;

  /// Write the cropped bytes over the canonical file.
  Future<void> apply() async {
    await canonicalFile.writeAsBytes(
      await croppedFile.readAsBytes(),
      flush: true,
    );
  }

  /// Restore the bytes captured before the edit.
  Future<void> revert() async {
    await canonicalFile.writeAsBytes(originalBytes, flush: true);
  }

  /// Best-effort cleanup of the cropped temp file.
  Future<void> dispose() async {
    try {
      if (await croppedFile.exists()) await croppedFile.delete();
    } catch (e, st) {
      printError(e, st, '[ImageViewer] edit dispose');
    }
  }
}

/// Save the image to the device gallery. Surfaces success/failure via a
/// snackbar; never throws.
Future<void> saveImageToGallery(
  BuildContext context, {
  required ViewerImage image,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final file = await resolveLocalFile(
      image,
      headers: viewerImageHeaders(context, image),
    );
    await Gal.putImage(file.path, album: 'Hoomi');
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.imageViewerDownloaded)));
  } on GalException catch (e) {
    printError(e, null, '[ImageViewer] gal failed');
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.imageViewerDownloadFailed)));
  } catch (e, st) {
    printError(e, st, '[ImageViewer] saveImageToGallery');
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.imageViewerDownloadFailed)));
  }
}

/// Open the in-app cropper and return a pending [ImageEditResult], or null if
/// cancelled. The viewer (not this function) decides whether to [apply] or
/// [revert] based on whether the caller-managed backend upload succeeded.
Future<ImageEditResult?> editImageCropRotate(
  BuildContext context, {
  required ViewerImage image,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final canonical = await resolveLocalFile(
      image,
      headers: viewerImageHeaders(context, image),
    );
    final originalBytes = await canonical.readAsBytes();
    final tmp = await _copyToTemp(canonical);
    if (!context.mounted) return null;
    final cropped = await Navigator.of(context).push<File?>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _CropScreen(source: tmp, l10n: l10n),
      ),
    );
    if (cropped == null) {
      try {
        if (await tmp.exists()) await tmp.delete();
      } catch (_) {}
      return null;
    }
    return ImageEditResult.fromParts(
      croppedFile: cropped,
      canonicalFile: canonical,
      originalBytes: originalBytes,
      heroTag: image.heroTag,
      wasPrimary: image.wasPrimary,
    );
  } catch (e, st) {
    printError(e, st, '[ImageViewer] editImageCropRotate');
    if (!context.mounted) return null;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.imageViewerEditFailed)));
    return null;
  }
}

Future<File> _copyToTemp(File source) async {
  final dir = await getTemporaryDirectory();
  final ext = p.extension(source.path).isEmpty
      ? '.jpg'
      : p.extension(source.path);
  final dest = File(
    p.join(dir.path, 'edit_${DateTime.now().millisecondsSinceEpoch}$ext'),
  );
  return source.copy(dest.path);
}

/// Full-screen cropper. Pure Dart (crop_image widget), no native bridge — keeps
/// us off the broken `image_cropper` path that crashed via FileUriExposed on
/// modern targetSdk.
class _CropScreen extends StatefulWidget {
  const _CropScreen({required this.source, required this.l10n});
  final File source;
  final AppLocalizations l10n;

  @override
  State<_CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends State<_CropScreen> {
  final _controller = CropController();
  bool _busy = false;

  Future<void> _confirm() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final ui.Image bitmap = await _controller.croppedBitmap();
      final raw = await bitmap.toByteData(format: ui.ImageByteFormat.png);
      if (raw == null) throw StateError('croppedBitmap produced no bytes');
      final decoded = img.decodePng(raw.buffer.asUint8List());
      if (decoded == null) throw StateError('decodePng returned null');
      final jpg = img.encodeJpg(decoded, quality: 95);
      final dir = await getTemporaryDirectory();
      final out = File(
        p.join(dir.path, 'crop_${DateTime.now().millisecondsSinceEpoch}.jpg'),
      );
      await out.writeAsBytes(jpg, flush: true);
      if (!mounted) return;
      Navigator.of(context).pop(out);
    } catch (e, st) {
      printError(e, st, '[ImageViewer] crop confirm');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.l10n.imageViewerEditFailed)),
      );
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(widget.l10n.imageViewerEditTooltip),
        actions: [
          IconButton(
            tooltip: widget.l10n.imageViewerRotateLeft,
            icon: const Icon(Icons.rotate_left),
            onPressed: _busy ? null : () => _controller.rotateLeft(),
          ),
          IconButton(
            tooltip: widget.l10n.imageViewerRotateRight,
            icon: const Icon(Icons.rotate_right),
            onPressed: _busy ? null : () => _controller.rotateRight(),
          ),
          TextButton(
            onPressed: _busy ? null : _confirm,
            child: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    widget.l10n.imageViewerEditConfirm,
                    style: const TextStyle(color: Colors.white),
                  ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: CropImage(
          controller: _controller,
          image: Image.file(widget.source, fit: BoxFit.contain),
          gridColor: Colors.white,
          scrimColor: Colors.black54,
          alwaysShowThirdLines: true,
        ),
      ),
    );
  }
}
