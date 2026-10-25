import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/locations_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

enum FloorPlanLoadStatus { initial, loading, loaded, empty, failure }

enum FloorPlanMutationStatus {
  idle,
  uploading,
  saving,
  deleting,
  success,
  failure,
}

/// Which mutation produced the current [FloorPlanState.mutationError], so
/// the screen can pick the right message.
enum FloorPlanMutationKind { upload, markers, delete }

class FloorPlanState {
  const FloorPlanState({
    required this.loadStatus,
    required this.mutationStatus,
    this.floorPlan,
    required this.placementMode,
    this.error,
    this.mutationError,
    this.mutationKind,
  });

  const FloorPlanState.initial()
    : loadStatus = FloorPlanLoadStatus.initial,
      mutationStatus = FloorPlanMutationStatus.idle,
      floorPlan = null,
      placementMode = false,
      error = null,
      mutationError = null,
      mutationKind = null;

  final FloorPlanLoadStatus loadStatus;
  final FloorPlanMutationStatus mutationStatus;
  final FloorPlan? floorPlan;
  final bool placementMode;
  final Object? error;
  final Object? mutationError;
  final FloorPlanMutationKind? mutationKind;

  bool get isBusy =>
      mutationStatus == FloorPlanMutationStatus.uploading ||
      mutationStatus == FloorPlanMutationStatus.deleting;

  FloorPlanState copyWith({
    FloorPlanLoadStatus? loadStatus,
    FloorPlanMutationStatus? mutationStatus,
    FloorPlan? floorPlan,
    bool clearFloorPlan = false,
    bool? placementMode,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
    FloorPlanMutationKind? mutationKind,
  }) {
    return FloorPlanState(
      loadStatus: loadStatus ?? this.loadStatus,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      floorPlan: clearFloorPlan ? null : (floorPlan ?? this.floorPlan),
      placementMode: placementMode ?? this.placementMode,
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      mutationKind: mutationKind ?? this.mutationKind,
    );
  }
}

