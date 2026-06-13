import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/hoomi_colors.dart';

/// Wraps [CachedNetworkImage] with a shimmer placeholder, error fallback, and
/// optional thumbnail resize parameters (`?w=WIDTH&q=QUALITY`) appended to the
/// URL when the backend supports image resizing.
class HoomiNetworkImage extends StatelessWidget {
  const HoomiNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.thumbWidth,
    this.thumbQuality = 80,
    this.errorWidget,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// When non-null, appends `?w=thumbWidth&q=thumbQuality` to [url] unless the
  /// URL already contains query parameters.
  final int? thumbWidth;
  final int thumbQuality;

  /// Custom error widget. Defaults to a broken-image icon on [HoomiColors.surfaceAlt].
  final Widget? errorWidget;

  String get _resolvedUrl {
    if (thumbWidth == null || url.contains('?')) return url;
    return '$url?w=$thumbWidth&q=$thumbQuality';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return CachedNetworkImage(
      imageUrl: _resolvedUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: colors.surfaceAlt,
        highlightColor: colors.bgRaised,
        child: Container(
          width: width,
          height: height,
          color: colors.surfaceAlt,
        ),
      ),
      errorWidget: (context, url, error) =>
          errorWidget ??
          Container(
            width: width,
            height: height,
            color: colors.surfaceAlt,
            child: Icon(
              Icons.broken_image_outlined,
              color: colors.inkMuted,
            ),
          ),
    );
  }
}
