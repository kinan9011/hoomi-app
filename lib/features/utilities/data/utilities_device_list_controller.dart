import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum DeviceListStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class DeviceListState {
  const DeviceListState({
    required this.status,
    required this.devices,
    this.error,
    this.backgroundError = false,
  });

  const DeviceListState.initial()
    : status = DeviceListStatus.initial,
      devices = const <MeterDeviceOut>[],
      error = null,
      backgroundError = false;

  final DeviceListStatus status;
  final List<MeterDeviceOut> devices;
  final Object? error;
  final bool backgroundError;

  DeviceListState copyWith({
    DeviceListStatus? status,
    List<MeterDeviceOut>? devices,
    Object? error,
    bool? backgroundError,
    bool clearError = false,
    bool clearBackgroundError = false,
  }) {
    return DeviceListState(
      status: status ?? this.status,
      devices: devices ?? this.devices,
      error: clearError ? null : (error ?? this.error),
      backgroundError: clearBackgroundError
          ? false
          : (backgroundError ?? this.backgroundError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final deviceListControllerProvider = StateNotifierProvider.autoDispose
    .family<DeviceListController, DeviceListState, String>((ref, meterId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return DeviceListController(
        repository: ref.read(utilitiesRepositoryProvider),
        meterId: meterId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class DeviceListController extends StateNotifier<DeviceListState> {
  DeviceListController({
    required UtilitiesRepository repository,
    required String meterId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _meterId = meterId,
       _cancelToken = cancelToken,
       super(const DeviceListState.initial());

  final UtilitiesRepository _repository;
  final String _meterId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.devices.isEmpty ? DeviceListStatus.loading : state.status,
      clearError: true,
      clearBackgroundError: true,
    );

    try {
      final devices = await _repository.fetchDevices(
        _meterId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: devices.isEmpty
            ? DeviceListStatus.empty
            : DeviceListStatus.loaded,
        devices: devices,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DeviceListController] load failed');
      if (state.devices.isEmpty) {
        state = state.copyWith(status: DeviceListStatus.failure, error: error);
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DeviceListController] load failed');
      if (state.devices.isEmpty) {
        state = state.copyWith(status: DeviceListStatus.failure, error: error);
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(
      status: DeviceListStatus.initial,
      devices: const [],
      clearError: true,
      clearBackgroundError: true,
    );
    await load();
  }

  Future<void> add(MeterDeviceCreate request) async {
    try {
      final device = await _repository.createDevice(
        _meterId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: DeviceListStatus.loaded,
        devices: [device, ...state.devices],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DeviceListController] add failed');
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DeviceListController] add failed');
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  Future<void> rename(String deviceId, MeterDeviceUpdate request) async {
    try {
      final updated = await _repository.updateDevice(
        _meterId,
        deviceId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        devices: state.devices
            .map((d) => d.id == deviceId ? updated : d)
            .toList(growable: false),
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DeviceListController] rename failed');
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DeviceListController] rename failed');
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  Future<void> delete(String deviceId) async {
    final prev = state.devices;
    state = state.copyWith(
      devices: prev.where((d) => d.id != deviceId).toList(growable: false),
      status: prev.length == 1 ? DeviceListStatus.empty : state.status,
    );
    try {
      await _repository.deleteDevice(
        _meterId,
        deviceId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DeviceListController] delete failed');
      state = state.copyWith(
        devices: prev,
        status: DeviceListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DeviceListController] delete failed');
      state = state.copyWith(
        devices: prev,
        status: DeviceListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    }
  }

  void clearBackgroundError() {
    state = state.copyWith(clearBackgroundError: true);
  }
}