class FloorPlanController extends StateNotifier<FloorPlanState> {
  FloorPlanController({
    required LocationsRepository repository,
    required String locationId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _locationId = locationId,
       _cancelToken = cancelToken,
       super(const FloorPlanState.initial());

  final LocationsRepository _repository;
  final String _locationId;
  final CancelToken _cancelToken;

  /// Marker PUTs replace the whole list, so they must reach the server in
  /// the order the user made them; each save waits for the previous one.
  Future<void> _markerSaves = Future<void>.value();

  /// Applies [change] unless the provider is already disposed (screen
  /// popped or group switched while a request was in flight). Reading
  /// `state` after dispose throws, so the read happens inside the guard.
  void _update(FloorPlanState Function(FloorPlanState) change) {
    if (mounted) state = change(state);
  }

  int _markersVersion = 0;

  Future<void> load() async {
    _update(
      (s) =>
          s.copyWith(loadStatus: FloorPlanLoadStatus.loading, clearError: true),
    );
    try {
      final plan = await _repository.fetchFloorPlan(
        _locationId,
        cancelToken: _cancelToken,
      );
      if (plan == null) {
        _update(
          (s) => s.copyWith(
            loadStatus: FloorPlanLoadStatus.empty,
            clearFloorPlan: true,
            placementMode: false,
          ),
        );
      } else {
        _update(
          (s) => s.copyWith(
            loadStatus: FloorPlanLoadStatus.loaded,
            floorPlan: plan.copyWith(locationId: _locationId),
          ),
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] load failed');
      _update(
        (s) => s.copyWith(loadStatus: FloorPlanLoadStatus.failure, error: e),
      );
    } catch (error) {
      printError(error, null, '[FloorPlanController] load failed');
      _update(
        (s) =>
            s.copyWith(loadStatus: FloorPlanLoadStatus.failure, error: error),
      );
    }
  }

  /// Uploads a new image, replacing any existing plan. Replacing keeps the
  /// markers (the server returns them with the new image).
  Future<bool> uploadFloorPlan(String filePath, {String? filename}) async {
    if (state.isBusy) return false;
    _update(
      (s) => s.copyWith(
        mutationStatus: FloorPlanMutationStatus.uploading,
        clearMutationError: true,
        placementMode: false,
      ),
    );
    try {
      final result = await _repository.uploadFloorPlan(
        _locationId,
        filePath,
        filename: filename,
        cancelToken: _cancelToken,
      );
      _update(
        (s) => s.copyWith(
          mutationStatus: FloorPlanMutationStatus.success,
          floorPlan: result.copyWith(locationId: _locationId),
          loadStatus: FloorPlanLoadStatus.loaded,
        ),
      );
      return true;
    } on QueuedOfflineException {
      // Saved offline: show the plan from the cache; the outbox sends it.
      return _showQueuedPlan(FloorPlanMutationKind.upload);
    } catch (error) {
      return _fail(error, FloorPlanMutationKind.upload);
    }
  }

  /// Legacy plans (markersVersion 0) hold web stage pixels; once the image
  /// size is known they become image fractions, which every save sends.
  void useImageSize(Size image) {
    final plan = state.floorPlan;
    if (plan == null || plan.markersVersion >= floorPlanMarkersFractions) {
      return;
    }
    _update((s) => s.copyWith(floorPlan: plan.withImageFractions(image)));
  }

  /// [normalizedPosition] is a 0..1 fraction of the image.
  Future<bool> addMarker(
    Offset normalizedPosition,
    String itemId,
    String? itemName,
  ) {
    final marker = FloorPlanMarker(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      x: normalizedPosition.dx.clamp(0.0, 1.0),
      y: normalizedPosition.dy.clamp(0.0, 1.0),
      itemId: itemId,
      itemName: itemName,
    );
    return _saveMarkers((markers) => [...markers, marker]);
  }

  Future<bool> moveMarker(String markerId, Offset normalizedPosition) {
    return _saveMarkers(
      (markers) => [
        for (final m in markers)
          m.id == markerId
              ? m.copyWith(
                  x: normalizedPosition.dx.clamp(0.0, 1.0),
                  y: normalizedPosition.dy.clamp(0.0, 1.0),
                )
              : m,
      ],
    );
  }

  Future<bool> deleteMarker(String markerId) {
    return _saveMarkers(
      (markers) =>
          markers.where((m) => m.id != markerId).toList(growable: false),
    );
  }

  /// Applies [change] optimistically, then PUTs the full list. On failure
  /// the previous list is restored.
  Future<bool> _saveMarkers(
    List<FloorPlanMarker> Function(List<FloorPlanMarker>) change,
  ) {
    final plan = state.floorPlan;
    if (plan == null) return Future.value(false);
    final previous = plan.markers;
    final next = List<FloorPlanMarker>.unmodifiable(change(previous));
    final version = ++_markersVersion;
    _update(
      (s) => s.copyWith(
        floorPlan: plan.copyWith(markers: next),
        mutationStatus: FloorPlanMutationStatus.saving,
        clearMutationError: true,
      ),
    );
    final completer = Completer<bool>();
    _markerSaves = _markerSaves.then((_) async {
      try {
        final saved = await _repository.updateFloorPlanMarkers(
          _locationId,
          next,
          cancelToken: _cancelToken,
        );
        if (version == _markersVersion) {
          _update(
            (s) => s.copyWith(
              mutationStatus: FloorPlanMutationStatus.success,
              floorPlan: saved?.copyWith(locationId: _locationId),
            ),
          );
        }
        completer.complete(true);
      } on QueuedOfflineException {
        // Saved offline; the outbox sends it when the connection is back.
        if (version == _markersVersion) {
          _update(
            (s) => s.copyWith(mutationStatus: FloorPlanMutationStatus.success),
          );
        }
        completer.complete(true);
      } catch (error) {
        // Roll back only if no newer edit replaced our optimistic list.
        if (version == _markersVersion) {
          _update((s) {
            final current = s.floorPlan;
            return current == null
                ? s
                : s.copyWith(floorPlan: current.copyWith(markers: previous));
          });
        }
        completer.complete(_fail(error, FloorPlanMutationKind.markers));
      }
    });
    return completer.future;
  }

  Future<bool> deleteFloorPlan() async {
    if (state.isBusy) return false;
    _update(
      (s) => s.copyWith(
        mutationStatus: FloorPlanMutationStatus.deleting,
        clearMutationError: true,
      ),
    );
    try {
      await _repository.deleteFloorPlan(_locationId, cancelToken: _cancelToken);
      _update(
        (s) => s.copyWith(
          mutationStatus: FloorPlanMutationStatus.success,
          clearFloorPlan: true,
          loadStatus: FloorPlanLoadStatus.empty,
          placementMode: false,
        ),
      );
      return true;
    } on QueuedOfflineException {
      return _showQueuedPlan(FloorPlanMutationKind.delete);
    } catch (error) {
      return _fail(error, FloorPlanMutationKind.delete);
    }
  }

  /// A queued upload/delete: the cached plan already shows the result.
  Future<bool> _showQueuedPlan(FloorPlanMutationKind kind) async {
    try {
      final plan = await _repository.fetchFloorPlan(
        _locationId,
        cancelToken: _cancelToken,
      );
      _update(
        (s) => plan == null
            ? s.copyWith(
                mutationStatus: FloorPlanMutationStatus.success,
                clearFloorPlan: true,
                loadStatus: FloorPlanLoadStatus.empty,
                placementMode: false,
              )
            : s.copyWith(
                mutationStatus: FloorPlanMutationStatus.success,
                floorPlan: plan.copyWith(locationId: _locationId),
                loadStatus: FloorPlanLoadStatus.loaded,
              ),
      );
      return true;
    } catch (error) {
      return _fail(error, kind);
    }
  }

  bool _fail(Object error, FloorPlanMutationKind kind) {
    if (error is DioException && error.type == DioExceptionType.cancel) {
      return false;
    }
    printError(error, null, '[FloorPlanController] ${kind.name} failed');
    _update(
      (s) => s.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: error,
        mutationKind: kind,
      ),
    );
    return false;
  }

  void togglePlacementMode() {
    state = state.copyWith(placementMode: !state.placementMode);
  }

  void setPlacementMode(bool value) {
    if (state.placementMode != value) {
      state = state.copyWith(placementMode: value);
    }
  }

  void resetMutationStatus() {
    state = state.copyWith(
      mutationStatus: FloorPlanMutationStatus.idle,
      clearMutationError: true,
    );
  }
}

final floorPlanControllerProvider = StateNotifierProvider.autoDispose
    .family<FloorPlanController, FloorPlanState, String>((ref, locationId) {
      // The plan belongs to a location of the active group; rebuild on switch.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return FloorPlanController(
        repository: ref.read(locationsRepositoryProvider),
        locationId: locationId,
        cancelToken: cancelToken,
      )..load();
    });

/// What the current user may do on the floor plan screen. Mirrors the
/// backend route guards: upload, marker PUT and delete all need
/// `locations:edit`.
class FloorPlanPermissions {
  const FloorPlanPermissions({
    required this.canUpload,
    required this.canEditMarkers,
    required this.canDelete,
  });

