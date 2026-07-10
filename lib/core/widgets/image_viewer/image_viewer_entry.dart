import 'package:flutter/material.dart';

import 'image_actions.dart';
import 'image_viewer.dart';
import 'viewer_image.dart';

/// Static entry point that any caller can use to open the fullscreen viewer.
///
/// Pass a single [ViewerImage] for one image, or a list for a swipeable
/// gallery. The viewer is pushed with a fade transition and a black scrim.
class ImageViewer {
  ImageViewer._();

  static Future<void> open(
    BuildContext context, {
    required List<ViewerImage> images,
    int initialIndex = 0,
    Future<bool> Function(ImageEditResult result)? onEdit,
    Future<void> Function()? onSetPrimary,
  }) {
    assert(images.isNotEmpty, 'ImageViewer.open needs at least one image');
    return Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        transitionDuration: const Duration(milliseconds: 220),
        reverseTransitionDuration: const Duration(milliseconds: 180),
        pageBuilder: (_, _, _) => ImageViewerScreen(
          images: images,
          initialIndex: initialIndex,
          onEdit: onEdit,
          onSetPrimary: onSetPrimary,
        ),
        transitionsBuilder: (_, anim, _, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  /// Convenience for a single image.
  static Future<void> openOne(
    BuildContext context, {
    required ViewerImage image,
    Future<bool> Function(ImageEditResult result)? onEdit,
    Future<void> Function()? onSetPrimary,
  }) =>
      open(
        context,
        images: [image],
        onEdit: onEdit,
        onSetPrimary: onSetPrimary,
      );
}