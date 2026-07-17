import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../l10n/app_localizations.dart';
import '../../logging/logs.dart';
import 'image_actions.dart';
import 'viewer_image.dart';

/// Fullscreen pinch-to-zoom image viewer with download + crop/rotate actions.
/// Push via [ImageViewer.open] — never construct directly outside the entry.
class ImageViewerScreen extends StatefulWidget {
  const ImageViewerScreen({
    super.key,
    required this.images,
    required this.initialIndex,
    this.onEdit,
    this.onSetPrimary,
  });

  final List<ViewerImage> images;
  final int initialIndex;

  /// Called after a successful crop. Implementations push the new bytes to
  /// the backend and return `true` on success. Returning `false` (or
  /// throwing) makes the viewer restore the pre-edit bytes from
  /// [ImageEditResult.originalBytes]. The viewer applies / reverts the local
  /// cache itself — do not call [ImageEditResult.apply] / [ImageEditResult.revert]
  /// from this callback.
  final Future<bool> Function(ImageEditResult result)? onEdit;

  /// Called when the user taps the AppBar star on the currently-visible
  /// image. The viewer pops itself after the future resolves so the caller
  /// can re-render with the updated primary state. When `null` the star is
  /// hidden — callers without a primary-photo concept should leave this null.
  final Future<void> Function()? onSetPrimary;

  @override
  State<ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends State<ImageViewerScreen> {
  late final PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.images.length - 1);
    _controller = PageController(initialPage: _index);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    _controller.dispose();
    super.dispose();
  }

  ViewerImage get _current => widget.images[_index];

  Future<void> _onEdit() async {
    final result = await editImageCropRotate(context, image: _current);
    if (result == null || !mounted) return;
    bool ok = true;
    try {
      ok = await (widget.onEdit?.call(result) ?? Future.value(true));
    } catch (e, st) {
      printError(e, st, '[ImageViewer] onEdit threw');
      ok = false;
    }
    try {
      if (ok) {
        await result.apply();
        if (_current.isNetwork) {
          await DefaultCacheManager().removeFile(resolveNetworkUrl(_current));
        }
      } else {
        await result.revert();
      }
    } finally {
      await result.dispose();
    }
    if (mounted) setState(() {});
  }

  Future<void> _onDownload() => saveImageToGallery(context, image: _current);

  Future<void> _onSetPrimary() async {
    final cb = widget.onSetPrimary;
    if (cb == null) return;
    await cb();
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          tooltip: l10n.imageViewerCloseTooltip,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (widget.onSetPrimary != null)
            IconButton(
              tooltip: _current.isPrimary
                  ? l10n.primaryPhotoTooltip
                  : l10n.setPrimaryPhotoTooltip,
              icon: Icon(
                _current.isPrimary ? Icons.star : Icons.star_border,
                color: Colors.amber,
              ),
              onPressed: _onSetPrimary,
            ),
          IconButton(
            tooltip: l10n.imageViewerEditTooltip,
            icon: const Icon(Icons.crop_rotate),
            onPressed: _onEdit,
          ),
          IconButton(
            tooltip: l10n.imageViewerDownloadTooltip,
            icon: const Icon(Icons.download_outlined),
            onPressed: _onDownload,
          ),
        ],
      ),
      body: PhotoViewGallery.builder(
        pageController: _controller,
        itemCount: widget.images.length,
        onPageChanged: (i) => setState(() => _index = i),
        backgroundDecoration: const BoxDecoration(color: Colors.black),
        scrollPhysics: const BouncingScrollPhysics(),
        builder: (context, i) {
          final image = widget.images[i];
          return PhotoViewGalleryPageOptions.customChild(
            heroAttributes: image.heroTag != null
                ? PhotoViewHeroAttributes(tag: image.heroTag!)
                : null,
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 4,
            child: _ViewerImageView(image: image),
          );
        },
      ),
      bottomNavigationBar: widget.images.length > 1
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Semantics(
                  label: l10n.imageViewerPageLabel(
                    _index + 1,
                    widget.images.length,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(widget.images.length, (i) {
                      final selected = i == _index;
                      return Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected ? Colors.white : Colors.white38,
                        ),
                      );
                    }),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

/// Resolves [ViewerImage] → the on-disk file or the network cache. We bypass
/// `CachedNetworkImage`'s widget and use `Image.file` / `Image.network`
/// directly because PhotoView needs an `ImageProvider`, and the simplest way
/// to get one for both modes is to point at the cached file from
/// `resolveLocalFile`. Edits write to that same path, so this view picks up
/// new bytes on rebuild without any extra plumbing.
class _ViewerImageView extends StatelessWidget {
  const _ViewerImageView({required this.image});

  final ViewerImage image;

  @override
  Widget build(BuildContext context) {
    if (image.isLocal) {
      return Image.file(File(image.filePath!), fit: BoxFit.contain);
    }
    // Network: hand PhotoView the resolved network URL with the access_token
    // query string so the backend lets the request through. Same URL builder
    // that `resolveLocalFile` uses — keep them in sync via `resolveNetworkUrl`.
    return Image.network(
      resolveNetworkUrl(image),
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(
          child: CircularProgressIndicator(color: Colors.white70),
        );
      },
      errorBuilder: (context, error, stack) => const Center(
        child: Icon(
          Icons.broken_image_outlined,
          color: Colors.white54,
          size: 48,
        ),
      ),
    );
  }
}
