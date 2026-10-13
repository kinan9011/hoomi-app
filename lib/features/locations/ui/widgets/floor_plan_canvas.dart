import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/floor_plan_controller.dart';
import '../../models/location_models.dart';

/// Builds the viewable URL for a floor plan image with the token in the
/// `access_token` query parameter (the backend allows it for this route).
///
/// The canvas itself loads the image through Dio ([floorPlanImageProvider])
/// so the `X-Tenant` header and token refresh apply; this helper remains
/// for callers that need a plain URL (e.g. sharing / external viewers).
String floorPlanImageUrl({
  required String baseUrl,
  required String locationId,
  required String? authToken,
}) {
  final uri = Uri.parse(
    '$baseUrl/api/v1/locations/$locationId/floor-plan/image',
  );
  return uri
      .replace(
        queryParameters: (authToken == null || authToken.isEmpty)
            ? null
            : {'access_token': authToken},
      )
      .toString();
}

/// Zoomable floor plan with item markers.
///
/// Markers are stored in web stage units (see [floorPlanStageSize]); the
/// canvas works in image fractions (0..1) so pins stay on the same spot at
/// any zoom, viewport size or text direction (the image is never mirrored
/// in RTL). [_toImage]/[_toModel] convert between the two.
class FloorPlanCanvas extends ConsumerStatefulWidget {
  const FloorPlanCanvas({
    super.key,
    required this.floorPlan,
    required this.transformController,
    this.onPlace,
    this.onMarkerTap,
    this.onMarkerMoved,
  });

  final FloorPlan floorPlan;
  final TransformationController transformController;

  /// Called with the marker position (model units) while placing a marker;
  /// null when placement is off.
  final ValueChanged<Offset>? onPlace;
  final ValueChanged<FloorPlanMarker>? onMarkerTap;

  /// Called with the new position (model units) when a marker is dropped
  /// after a long-press drag; null disables dragging.
  final void Function(String markerId, Offset normalized)? onMarkerMoved;

  @override
  ConsumerState<FloorPlanCanvas> createState() => _FloorPlanCanvasState();
}

class _FloorPlanCanvasState extends ConsumerState<FloorPlanCanvas> {
  final GlobalKey _planKey = GlobalKey();
  String? _draggingId;
  Offset? _dragPosition;

  /// Model units per image fraction for [image]: the web stage may be
  /// smaller than 800×600 (aspect ratio, small images).
  static Offset _scale(Size image) {
    final stage = floorPlanStageSize(image);
    return Offset(
      stage.width / floorPlanStageWidth,
      stage.height / floorPlanStageHeight,
    );
  }

  static Offset _toImage(Offset model, Offset scale) => Offset(
    (model.dx / scale.dx).clamp(0.0, 1.0),
    (model.dy / scale.dy).clamp(0.0, 1.0),
  );

  static Offset _toModel(Offset image, Offset scale) =>
      Offset(image.dx * scale.dx, image.dy * scale.dy);

