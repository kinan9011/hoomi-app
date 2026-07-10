import 'dart:io';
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

/// Open the in-app cropper and return the cropped file, or null if cancelled.
Future<ImageEditResult?> editImageCropRotate(
  BuildContext context, {
  required ViewerImage image,
}) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    final source = await resolveLocalFile(image);
    final tmp = await _copyToTemp(source);
    if (!context.mounted) return null;
    final cropped = await Navigator.of(context).push<File?>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _CropScreen(source: tmp, l10n: l10n),
      ),
    );
    if (cropped == null) return null;
    return ImageEditResult(file: cropped, heroTag: image.heroTag);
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
      final out = File(p.join(
        dir.path,
        'crop_${DateTime.now().millisecondsSinceEpoch}.jpg',
      ));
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
            tooltip: 'Rotate left',
            icon: const Icon(Icons.rotate_left),
            onPressed: _busy ? null : () => _controller.rotateLeft(),
          ),
          IconButton(
            tooltip: 'Rotate right',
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