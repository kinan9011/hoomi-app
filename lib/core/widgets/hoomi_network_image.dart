import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/custom_headers.dart';
import '../api/dio_provider.dart';
import '../../l10n/app_localizations.dart';
import '../logging/logs.dart';
import '../theme/hoomi_colors.dart';
import 'shimmer_box.dart';

/// Wraps [CachedNetworkImage] with a shimmer placeholder, error fallback, and
/// optional thumbnail resize parameters (`?w=WIDTH&q=QUALITY`) appended to the
/// URL when the backend supports image resizing. Passes the auth token as the
/// `access_token` query parameter — the backend's attachment endpoints accept
/// it explicitly, and it's reliable across `http`/`CachedNetworkImage` which
/// can't run Dio interceptors that would attach Authorization headers.
class HoomiNetworkImage extends ConsumerWidget {
  const HoomiNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.thumbWidth,
    this.thumbQuality = 80,
    this.errorWidget,
    this.onTap,
    this.heroTag,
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

  /// Optional tap callback — when set, the image becomes tappable and routes
  /// the user into the fullscreen viewer (via the caller-supplied action).
  final VoidCallback? onTap;

  /// Optional hero tag shared with the fullscreen viewer for the
  /// shared-element animation.
  final Object? heroTag;

  String _resolvedUrl({String? accessToken}) {
    final uri = Uri.parse(url);
    final query = <String, String>{
      ...uri.queryParameters,
      if (thumbWidth != null) 'w': '$thumbWidth',
      'q': '$thumbQuality',
      if (accessToken != null && accessToken.isNotEmpty)
        'access_token': accessToken,
    };
    return uri.replace(queryParameters: query).toString();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final token = ref.watch(activeAuthTokenProvider);
    final resolvedUrl = _resolvedUrl(accessToken: token);

    Widget image = CachedNetworkImage(
      imageUrl: resolvedUrl,
      httpHeaders: serverImageHeaders(ref, url),
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => ShimmerBox(
        baseColor: colors.surfaceAlt,
        highlightColor: colors.bgRaised,
        child: Container(
          width: width,
          height: height,
          color: colors.surfaceAlt,
        ),
      ),
      errorWidget: (context, url, error) {
        // Log the caller's URL, never [url]: the resolved one carries the
        // access token in its query string.
        printError(
          error,
          null,
          '[HoomiNetworkImage] failed to load ${this.url}',
        );
        return errorWidget ??
            Semantics(
              image: true,
              label: AppLocalizations.of(context)?.imageViewerLoadFailed,
              child: Container(
                width: width,
                height: height,
                alignment: Alignment.center,
                color: colors.surfaceAlt,
                child: Icon(
                  Icons.broken_image_outlined,
                  color: colors.inkMuted,
                ),
              ),
            );
      },
    );

    if (heroTag != null) {
      image = Hero(tag: heroTag!, child: image);
    }

    if (onTap != null) {
      image = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: image,
      );
    }

    return image;
  }
}
