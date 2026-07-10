import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Source for the fullscreen image viewer.
///
/// `url` is used for network images (with optional [accessToken] that the
/// viewer appends as `access_token=` for backend compatibility — same trick
/// `HoomiNetworkImage` uses). `filePath` is used for local files (already on
/// disk from a draft picker). Exactly one of [url] / [filePath] must be set.
@immutable
class ViewerImage {
  const ViewerImage.url(this.url, {this.heroTag, this.accessToken})
    : filePath = null;

  const ViewerImage.file(this.filePath, {this.heroTag})
    : url = null,
      accessToken = null;

  final String? url;
  final String? filePath;
  final String? accessToken;

  /// Hero tag shared between the thumbnail and the fullscreen viewer.
  /// Optional — only needed when the caller wants the shared-element animation.
  final Object? heroTag;

  bool get isNetwork => url != null;
  bool get isLocal => filePath != null;

  @override
  bool operator ==(Object other) =>
      other is ViewerImage &&
      other.url == url &&
      other.filePath == filePath &&
      other.accessToken == accessToken &&
      other.heroTag == heroTag;

  @override
  int get hashCode => Object.hash(url, filePath, accessToken, heroTag);
}

/// Resolves the on-disk path used by the viewer for download/edit.
/// Network sources require a cache lookup; local sources are already on disk.
Future<File> resolveLocalFile(ViewerImage image) async {
  if (image.isLocal) {
    return File(image.filePath!);
  }
  // Network → reuse cached_network_image's default manager so we don't
  // re-download if the thumbnail already populated the cache.
  final cache = DefaultCacheManager();
  final file = await cache.getSingleFile(image.url!);
  return file;
}