import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class RolesState {
  const RolesState({
    required this.roles,
    required this.permissions,
    required this.isSubmitting,
    this.deletingId,
    this.sectionError,
  });

  const RolesState.initial()
    : roles = const AsyncLoading(),
      permissions = const [],
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupRole>> roles;
  final List<RolePermissionCategory> permissions;
  final bool isSubmitting;
  final String? deletingId;
  final Object? sectionError;

  RolesState copyWith({
    AsyncValue<List<GroupRole>>? roles,
    List<RolePermissionCategory>? permissions,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return RolesState(
      roles: roles ?? this.roles,
      permissions: permissions ?? this.permissions,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final rolesControllerProvider =
    StateNotifierProvider<RolesController, RolesState>((ref) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return RolesController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class RolesController extends StateNotifier<RolesState> {
  RolesController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const RolesState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      roles: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final results = await Future.wait([
        _repository.fetchRoles(cancelToken: _cancelToken),
        _repository.fetchPermissions(cancelToken: _cancelToken),
      ]);
      state = state.copyWith(
        roles: AsyncData(results[0] as List<GroupRole>),
        permissions: results[1] as List<RolePermissionCategory>,
      );
    } catch (error, stack) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, stack, '[RolesController] load failed');
      state = state.copyWith(roles: AsyncError(error, stack));
    }
  }

  Future<void> createRole(
    String name,
    String description,
    List<String> permissions,
  ) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final newRole = await _repository.createRole(
        name,
        description,
        permissions,
        cancelToken: _cancelToken,
      );
      final current = state.roles.valueOrNull ?? [];
      state = state.copyWith(
        roles: AsyncData([newRole, ...current]),
        isSubmitting: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[RolesController] createRole failed');
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
  }

  Future<void> updateRole(
    String id,
    String name,
    String description,
    List<String> permissions,
  ) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateRole(
        id,
        name,
        description,
        permissions,
        cancelToken: _cancelToken,
      );
      final current = state.roles.valueOrNull ?? [];
      final updated = current
          .map(
            (r) => r.id == id
                ? r.copyWith(
                    name: name,
                    description: description,
                    permissions: permissions,
                  )
                : r,
          )
          .toList();
      state = state.copyWith(roles: AsyncData(updated), isSubmitting: false);
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[RolesController] updateRole failed');
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
  }

  Future<void> deleteRole(String id) async {
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteRole(id, cancelToken: _cancelToken);
      final current = state.roles.valueOrNull ?? [];
      state = state.copyWith(
        roles: AsyncData(current.where((r) => r.id != id).toList()),
        clearDeletingId: true,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[RolesController] deleteRole failed');
      state = state.copyWith(clearDeletingId: true, sectionError: error);
    }
  }
}
