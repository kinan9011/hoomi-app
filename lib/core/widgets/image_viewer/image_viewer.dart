import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../l10n/app_localizations.dart';
import 'image_actions.dart';
import 'viewer_image.dart';

/// Fullscreen pinch-to-zoom image viewer with download + crop/rotate actions.
/// Push via [ImageViewer.open] — never construct directly outside the entry.
class ImageViewerScreen extends StatefulWidget {
  const ImageViewerScreen({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  final List<ViewerImage> images;
  final int initialIndex;

  @override
  State<ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends State<ImageViewerScreen> {
  late final PageController _controller;
  late int _index;
  // File overrides keyed by heroTag — when the user crops an image, swap its
  // bytes locally without touching the original list.
  final Map<Object, File> _localOverrides = {};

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
    if (result.heroTag != null) {
      setState(() => _localOverrides[result.heroTag!] = result.file);
    }
  }

  Future<void> _onDownload() =>
      saveImageToGallery(context, image: _current);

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
            child: _ViewerImageView(
              image: image,
              localOverride: image.heroTag != null
                  ? _localOverrides[image.heroTag!]
                  : null,
            ),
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

/// Resolves [ViewerImage] → either a local override file (post-edit), the
/// on-disk file, or the network cache. We bypass `CachedNetworkImage`'s
/// widget and use `Image.file` / `Image.network` directly because PhotoView
/// needs an `ImageProvider`, and the simplest way to get one for both modes
/// is to point at the cached file from `resolveLocalFile`.
class _ViewerImageView extends StatelessWidget {
  const _ViewerImageView({required this.image, this.localOverride});

  final ViewerImage image;
  final File? localOverride;

  @override
  Widget build(BuildContext context) {
    if (localOverride != null) {
      return Image.file(localOverride!, fit: BoxFit.contain);
    }
    if (image.isLocal) {
      return Image.file(File(image.filePath!), fit: BoxFit.contain);
    }
    // Network: hand PhotoView the resolved network URL with the access_token
    // query string so the backend lets the request through.
    final uri = Uri.parse(image.url!);
    final query = <String, String>{
      ...uri.queryParameters,
      if (image.accessToken != null && image.accessToken!.isNotEmpty)
        'access_token': image.accessToken!,
    };
    return Image.network(
      uri.replace(queryParameters: query).toString(),
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(
          child: CircularProgressIndicator(color: Colors.white70),
        );
      },
      errorBuilder: (context, error, stack) => const Center(
        child: Icon(Icons.broken_image_outlined,
            color: Colors.white54, size: 48),
      ),
    );
  }
}