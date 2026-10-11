import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/floor_plan_controller.dart';
import '../models/location_models.dart';
import 'widgets/floor_plan_canvas.dart';
import 'widgets/item_search_sheet.dart';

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
  Size? _imageSize;

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(floorPlanControllerProvider(widget.locationId));
    final controller = ref.read(
      floorPlanControllerProvider(widget.locationId).notifier,
    );
    final hasFloorPlan =
        state.loadStatus == FloorPlanLoadStatus.loaded &&
        state.floorPlan != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.locationName != null
              ? l10n.locationsFloorPlanTitle(widget.locationName!)
              : l10n.locationsFloorPlanFallbackTitle,
        ),
        actions: [
          if (hasFloorPlan)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              color: Theme.of(context).colorScheme.error,
              tooltip: l10n.locationsDeleteFloorPlan,
              onPressed: () =>
                  _onDeleteFloorPlan(context, controller, state.floorPlan!),
            ),
        ],
      ),
      body: switch (state.loadStatus) {
        FloorPlanLoadStatus.initial ||
        FloorPlanLoadStatus.loading => const LoadingView(),
        FloorPlanLoadStatus.failure => ErrorView(
          message: l10n.locationsFloorPlanLoadError,
        ),
        FloorPlanLoadStatus.empty => _EmptyFloorPlanView(
          onUpload: () => _onUpload(controller),
        ),
        FloorPlanLoadStatus.loaded => FloorPlanCanvas(
          floorPlan: state.floorPlan!,
          transformController: _transformController,
          imageSize: _imageSize,
          onImageSizeResolved: (size) => setState(() => _imageSize = size),
          onTap: state.placementMode ? _onCanvasTap : null,
          onDeleteMarker: (id) =>
              _onDeleteMarker(context, controller, id, state),
        ),
      },
      floatingActionButton: hasFloorPlan
          ? FloatingActionButton.extended(
              onPressed: () {
                controller.togglePlacementMode();
                if (!state.placementMode) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.locationsMarkerPlacementHint),
                      duration: const Duration(seconds: 4),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.add_location_alt_outlined),
              label: Text(l10n.locationsAddMarker),
              backgroundColor: Theme.of(context).colorScheme.primary,
            )
          : null,
    );
  }

  Future<void> _onUpload(FloorPlanController controller) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    await controller.uploadFloorPlan(file.path);
    if (!mounted) return;
    final state = ref.read(floorPlanControllerProvider(widget.locationId));
    if (state.mutationStatus == FloorPlanMutationStatus.failure) {
      final detail = state.mutationError?.toString() ?? 'unknown error';
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Floor plan upload failed: $detail'),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 6),
          ),
        );
      controller.resetMutationStatus();
    }
  }

  Future<void> _onCanvasTap(Offset normalized) async {
    final controller = ref.read(
      floorPlanControllerProvider(widget.locationId).notifier,
    );
    controller.togglePlacementMode(); // exit placement mode
    final item = await showItemSearchSheet(
      context,
      locationId: widget.locationId,
    );
    if (item == null || !mounted) return;
    await controller.addMarker(normalized, item.id, item.name);
  }

  Future<void> _onDeleteMarker(
    BuildContext ctx,
    FloorPlanController controller,
    String markerId,
    FloorPlanState state,
  ) async {
    final l10n = AppLocalizations.of(ctx)!;
    final marker = state.floorPlan?.markers
        .where((m) => m.id == markerId)
        .firstOrNull;
    final markerName = marker?.itemName ?? '';

    final confirmed = await showDialog<bool>(
      context: ctx,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.locationsRemoveMarkerTitle),
        content: Text(l10n.locationsRemoveMarkerBody(markerName)),
        actions: [
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.locationsRemoveMarkerDismiss),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.locationsRemoveMarkerConfirm),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.deleteMarker(markerId);
    }
  }

  Future<void> _onDeleteFloorPlan(
    BuildContext ctx,
    FloorPlanController controller,
    FloorPlan plan,
  ) async {
    final l10n = AppLocalizations.of(ctx)!;
    final confirmed = await showDialog<bool>(
      context: ctx,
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
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.locationsDeleteFloorPlanConfirm),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.deleteFloorPlan();
      if (mounted) context.pop();
    }
  }
}

class _EmptyFloorPlanView extends StatelessWidget {
  const _EmptyFloorPlanView({required this.onUpload});

  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: HoomiSpacing.xl3,
          horizontal: HoomiSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.map_outlined,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.locationsFloorPlanEmpty,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.locationsFloorPlanEmptyBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton.icon(
              icon: const Icon(Icons.upload_outlined),
              label: Text(l10n.locationsUploadFloorPlan),
              onPressed: onUpload,
            ),
          ],
        ),
      ),
    );
  }
}