  Offset? _normalize(Offset globalPosition, Size planSize) {
    final box = _planKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    final local = box.globalToLocal(globalPosition);
    return Offset(
      (local.dx / planSize.width).clamp(0.0, 1.0),
      (local.dy / planSize.height).clamp(0.0, 1.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locationId = widget.floorPlan.locationId ?? '';
    final imageKey = (locationId, widget.floorPlan.id);
    final image = ref.watch(floorPlanImageProvider(imageKey));

    return image.when(
      loading: () => const LoadingView(),
      error: (_, _) => ErrorView(
        message: l10n.floorPlanImageError,
        retryLabel: l10n.commonRetry,
        onRetry: () => ref.invalidate(floorPlanImageProvider(imageKey)),
      ),
      data: (img) => LayoutBuilder(
        builder: (context, constraints) {
          final fitted = applyBoxFit(
            BoxFit.contain,
            img.size,
            constraints.biggest,
          ).destination;
          if (fitted.isEmpty) return const SizedBox.shrink();
          return InteractiveViewer(
            transformationController: widget.transformController,
            minScale: 1,
            maxScale: 6,
            boundaryMargin: const EdgeInsets.all(HoomiSpacing.xl3),
            child: Center(child: _buildPlan(context, img, fitted)),
          );
        },
      ),
    );
  }

  Widget _buildPlan(BuildContext context, FloorPlanImage img, Size size) {
    final scheme = Theme.of(context).colorScheme;
    final scale = _scale(img.size);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: widget.onPlace == null
          ? null
          : (details) => widget.onPlace!(
              _toModel(
                Offset(
                  (details.localPosition.dx / size.width).clamp(0.0, 1.0),
                  (details.localPosition.dy / size.height).clamp(0.0, 1.0),
                ),
                scale,
              ),
            ),
      child: SizedBox.fromSize(
        key: _planKey,
        size: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ColoredBox(
                color: scheme.surfaceContainerHighest,
                child: Image.memory(
                  img.bytes,
                  fit: BoxFit.fill,
                  gaplessPlayback: true,
                  excludeFromSemantics: true,
                ),
              ),
            ),
            for (final marker in widget.floorPlan.markers)
              _positionedMarker(context, marker, size, scale),
          ],
        ),
      ),
    );
  }

  Widget _positionedMarker(
    BuildContext context,
    FloorPlanMarker marker,
    Size size,
    Offset scale,
  ) {
    final home = _toImage(Offset(marker.x, marker.y), scale);
    final position = marker.id == _draggingId && _dragPosition != null
        ? _dragPosition!
        : home;
    final moved = widget.onMarkerMoved;
    // Physical left/top on purpose: image coordinates do not flip in RTL.
    return Positioned(
      left: position.dx * size.width - _MarkerPin.width / 2,
      top: position.dy * size.height - _MarkerPin.height,
      child: AnimatedBuilder(
        animation: widget.transformController,
        builder: (context, child) {
          // Keep pins a constant on-screen size while zooming; the tip
          // (bottom centre) stays anchored on its spot.
          final scale = widget.transformController.value.getMaxScaleOnAxis();
          return Transform.scale(
            scale: scale <= 0 ? 1 : 1 / scale,
            alignment: Alignment.bottomCenter,
            child: child,
          );
        },
        child: _MarkerPin(
          marker: marker,
          dragging: marker.id == _draggingId,
          onTap: widget.onMarkerTap == null
              ? null
              : () => widget.onMarkerTap!(marker),
          onLongPressStart: moved == null
              ? null
              : (details) => setState(() {
                  _draggingId = marker.id;
                  _dragPosition = _normalize(details.globalPosition, size);
                }),
          onLongPressMoveUpdate: moved == null
              ? null
              : (details) => setState(() {
                  _dragPosition =
                      _normalize(details.globalPosition, size) ?? _dragPosition;
                }),
          onLongPressEnd: moved == null
              ? null
              : (_) {
                  final target = _dragPosition;
                  setState(() {
                    _draggingId = null;
                    _dragPosition = null;
                  });
                  if (target != null && (target - home).distance > 0.002) {
                    moved(marker.id, _toModel(target, scale));
                  }
                },
        ),
      ),
    );
  }
}

class _MarkerPin extends StatelessWidget {
  const _MarkerPin({
    required this.marker,
    required this.dragging,
    this.onTap,
    this.onLongPressStart,
    this.onLongPressMoveUpdate,
    this.onLongPressEnd,
  });

  /// 48dp hit target; the pin's tip is the bottom centre.
  static const double width = 48;
  static const double height = 48;

  final FloorPlanMarker marker;
  final bool dragging;
  final VoidCallback? onTap;
  final GestureLongPressStartCallback? onLongPressStart;
  final GestureLongPressMoveUpdateCallback? onLongPressMoveUpdate;
  final GestureLongPressEndCallback? onLongPressEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final name = marker.itemName?.trim().isNotEmpty == true
        ? marker.itemName!.trim()
        : l10n.floorPlanUnnamedItem;
    return Semantics(
      button: true,
      label: l10n.floorPlanMarkerSemantics(name),
      excludeSemantics: true,
      child: Tooltip(
        message: name,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          onLongPressStart: onLongPressStart,
          onLongPressMoveUpdate: onLongPressMoveUpdate,
          onLongPressEnd: onLongPressEnd,
          child: SizedBox(
            width: width,
            height: height,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedScale(
                scale: dragging ? 1.25 : 1,
                alignment: Alignment.bottomCenter,
                duration: const Duration(milliseconds: 120),
                child: Icon(
                  Icons.location_on,
                  size: 36,
                  color: dragging ? scheme.tertiary : scheme.primary,
                  shadows: [
                    Shadow(
                      color: scheme.shadow.withValues(alpha: 0.45),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
