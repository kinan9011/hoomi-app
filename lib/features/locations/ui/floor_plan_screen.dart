import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/floor_plan_controller.dart';
import '../data/location_detail_controller.dart';
import '../data/locations_repository.dart';
import '../models/location_models.dart';
import 'widgets/floor_plan_canvas.dart';
import 'widgets/item_search_sheet.dart';

/// Picks an image for a floor plan. Overridable in tests.
typedef FloorPlanImagePicker = Future<XFile?> Function(ImageSource source);

final floorPlanImagePickerProvider = Provider<FloorPlanImagePicker>(
  (ref) =>
      (source) => ImagePicker().pickImage(
        source: source,
        // Re-encodes to JPEG (smaller than HEIC, which the server would
        // convert anyway) and keeps uploads well under the 10 MB limit.
        maxWidth: 4096,
        maxHeight: 4096,
        imageQuality: 90,
      ),
);

/// Server-side upload limit (`max_file_upload`, default 10 MB).
const _maxUploadBytes = 10 * 1024 * 1024;

enum _PlanAction { replace, delete }

class FloorPlanScreen extends ConsumerStatefulWidget {
  const FloorPlanScreen({
    super.key,
    required this.locationId,
    this.locationName,
  });

  final String locationId;
  final String? locationName;

  @override
  ConsumerState<FloorPlanScreen> createState() => _FloorPlanScreenState();
}

class _FloorPlanScreenState extends ConsumerState<FloorPlanScreen> {
  final TransformationController _transformController =
      TransformationController();