  const FloorPlanPermissions.all()
    : canUpload = true,
      canEditMarkers = true,
      canDelete = true;

  final bool canUpload;
  final bool canEditMarkers;
  final bool canDelete;
}

final floorPlanPermissionsProvider = Provider.autoDispose<FloorPlanPermissions>(
  (ref) {
    final user = ref.watch(authControllerProvider.select((s) => s.user));
    final canEdit = user?.can('locations:edit') ?? false;
    return FloorPlanPermissions(
      canUpload: canEdit,
      canEditMarkers: canEdit,
      canDelete: canEdit,
    );
  },
);

/// Decoded floor plan image plus its pixel size.
class FloorPlanImage {
  const FloorPlanImage({required this.bytes, required this.size});

  final Uint8List bytes;
  final Size size;
}

/// Where downloaded floor plan images are kept for offline viewing. Null
/// turns the cache off (web).
final floorPlanImageCacheDirProvider = FutureProvider<Directory?>((ref) async {
  if (kIsWeb) return null;
  final base = await getApplicationSupportDirectory();
  return Directory('${base.path}/floor_plans').create(recursive: true);
});

/// Loads the floor plan image through the authenticated Dio client.
///
/// The image endpoint resolves the plan by the request's tenant; loading it
/// with a plain image widget sent neither the `X-Tenant` header nor a fresh
/// token, so a plan in a non-default collection came back 404. Keyed by
/// `(locationId, floorPlanId)` so a replaced plan re-downloads.
///
/// Each download is kept on disk; without a connection the last copy of
/// this plan is shown instead.
final floorPlanImageProvider = FutureProvider.autoDispose
    .family<FloorPlanImage, (String, String?)>((ref, key) async {
      final (locationId, planId) = key;
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final bytes = await floorPlanBytesWithCache(
        download: () async {
          final response = await ref
              .watch(dioProvider)
              .get<List<int>>(
                LocationsApiPaths.floorPlanImage(locationId),
                cancelToken: cancelToken,
                options: Options(responseType: ResponseType.bytes),
              );
          return Uint8List.fromList(response.data ?? const <int>[]);
        },
        cacheDir: ref.read(floorPlanImageCacheDirProvider.future),
        locationId: locationId,
        fileName: '${locationId}_${planId ?? 'plan'}',
      );
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final size = Size(
        frame.image.width.toDouble(),
        frame.image.height.toDouble(),
      );
      frame.image.dispose();
      codec.dispose();
      return FloorPlanImage(bytes: bytes, size: size);
    });

/// Downloads the image and keeps it as the location's only cached copy (a
/// replaced plan's old file is removed). With no connection, returns the
/// cached copy instead; any answer from the server is rethrown.
@visibleForTesting
Future<Uint8List> floorPlanBytesWithCache({
  required Future<Uint8List> Function() download,
  required Future<Directory?> cacheDir,
  required String locationId,
  required String fileName,
}) async {
  try {
    final bytes = await download();
    unawaited(_storeFloorPlanImage(cacheDir, locationId, fileName, bytes));
    return bytes;
  } on DioException catch (e) {
    if (e.type == DioExceptionType.cancel || e.response != null) rethrow;
    final dir = await cacheDir;
    final file = dir == null ? null : File('${dir.path}/$fileName');
    if (file == null || !file.existsSync()) rethrow;
    return file.readAsBytes();
  }
}

Future<void> _storeFloorPlanImage(
  Future<Directory?> cacheDir,
  String locationId,
  String fileName,
  Uint8List bytes,
) async {
  try {
    final dir = await cacheDir;
    if (dir == null) return;
    for (final old in dir.listSync().whereType<File>()) {
      final name = old.uri.pathSegments.last;
      if (name.startsWith('${locationId}_') && name != fileName) {
        old.deleteSync();
      }
    }
    await File('${dir.path}/$fileName').writeAsBytes(bytes, flush: true);
  } catch (e) {
    // Best effort: the image is already on screen.
    printLog('[floorPlanImage] cache write failed: $e');
  }
}