  FloorPlanController get _controller =>
      ref.read(floorPlanControllerProvider(widget.locationId).notifier);

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  /// The detail screen below caches `floorPlan` in its own state.
  void _refreshDetail() {
    final provider = locationDetailControllerProvider(widget.locationId);
    if (ref.exists(provider)) ref.read(provider.notifier).refreshLocation();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(floorPlanControllerProvider(widget.locationId));
    final perms = ref.watch(floorPlanPermissionsProvider);
    final plan = state.floorPlan;
    final hasFloorPlan =
        state.loadStatus == FloorPlanLoadStatus.loaded && plan != null;
    final busy =
        state.isBusy || state.mutationStatus == FloorPlanMutationStatus.saving;

    final title = widget.locationName?.trim().isNotEmpty == true
        ? l10n.locationsFloorPlanTitle(widget.locationName!.trim())
        : l10n.locationsFloorPlanFallbackTitle;

    return PopScope(
      // Leaving disposes the controller and cancels its in-flight request;
      // hold the user until the save/upload/delete has landed.
      canPop: !busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _showSnack(l10n.floorPlanSaving);
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassTopBar(
              leading: TopBarLeading.back,
              title: Text(title),
              actions: [
                // Replace and delete share a menu so the destructive one is
                // never a stray tap away.
                if (hasFloorPlan && (perms.canUpload || perms.canDelete))
                  PopupMenuButton<_PlanAction>(
                    icon: const Icon(Icons.more_horiz_rounded),
                    tooltip: l10n.locationsMoreOptions,
                    enabled: !state.isBusy,
                    onSelected: (action) => switch (action) {
                      _PlanAction.replace => _onReplace(plan),
                      _PlanAction.delete => _onDeleteFloorPlan(),
                    },
                    itemBuilder: (_) => [
                      if (perms.canUpload)
                        _menuItem(
                          _PlanAction.replace,
                          Icons.image_outlined,
                          l10n.floorPlanReplace,
                        ),
                      if (perms.canDelete)
                        _menuItem(
                          _PlanAction.delete,
                          Icons.delete_outline,
                          l10n.locationsDeleteFloorPlan,
                          color: Theme.of(context).colorScheme.error,
                        ),
                    ],
                  ),
              ],
            ),
            if (busy) const LinearProgressIndicator(minHeight: 4),
            Expanded(
              child: SafeArea(
                top: false,
                child: switch (state.loadStatus) {
                  FloorPlanLoadStatus.initial ||
                  FloorPlanLoadStatus.loading => const LoadingView(),
                  FloorPlanLoadStatus.failure => _Scrollable(
                    child: ErrorView(
                      message: l10n.locationsFloorPlanLoadError,
                      retryLabel: l10n.commonRetry,
                      onRetry: _controller.load,
                    ),
                  ),
                  FloorPlanLoadStatus.empty => _Scrollable(
                    child: EmptyStateView(
                      icon: Icons.map_outlined,
                      title: l10n.locationsFloorPlanEmpty,
                      subtitle: perms.canUpload
                          ? l10n.locationsFloorPlanEmptyBody
                          : l10n.floorPlanNoPermissionBody,
                      action: perms.canUpload
                          ? FilledButton.icon(
                              icon: const Icon(Icons.upload_outlined),
                              label: Text(l10n.locationsUploadFloorPlan),
                              onPressed: state.isBusy ? null : _onUpload,
                            )
                          : null,
                    ),
                  ),
                  FloorPlanLoadStatus.loaded when plan != null => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Hint(
                        text: state.placementMode
                            ? l10n.locationsMarkerPlacementHint
                            : perms.canEditMarkers && plan.markers.isNotEmpty
                            ? l10n.floorPlanMoveHint
                            : null,
                        placing: state.placementMode,
                      ),
                      Expanded(
                        child: FloorPlanCanvas(
                          floorPlan: plan,
                          transformController: _transformController,
                          onPlace: state.placementMode ? _onPlace : null,
                          onMarkerTap: (marker) => _onMarkerTap(marker, perms),
                          onMarkerMoved: perms.canEditMarkers
                              ? _onMarkerMoved
                              : null,
                          onImageSize: _controller.useImageSize,
                        ),
                      ),
                    ],
                  ),
                  FloorPlanLoadStatus.loaded => const LoadingView(),
                },
              ),
            ),
          ],
        ),
        // Hidden while a save / upload / delete is in flight.
        floatingActionButton:
            hasFloorPlan && perms.canEditMarkers && !state.isBusy
            ? HFab(
                icon: state.placementMode
                    ? Icons.close_rounded
                    : Icons.add_location_alt_outlined,
                label: state.placementMode
                    ? l10n.floorPlanCancelPlacement
                    : l10n.locationsAddMarker,
                onPressed: () =>
                    _controller.setPlacementMode(!state.placementMode),
              )
            : null,
      ),
    );
  }

  PopupMenuItem<_PlanAction> _menuItem(
    _PlanAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }

  Future<void> _onReplace(FloorPlan plan) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.floorPlanReplaceTitle),
        content: Text(l10n.floorPlanReplaceBody(plan.markers.length)),
        actions: [
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.floorPlanReplaceConfirm),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) await _onUpload();
  }

  Future<void> _onUpload() async {
    final l10n = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.floorPlanSourceGallery),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.floorPlanSourceCamera),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    final XFile? file;
    try {
      file = await ref.read(floorPlanImagePickerProvider)(source);
    } catch (_) {
      _showSnack(l10n.locationsFloorPlanUploadError);
      return;
    }
    if (file == null || !mounted) return;

    final name = file.name.isNotEmpty ? file.name : file.path;
    final dot = name.lastIndexOf('.');
    final ext = dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
    if (!LocationsRepository.floorPlanExtensions.contains(ext)) {
      _showSnack(l10n.floorPlanUploadUnsupported);
      return;
    }
    try {
      if (await file.length() > _maxUploadBytes) {
        _showSnack(l10n.floorPlanUploadTooLarge);
        return;
      }
    } catch (_) {
      // Size unknown; let the server decide.
    }

    final ok = await _controller.uploadFloorPlan(file.path, filename: name);
    if (!mounted) return;
    if (ok) {
      _transformController.value = Matrix4.identity();
      _refreshDetail();
      _showSnack(l10n.floorPlanUploaded);
    } else {
      final error = ref
          .read(floorPlanControllerProvider(widget.locationId))
          .mutationError;
      _showSnack(
        error is ValidationException
            ? l10n.floorPlanUploadUnsupported
            : l10n.locationsFloorPlanUploadError,
      );
    }
    _controller.resetMutationStatus();
  }

  Future<void> _onPlace(Offset normalized) async {
    _controller.setPlacementMode(false);
    final item = await showItemSearchSheet(
      context,
      locationId: widget.locationId,
    );
    if (item == null || !mounted) return;
    final ok = await _controller.addMarker(normalized, item.id, item.name);
    if (!ok && mounted) _showMarkerSaveError();
  }

  Future<void> _onMarkerMoved(String markerId, Offset normalized) async {
    final ok = await _controller.moveMarker(markerId, normalized);
    if (!ok && mounted) _showMarkerSaveError();
  }

  /// A 422 means the server rejected the marker values (L2 validation).
  void _showMarkerSaveError() {
    final l10n = AppLocalizations.of(context)!;
    final error = ref
        .read(floorPlanControllerProvider(widget.locationId))
        .mutationError;
    _showSnack(
      error is ValidationException
          ? l10n.floorPlanMarkersRejected
          : l10n.locationsFloorPlanSaveError,
    );
  }

  Future<void> _onMarkerTap(
    FloorPlanMarker marker,
    FloorPlanPermissions perms,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final name = marker.itemName?.trim().isNotEmpty == true
        ? marker.itemName!.trim()
        : l10n.floorPlanUnnamedItem;
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.lg,
                0,
                HoomiSpacing.lg,
                HoomiSpacing.sm,
              ),
              child: Text(
                name,
                style: Theme.of(sheetContext).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.open_in_new),
              title: Text(l10n.floorPlanMarkerOpenItem),
              onTap: () => Navigator.of(sheetContext).pop('open'),
            ),
            if (perms.canEditMarkers)
              ListTile(
                leading: Icon(
                  Icons.wrong_location_outlined,
                  color: Theme.of(sheetContext).colorScheme.error,
                ),
                title: Text(l10n.floorPlanMarkerRemove),
                onTap: () => Navigator.of(sheetContext).pop('remove'),
              ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    switch (action) {
      case 'open':
        await context.push(Routes.itemsDetail_(id: marker.itemId));
      case 'remove':
        await _onDeleteMarker(marker, name);
    }
  }

  Future<void> _onDeleteMarker(FloorPlanMarker marker, String name) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.locationsRemoveMarkerTitle),
        content: Text(l10n.locationsRemoveMarkerBody(name)),
        actions: [
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.locationsRemoveMarkerDismiss),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.locationsRemoveMarkerConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await _controller.deleteMarker(marker.id);
    if (!ok && mounted) _showMarkerSaveError();
  }

  Future<void> _onDeleteFloorPlan() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.locationsDeleteFloorPlanTitle),
        content: Text(l10n.locationsDeleteFloorPlanBody),
        actions: [
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.locationsDeleteFloorPlanDismiss),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.locationsDeleteFloorPlanConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await _controller.deleteFloorPlan();
    if (!mounted) return;
    if (ok) {
      _refreshDetail();
      _showSnack(l10n.floorPlanDeleted);
    } else {
      _showSnack(l10n.floorPlanDeleteError);
    }
    _controller.resetMutationStatus();
  }
}

/// Centres [child] but lets it scroll when large text makes it taller than
/// the viewport (empty / error states at 200% text on small phones).
class _Scrollable extends StatelessWidget {
  const _Scrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// Contextual hint above the canvas (placement / move help).
class _Hint extends StatelessWidget {
  const _Hint({required this.text, required this.placing});

  final String? text;
  final bool placing;

  @override
  Widget build(BuildContext context) {
    final message = text;
    if (message == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: placing,
      child: HBanner(
        icon: placing ? Icons.touch_app_outlined : Icons.info_outline_rounded,
        title: message,
        margin: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
      ),
    );
  }
}
